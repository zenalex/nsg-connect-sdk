import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';
import 'package:nsg_messenger/src/messages/attachments/mxc_image_provider.dart';

/// Отказ в доступе к вложению ([AttachmentAccessDeniedException]) — это
/// окончательный ответ сервера, а не сбой связи.
///
/// Прод-инцидент: недоступный аватар (S3-объект без placement) в списке
/// чатов дал 4848 отказов в серверном логе от 16 человек за 4 месяца —
/// `imageCache` не хранит неудавшиеся загрузки, каждый rebuild заново шёл в
/// сеть, и каждый раз двумя запросами (превью → fallback на полный файл).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final png = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGP4z8AAAAMBAQDJ/pLvAAAAAElFTkSuQmCC',
  );
  AttachmentBytes ok() => AttachmentBytes(
    bytes: ByteData.view(png.buffer, png.offsetInBytes, png.lengthInBytes),
    contentType: 'image/png',
  );

  var now = DateTime.utc(2026, 12, 1, 12);

  setUp(() {
    now = DateTime.utc(2026, 12, 1, 12);
    MxcImageProvider.clock = () => now;
    MxcImageProvider.clearAccessDenied();
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  });
  tearDown(() {
    MxcImageProvider.clock = DateTime.now;
    MxcImageProvider.clearAccessDenied();
  });

  /// Резолвит провайдер до кадра или ошибки; после — чистит imageCache,
  /// чтобы следующий вызов прошёл через `loadImage`, как rebuild виджета
  /// после неудачи (Flutter неудачи не кэширует).
  Future<Object?> resolve(ImageProvider provider) async {
    final completer = Completer<Object?>();
    final stream = provider.resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        if (!completer.isCompleted) completer.complete(null);
        stream.removeListener(listener);
      },
      onError: (Object e, StackTrace? st) {
        if (!completer.isCompleted) completer.complete(e);
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
    final result = await completer.future;
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    return result;
  }

  const mxc = 'mxc://chatista.me/s3_denied';

  test(
    'отказ на превью: без fallback на полный файл, повтор из памяти',
    () async {
      var thumbCalls = 0;
      var fullCalls = 0;
      MxcImageProvider provider() => MxcImageProvider(
        mxcUrl: mxc,
        width: 120,
        height: 120,
        thumbnailRpc:
            ({required String mxcUrl, int? width, int? height}) async {
              thumbCalls++;
              throw AttachmentAccessDeniedException(mxcUrl: mxcUrl);
            },
        fullSizeRpc: ({required String mxcUrl}) async {
          fullCalls++;
          throw AttachmentAccessDeniedException(mxcUrl: mxcUrl);
        },
      );

      final first = await resolve(provider());
      expect(first, isA<AttachmentAccessDeniedException>());
      expect(thumbCalls, 1);
      expect(fullCalls, 0, reason: 'права у превью и оригинала одни');

      // «Rebuild» десять раз — сервер больше не спрашиваем.
      for (var i = 0; i < 10; i++) {
        expect(
          await resolve(provider()),
          isA<AttachmentAccessDeniedException>(),
        );
      }
      expect(thumbCalls, 1);
      expect(fullCalls, 0);
      expect(MxcImageProvider.isAccessDenied(mxc), isTrue);
    },
  );

  test('отказ запоминается на mxcUrl, а не на размер/режим', () async {
    var calls = 0;
    Future<AttachmentBytes> denyFull({required String mxcUrl}) async {
      calls++;
      throw AttachmentAccessDeniedException(mxcUrl: mxcUrl);
    }

    Future<AttachmentBytes> denyThumb({
      required String mxcUrl,
      int? width,
      int? height,
    }) async {
      calls++;
      throw AttachmentAccessDeniedException(mxcUrl: mxcUrl);
    }

    await resolve(
      MxcImageProvider(
        mxcUrl: mxc,
        fullSize: true,
        thumbnailRpc: denyThumb,
        fullSizeRpc: denyFull,
      ),
    );
    await resolve(
      MxcImageProvider(
        mxcUrl: mxc,
        width: 40,
        height: 40,
        thumbnailRpc: denyThumb,
        fullSizeRpc: denyFull,
      ),
    );
    expect(calls, 1);
  });

  test(
    'по истечении окна сервер спрашивается снова (доступ мог появиться)',
    () async {
      var granted = false;
      var calls = 0;
      MxcImageProvider provider() => MxcImageProvider(
        mxcUrl: mxc,
        thumbnailRpc:
            ({required String mxcUrl, int? width, int? height}) async {
              calls++;
              if (!granted) {
                throw AttachmentAccessDeniedException(mxcUrl: mxcUrl);
              }
              return ok();
            },
        fullSizeRpc: ({required String mxcUrl}) async => ok(),
      );

      expect(await resolve(provider()), isA<AttachmentAccessDeniedException>());
      granted = true;
      now = now.add(
        MxcImageProvider.accessDeniedTtl - const Duration(seconds: 1),
      );
      expect(await resolve(provider()), isA<AttachmentAccessDeniedException>());
      expect(calls, 1);

      now = now.add(const Duration(seconds: 2));
      expect(await resolve(provider()), isNull);
      expect(calls, 2);
      expect(MxcImageProvider.isAccessDenied(mxc), isFalse);
    },
  );

  test('сбой связи НЕ запоминается — следующий показ идёт в сеть', () async {
    var calls = 0;
    MxcImageProvider provider() => MxcImageProvider(
      mxcUrl: mxc,
      fullSize: true,
      thumbnailRpc: ({required String mxcUrl, int? width, int? height}) async =>
          ok(),
      fullSizeRpc: ({required String mxcUrl}) async {
        calls++;
        throw Exception('offline');
      },
    );
    await resolve(provider());
    await resolve(provider());
    expect(calls, 2);
    expect(MxcImageProvider.isAccessDenied(mxc), isFalse);
  });

  test('превью без доступа → не задевает другие вложения', () async {
    MxcImageProvider.clearAccessDenied();
    await resolve(
      MxcImageProvider(
        mxcUrl: mxc,
        thumbnailRpc: ({required String mxcUrl, int? width, int? height}) =>
            throw AttachmentAccessDeniedException(mxcUrl: mxcUrl),
        fullSizeRpc: ({required String mxcUrl}) async => ok(),
      ),
    );
    final other = await resolve(
      MxcImageProvider(
        mxcUrl: 'mxc://chatista.me/s3_other',
        thumbnailRpc:
            ({required String mxcUrl, int? width, int? height}) async => ok(),
        fullSizeRpc: ({required String mxcUrl}) async => ok(),
      ),
    );
    expect(other, isNull);
  });
}
