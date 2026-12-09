import 'dart:async';
import 'dart:io' show Directory, File;

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart'
    show CrmVersionConflict;

import '../cache/messenger_cache_store.dart';
import '../messages/attachments/attachment_mime_types.dart';
import '../messages/messages_rpc.dart';
import '../messages/send_error_classifier.dart';
import 'outbox_item.dart';

/// **OUTBOX**: дефолтное расписание бэкоффа для транзиентных ошибок дренажа.
///
/// Длиннее, чем in-memory `kDefaultSendRetrySchedule` контроллера (тот ~1
/// минута, экран открыт), потому что персистентная очередь переживает kill и
/// длинный офлайн — она должна тихо ждать возврата сети часами. Индекс =
/// `attempts-1`; сверх последнего — берётся последний (5 минут).
const List<Duration> kOutboxBackoffSchedule = [
  Duration(seconds: 2),
  Duration(seconds: 10),
  Duration(seconds: 30),
  Duration(minutes: 1),
  Duration(minutes: 2),
  Duration(minutes: 5),
];

/// **OUTBOX**: сколько раз пытаться доставить строку, прежде чем сдаться.
///
/// Без лимита транзиентная ветка крутится ВЕЧНО, и это не теоретическая
/// придирка: перманентный отказ, который сервер вернул несериализуемым
/// 500 (например `ArgumentError` из валидации MIME), приезжает клиенту
/// как generic `ServerpodClientException` и классифицируется
/// [isTransientSendError] как транзиентный. Такая строка не доедет
/// никогда, но и не упадёт — пользователь бесконечно видит «в отправке»
/// без объяснения и без возможности её убрать.
///
/// 50 попыток по [kOutboxBackoffSchedule] — это ~3.5 часа (первые шесть
/// укладываются в 9 минут, дальше по 5). Ночной офлайн такой лимит
/// переживает, вечное залипание — нет. Сверх лимита строка уходит в
/// `failed`, где в UI есть «повторить» и «удалить».
const int kOutboxMaxAttempts = 50;

/// **issue #246**: потолок одной попытки `sendMessage` (и CRM-активности).
///
/// Сервер отвечает за ~0,1 с, `Client(connectionTimeout: 8 с)` должен рвать
/// мёртвый канал сам — но на macOS после сна / смены сети запрос висел
/// ~10 минут (мёртвый keep-alive-сокет; сгенерированный `Client` висящий
/// запрос не отменяет, см. `auth_retry.dart`). Без своего потолка такой
/// `await` держал весь дренаж: очередь стояла, пузыри — «отправляется».
const Duration kOutboxSendTimeout = Duration(seconds: 30);

/// **issue #246**: базовый потолок `uploadAttachment` — к нему прибавляется
/// время передачи файла на скорости [kOutboxMinUploadBytesPerSecond].
const Duration kOutboxUploadBaseTimeout = Duration(seconds: 120);

/// **issue #246**: худшая скорость загрузки, которую ещё считаем «живой»
/// (32 КБ/с — слабый мобильный аплинк). 20 МБ → +640 с к базе.
const int kOutboxMinUploadBytesPerSecond = 32 * 1024;

/// **issue #246**: абсолютный потолок загрузки одного вложения.
const Duration kOutboxUploadMaxTimeout = Duration(minutes: 20);

/// **issue #246**: сторож дренажа. Если текущий шаг дренажа не продвинулся
/// дольше «собственный таймаут шага + это значение», следующий
/// [OutboxSender.kick] бросает зависший проход и запускает новый. Страховка
/// поверх таймаутов шагов: ловит то, что они не покрывают (операции стора),
/// и сон машины — таймеры Dart на сне стоят, а сторож меряет по настенным
/// часам.
const Duration kOutboxDrainWatchdog = Duration(minutes: 3);

/// **issue #246**: шаг дренажа не уложился в свой потолок. Наследник
/// [TimeoutException] — [isTransientSendError] считает его транзиентным,
/// строка уходит в обычный бэкофф (failed — только по [kOutboxMaxAttempts]).
class OutboxStepTimeout extends TimeoutException {
  OutboxStepTimeout(this.step, Duration limit)
    : super('outbox: шаг «$step» висит дольше ${limit.inSeconds} с', limit);

  /// `sendMessage` | `uploadAttachment` | `crmActivity`.
  final String step;
}

/// **issue #246**: дренаж брошен сторожем — какой шаг висел и сколько.
/// Только для трекера (наружу не бросается).
class OutboxDrainStalled implements Exception {
  OutboxDrainStalled(this.step, this.stalledFor);

  final String step;
  final Duration stalledFor;

  @override
  String toString() =>
      'OutboxDrainStalled: шаг «$step» без прогресса ${stalledFor.inSeconds} с';
}

/// **OUTBOX**: фоновый отправитель персистентной очереди исходящих.
///
/// Синглтон рантайма (`runtime.outbox`). Один активный дренаж (re-entrancy
/// lock): берёт due-строки FIFO по `createdAt`, шлёт через [MessagesRpc]
/// (вложение: файл с диска → `uploadAttachment` → `sendMessage(attachment:)`;
/// текст: `sendMessage`). Успех → удаляет строку и файл; транзиент → бэкофф;
/// перманент → `failed` (UI: повторить/удалить).
///
/// **Триггеры** (connectivity_plus в проекте намеренно выключен — вис на
/// Windows/iOS): [start] на init, [kick] на enqueue/resume, периодический
/// таймер (~20с) пока есть pending. Офлайн = RPC падает транзиентно → бэкофф
/// → уйдёт при возврате сети.
///
/// **issue #246 — защита от вечного дренажа.** Каждый сетевой шаг попытки
/// ограничен своим таймаутом ([kOutboxSendTimeout]; загрузка — по размеру
/// файла). Таймаут = транзиент → бэкофф, и дренаж идёт к СЛЕДУЮЩЕЙ строке.
/// Поверх — сторож ([kOutboxDrainWatchdog]): проход, застрявший без
/// прогресса, следующий kick бросает. Брошенный проход опознаётся по
/// поколению ([_generation]) и больше не трогает ни стор, ни таймеры; его
/// строку, оставшуюся в `sending`, новый проход возвращает в `pending`.
/// Поздний ответ брошенного запроса дубля не даёт: повтор идёт с тем же
/// `clientTxnId`, а сервер (`MatrixMessageService.sendMessage`) шлёт в
/// Matrix `PUT /send/m.room.message/{clientTxnId}` токеном того же
/// пользователя — Synapse такой повтор дедуплицирует и возвращает уже
/// созданный event.
class OutboxSender {
  OutboxSender({
    required MessengerCacheStore store,
    required MessagesRpc rpc,
    this.sendCrmActivity,
    List<Duration>? backoffSchedule,
    int? maxAttempts,
    Duration pollInterval = const Duration(seconds: 20),
    Future<Directory> Function()? directoryResolver,
    Duration sendTimeout = kOutboxSendTimeout,
    Duration uploadBaseTimeout = kOutboxUploadBaseTimeout,
    Duration drainWatchdog = kOutboxDrainWatchdog,
    this.reportError,
    @visibleForTesting DateTime Function()? clock,
  }) : _store = store,
       _rpc = rpc,
       _backoff = backoffSchedule ?? kOutboxBackoffSchedule,
       _maxAttempts = maxAttempts ?? kOutboxMaxAttempts,
       _pollInterval = pollInterval,
       _directoryResolver = directoryResolver ?? _defaultOutboxDir,
       _sendTimeout = sendTimeout,
       _uploadBaseTimeout = uploadBaseTimeout,
       _drainWatchdog = drainWatchdog,
       _now = clock ?? DateTime.now;

  /// **issue #246**: трекер (GlitchTip) для таймаутов шагов и брошенных
  /// дренажей — чтобы «висит отправка» было видно не только по nginx.
  final void Function(
    Object error,
    StackTrace? stack, {
    Map<String, String>? tags,
  })?
  reportError;

  final MessengerCacheStore _store;
  final MessagesRpc _rpc;
  final Future<void> Function(OutboxItem item)? sendCrmActivity;

  /// Uses the same persistent, account-scoped queue as chat sends.
  Future<void> enqueueCrmActivity({
    required String key,
    required String payload,
  }) async {
    await _store.enqueueOutbox(
      OutboxItem(
        clientTxnId: key,
        userId: _store.userId,
        roomId: 0,
        kind: OutboxKind.crmActivity,
        body: payload,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    kick();
  }

  final List<Duration> _backoff;
  final int _maxAttempts;
  final Duration _pollInterval;
  final Future<Directory> Function() _directoryResolver;
  final Duration _sendTimeout;
  final Duration _uploadBaseTimeout;
  final Duration _drainWatchdog;

  /// Настенные часы сторожа (тест подменяет — «прошло 5 минут сна»).
  final DateTime Function() _now;

  Future<void>? _active;

  /// **issue #246**: поколение дренажа. Растёт на каждый новый проход;
  /// проход, чьё поколение уже не текущее, брошен сторожем и обязан молча
  /// выйти, ничего не записав.
  int _generation = 0;

  /// **issue #246**: что делает текущий проход и с какого момента (настенные
  /// часы — переживают сон машины). [_stepBudget] — собственный таймаут
  /// шага: долгая честная загрузка не должна выглядеть зависанием.
  String _step = 'idle';
  DateTime _stepStartedAt = DateTime.now();
  Duration _stepBudget = Duration.zero;

  /// Строки в `sending`, не принадлежащие живому проходу (процесс убит
  /// посреди отправки / проход брошен сторожем), надо вернуть в `pending`:
  /// [MessengerCacheStore.outboxDue] видит только `pending`.
  bool _recoverOrphans = true;
  bool _disposed = false;
  Timer? _timer;
  Timer? _retentionTimer;

  /// Дефолтный каталог персистентных копий вложений:
  /// `getApplicationSupportDirectory()/outbox`.
  static Future<Directory> _defaultOutboxDir() async {
    final base = await getApplicationSupportDirectory();
    return Directory(p.join(base.path, 'outbox'));
  }

  // ──────────────────────────────────────────── enqueue ──

  /// **OUTBOX**: поставить в очередь текстовое сообщение и разбудить дренаж.
  /// `msgType` по умолчанию `m.text`; композер может передать свой (TASK47
  /// handoff из `_shootSendRpc` сохраняет исходный тип).
  Future<void> enqueueText({
    required int roomId,
    required String clientTxnId,
    required String body,
    String msgType = 'm.text',
    List<int>? mentionedMessengerUserIds,
    String? replyToMatrixEventId,
  }) async {
    await _store.enqueueOutbox(
      OutboxItem(
        clientTxnId: clientTxnId,
        userId: _store.userId,
        roomId: roomId,
        kind: OutboxKind.text,
        body: body,
        msgType: msgType,
        mentionedMessengerUserIds: mentionedMessengerUserIds,
        replyToMatrixEventId: replyToMatrixEventId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    kick();
  }

  /// **OUTBOX**: поставить в очередь файл. Байты копируются в персистентный
  /// каталог (`<support>/outbox/<clientTxnId>`) — шаренный temp может
  /// исчезнуть до фактической отправки. Затем enqueue + kick.
  ///
  /// Несколько файлов одного share → один [albumId] (одно сообщение-мозаика).
  Future<void> enqueueFile({
    required int roomId,
    required String clientTxnId,
    required String sourcePath,
    required String msgType,
    String? mimeType,
    String? originalFilename,
    String? albumId,
  }) async {
    final persistentPath = await _copyToOutbox(clientTxnId, sourcePath);
    await _store.enqueueOutbox(
      OutboxItem(
        clientTxnId: clientTxnId,
        userId: _store.userId,
        roomId: roomId,
        kind: OutboxKind.attachment,
        body: originalFilename ?? p.basename(sourcePath),
        msgType: msgType,
        attachmentPath: persistentPath,
        mimeType: mimeType,
        originalFilename: originalFilename ?? p.basename(sourcePath),
        albumId: albumId,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
    );
    kick();
  }

  Future<String> _copyToOutbox(String clientTxnId, String sourcePath) async {
    final dir = await _directoryResolver();
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    // Имя файла = clientTxnId (уникален); расширение исходника сохраняем для
    // диагностики, но оно не критично (MIME хранится в строке отдельно).
    final ext = p.extension(sourcePath);
    final dest = p.join(dir.path, '$clientTxnId$ext');
    await File(sourcePath).copy(dest);
    return dest;
  }

  // ──────────────────────────────────────────── triggers ──

  /// Разбудить дренаж после готовности сессии (init). Идемпотентно.
  void start() => kick();

  /// Разбудить дренаж (enqueue / app-resume / внешний триггер). Fire-and-
  /// forget: если дренаж уже идёт — переиспользуем активный проход.
  void kick() {
    if (_disposed) return;
    unawaited(_ensureDrain());
  }

  /// **@visibleForTesting** / init: дождаться полного прохода дренажа (в т.ч.
  /// уже идущего).
  Future<void> flush() => _ensureDrain();

  // ──────────────────────────────────────────── drain ──

  /// Single active drain (re-entrancy lock): если проход уже идёт — вернуть
  /// его future (не запускать второй параллельно).
  ///
  /// **issue #246**: зависший проход (см. [_isStalled]) не переиспользуется —
  /// бросаем его (поколение++) и запускаем свежий.
  Future<void> _ensureDrain() {
    if (_disposed) return Future<void>.value();
    final active = _active;
    if (active != null) {
      if (!_isStalled()) return active;
      _abandonStalledDrain();
    }
    final gen = ++_generation;
    _enterStep('drain', Duration.zero);
    late final Future<void> drain;
    drain = _runDrain(gen).whenComplete(() {
      if (identical(_active, drain)) _active = null;
    });
    _active = drain;
    // Пока проход идёт — тикает поллер: даже если ни enqueue, ни resume не
    // случится, сторож проверится на ближайшем тике.
    _timer ??= Timer.periodic(_pollInterval, (_) => kick());
    return drain;
  }

  bool _isStale(int gen) => _disposed || gen != _generation;

  void _enterStep(String step, Duration budget) {
    _step = step;
    _stepBudget = budget;
    _stepStartedAt = _now();
  }

  bool _isStalled() =>
      _now().difference(_stepStartedAt) > _stepBudget + _drainWatchdog;

  void _abandonStalledDrain() {
    final error = OutboxDrainStalled(_step, _now().difference(_stepStartedAt));
    if (kDebugMode) debugPrint('[OutboxSender] $error — перезапускаю дренаж');
    _report(error, StackTrace.current, {
      'source': 'outbox',
      'outbox_event': 'drain_abandoned',
      'outbox_step': _step,
    });
    // Старый проход перестаёт быть текущим на `++_generation` в
    // [_ensureDrain] — дальше он ничего не пишет. Его строка осталась в
    // `sending` — новый проход вернёт её в `pending`.
    _active = null;
    _recoverOrphans = true;
  }

  void _report(Object error, StackTrace? st, Map<String, String> tags) {
    try {
      reportError?.call(error, st, tags: tags);
    } catch (_) {
      // Трекер не имеет права ронять отправку.
    }
  }

  /// **issue #246**: сетевой шаг с потолком. Поздний результат/ошибку
  /// брошенного запроса `Future.timeout` поглощает сам.
  Future<T> _guard<T>(String step, Duration limit, Future<T> Function() run) {
    _enterStep(step, limit);
    return run().timeout(
      limit,
      onTimeout: () => throw OutboxStepTimeout(step, limit),
    );
  }

  Future<void> _runDrain(int gen) async {
    // Каждый due-item обрабатываем НЕ БОЛЕЕ одного раза за проход: после
    // транзиентной ошибки бэкофф может оказаться в прошлом (короткий),
    // и без этого гарда мы бы крутили тот же item в бесконечном цикле.
    // Повторная попытка — на следующий kick / тик таймера.
    final attempted = <String>{};
    try {
      if (_recoverOrphans) {
        _recoverOrphans = false;
        await _store.resetOutboxSendingToPending();
        if (_isStale(gen)) return;
      }
      await _store.purgeFailedCrmActivities(
        DateTime.now().millisecondsSinceEpoch,
      );
      while (!_isStale(gen)) {
        _enterStep('drain', Duration.zero);
        final now = DateTime.now().millisecondsSinceEpoch;
        final due = await _store.outboxDue(now);
        OutboxItem? next;
        for (final item in due) {
          if (!attempted.contains(item.clientTxnId)) {
            next = item;
            break;
          }
        }
        if (next == null) break;
        attempted.add(next.clientTxnId);
        await _sendOne(next, gen);
      }
    } catch (e, st) {
      if (kDebugMode) debugPrint('[OutboxSender] drain error: $e\n$st');
    }
    if (_isStale(gen)) return;
    _enterStep('idle', Duration.zero);
    await _rescheduleTimer();
  }

  Future<void> _sendOne(OutboxItem item, int gen) async {
    await _store.markOutboxSending(item.clientTxnId);
    if (_isStale(gen)) return;
    try {
      if (item.kind == OutboxKind.crmActivity) {
        final send = sendCrmActivity;
        if (send == null) throw StateError('CRM sender unavailable');
        await _guard('crmActivity', _sendTimeout, () => send(item));
      } else if (item.isAttachment) {
        await _sendAttachment(item, gen);
      } else {
        await _guard(
          'sendMessage',
          _sendTimeout,
          () => _rpc.sendMessage(
            roomId: item.roomId,
            body: item.body,
            msgType: item.msgType,
            clientTxnId: item.clientTxnId,
            mentionedMessengerUserIds: item.mentionedMessengerUserIds,
            replyToMatrixEventId: item.replyToMatrixEventId,
          ),
        );
      }
      // Брошен сторожем, пока ждали ответа: строкой уже владеет новый
      // проход (его повтор с тем же clientTxnId сервер дедуплицирует).
      if (_isStale(gen)) return;
      // Success → удалить файл + строку. Реальное событие приедет через
      // sync и промоутит pending-пузырь по clientTxnId.
      await _deleteFileFor(item);
      await _store.deleteOutbox(item.clientTxnId);
    } catch (e, st) {
      if (_isStale(gen)) return;
      if (e is OutboxStepTimeout) {
        _report(e, st, {
          'source': 'outbox',
          'outbox_event': 'step_timeout',
          'outbox_step': e.step,
        });
      }
      final attempts = item.attempts + 1;
      // Лимит бьётся ОТДЕЛЬНО от классификации: ошибка может быть честно
      // транзиентной, но если мы долбимся полдня — это уже не «сеть моргнула»,
      // и держать пузырь в «отправляется» бесконечно вреднее, чем признать
      // неудачу (см. [kOutboxMaxAttempts]).
      final exhausted = attempts >= _maxAttempts;
      if (isTransientSendError(e) && !exhausted) {
        final delay = _backoffFor(attempts);
        final nextAt =
            DateTime.now().millisecondsSinceEpoch + delay.inMilliseconds;
        await _store.markOutboxBackoff(
          item.clientTxnId,
          attempts: attempts,
          nextAttemptAt: nextAt,
          lastError: item.kind == OutboxKind.crmActivity
              ? 'temporary_unavailable'
              : e.toString(),
        );
        if (kDebugMode && item.kind != OutboxKind.crmActivity) {
          debugPrint(
            '[OutboxSender] transient (txn=${item.clientTxnId}) '
            'attempt=$attempts/$_maxAttempts retry in ${delay.inSeconds}s: $e',
          );
        }
      } else {
        // Перманент (4xx/доменная/файл пропал) ИЛИ исчерпан лимит попыток
        // → failed (UI: retry/discard).
        await _store.markOutboxFailed(
          item.clientTxnId,
          lastError: item.kind == OutboxKind.crmActivity
              ? (e is CrmVersionConflict
                    ? 'crm_version_conflict'
                    : 'crm_send_failed')
              : exhausted
              ? 'исчерпан лимит попыток ($attempts): $e'
              : e.toString(),
          // Только для сдачи по лимиту: перманентный отказ с первого раза
          // счётчик не трогает (попытка была одна, и она не «потрачена»).
          attempts: exhausted ? attempts : null,
          retentionDeadline: item.kind == OutboxKind.crmActivity
              ? DateTime.now()
                    .add(const Duration(days: 7))
                    .millisecondsSinceEpoch
              : null,
        );
        if (kDebugMode && item.kind != OutboxKind.crmActivity) {
          debugPrint(
            '[OutboxSender] ${exhausted ? 'giving up after $attempts attempts' : 'permanent fail'} '
            '(txn=${item.clientTxnId}): $e\n$st',
          );
        }
      }
    }
  }

  Future<void> _sendAttachment(OutboxItem item, int gen) async {
    final path = item.attachmentPath;
    if (path == null) {
      throw StateError('outbox attachment без attachmentPath');
    }
    final bytes = await File(path).readAsBytes();
    // Повтор после таймаута загрузит файл заново — в Synapse останется
    // осиротевший media, но сообщение одно (sendMessage идёт с clientTxnId).
    final ref = await _guard(
      'uploadAttachment',
      _uploadTimeoutFor(bytes.lengthInBytes),
      () => _rpc.uploadAttachment(
        bytes: ByteData.sublistView(bytes),
        mimeType: (item.mimeType != null && item.mimeType!.isNotEmpty)
            ? item.mimeType!
            : 'application/octet-stream',
        originalFilename: item.originalFilename ?? 'file',
      ),
    );
    // Брошен сторожем, пока грузили: второй шаг — уже не наш.
    if (_isStale(gen)) return;
    await _guard(
      'sendMessage',
      _sendTimeout,
      () => _rpc.sendMessage(
        roomId: item.roomId,
        body: ref.originalFilename,
        msgType: matrixMsgTypeForMime(ref.mimeType),
        clientTxnId: item.clientTxnId,
        attachment: ref,
        albumId: item.albumId,
        mentionedMessengerUserIds: item.mentionedMessengerUserIds,
        replyToMatrixEventId: item.replyToMatrixEventId,
      ),
    );
  }

  /// **issue #246**: потолок загрузки — база + передача на минимальной
  /// «живой» скорости, но не больше [kOutboxUploadMaxTimeout].
  Duration _uploadTimeoutFor(int sizeBytes) {
    final transfer = Duration(
      seconds: (sizeBytes / kOutboxMinUploadBytesPerSecond).ceil(),
    );
    final total = _uploadBaseTimeout + transfer;
    return total > kOutboxUploadMaxTimeout ? kOutboxUploadMaxTimeout : total;
  }

  Duration _backoffFor(int attempts) {
    final idx = (attempts - 1).clamp(0, _backoff.length - 1);
    return _backoff[idx];
  }

  // ──────────────────────────────────────────── UI ops ──

  /// **OUTBOX**: ручной retry failed-строки — вернуть в pending с
  /// `nextAttemptAt=0` и разбудить дренаж.
  Future<void> retry(String clientTxnId) async {
    await _store.resetOutboxForRetry(clientTxnId);
    kick();
  }

  /// **OUTBOX**: discard строки (удалить файл + строку). Для failed/pending.
  Future<void> discard(String clientTxnId) async {
    final rows = await _store.allOutbox();
    OutboxItem? item;
    for (final r in rows) {
      if (r.clientTxnId == clientTxnId) {
        item = r;
        break;
      }
    }
    if (item != null) await _deleteFileFor(item);
    await _store.deleteOutbox(clientTxnId);
  }

  Future<void> _deleteFileFor(OutboxItem item) async {
    final path = item.attachmentPath;
    if (path == null) return;
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {
      // best-effort — осиротевший файл подчистится при следующем cleanup.
    }
  }

  // ──────────────────────────────────────────── timer ──

  Future<void> _rescheduleTimer() async {
    if (_disposed) return;
    List<OutboxItem> all;
    try {
      all = await _store.allOutbox();
    } catch (_) {
      return;
    }
    final hasPending = all.any((i) => i.status == OutboxStatus.pending);
    _retentionTimer?.cancel();
    _retentionTimer = null;
    final failedCrm = all.where(
      (i) => i.kind == OutboxKind.crmActivity && i.isFailed,
    );
    if (failedCrm.isNotEmpty) {
      final deadline = failedCrm
          .map((i) {
            final legacyDeadline =
                i.createdAt + const Duration(days: 7).inMilliseconds;
            return i.nextAttemptAt >= legacyDeadline
                ? i.nextAttemptAt
                : legacyDeadline;
          })
          .reduce((a, b) => a < b ? a : b);
      final delay = deadline - DateTime.now().millisecondsSinceEpoch;
      _retentionTimer = Timer(
        Duration(milliseconds: delay > 0 ? delay : 1),
        kick,
      );
    }
    if (hasPending) {
      _timer ??= Timer.periodic(_pollInterval, (_) => kick());
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  Future<void> dispose() async {
    _disposed = true;
    _timer?.cancel();
    _timer = null;
    _retentionTimer?.cancel();
    _retentionTimer = null;
  }
}
