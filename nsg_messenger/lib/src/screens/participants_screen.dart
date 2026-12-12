import 'package:flutter/material.dart';
import 'package:nsg_connect_client/nsg_connect_client.dart';

import '../i18n/generated/nsg_l10n.dart';
import '../messenger_runtime.dart';
import '../rooms/member_labels.dart' show visibleMemberLabel;
import '../rooms/nsg_messenger_rooms.dart';
import '../rooms/participant_action_sheet.dart';
import '../rooms/role_badge.dart';
import '../widgets/nsg_avatar_image.dart';
import 'banned_users_screen.dart';
import 'bot_card_screen.dart';
import 'contact_profile_screen.dart';
import '../widgets/nsg_bot_badge.dart';

/// **TASK29 Chunk 2**: список участников комнаты с role badges +
/// long-press → admin action sheet (kick/ban/promote/demote).
///
/// Lifecycle:
///   * `initState` — подгружает [RoomDetails] через `NsgMessenger.rooms.
///     get(roomId)`, чтобы получить participants + viewerRole.
///   * **B21 fix**: после kick/ban/promote/demote action sheet вызывает
///     `onChanged` → `_refresh` (invalidate cache + fresh `get`). Sheet
///     к этому моменту уже `pop()`-нут, поэтому rebuild mid-action не
///     грозит. Раньше экран держал `_detailsFuture` из initState и
///     изменения не отображались (intern QA #6/#7).
///   * Pull-to-refresh + повторный open тоже refetch-ат свежие данные.
///
/// Admin overflow menu (AppBar) — «Banned users» visible только для
/// admin/owner caller. Server-side `listBannedUsers` тоже enforce-ит.
class ParticipantsScreen extends StatefulWidget {
  const ParticipantsScreen({
    super.key,
    required this.roomId,
    @visibleForTesting this.roomsOverride,
    @visibleForTesting this.selfMessengerUserIdOverride,
  });

  final int roomId;

  /// Visible-for-testing.
  final NsgMessengerRooms? roomsOverride;

  /// Visible-for-testing — bypass `MessengerRuntime.instance.session`
  /// для widget-тестов без full runtime init.
  final int? selfMessengerUserIdOverride;

  @override
  State<ParticipantsScreen> createState() => _ParticipantsScreenState();
}

class _ParticipantsScreenState extends State<ParticipantsScreen> {
  late final NsgMessengerRooms _rooms;
  late final int _selfMessengerUserId;
  late Future<RoomDetails> _detailsFuture;

  @override
  void initState() {
    super.initState();
    _rooms = widget.roomsOverride ?? MessengerRuntime.instance.rooms;
    _selfMessengerUserId =
        widget.selfMessengerUserIdOverride ??
        MessengerRuntime.instance.session.messengerUserId;
    _detailsFuture = _rooms.get(widget.roomId);
  }

  Future<void> _refresh() async {
    setState(() {
      _rooms.invalidate(roomId: widget.roomId);
      _detailsFuture = _rooms.get(widget.roomId);
    });
    await _detailsFuture;
  }

  Future<void> _onLongPress(RoomDetails details, RoomParticipant target) async {
    final callerRole = details.viewerRole;
    if (callerRole == RoomMemberRole.member) return; // no admin actions
    await showParticipantActionSheet(
      context: context,
      room: details,
      target: target,
      callerRole: callerRole,
      callerMessengerUserId: _selfMessengerUserId,
      rooms: _rooms,
      // **B21 fix**: после успешного kick/ban/promote/demote экран
      // должен показать актуальный список. Sheet уже pop()-нут и RPC
      // отработал к этому моменту — `_refresh` делает invalidate +
      // fresh `get` (kickUser/banUser уже почистили cache, но invalidate
      // здесь страхует от любого stale-cache кейса, в т.ч. F5-репорта
      // Артёма #7).
      onChanged: () {
        if (mounted) _refresh();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = NsgL10n.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.participantsTitle),
        actions: [
          FutureBuilder<RoomDetails>(
            future: _detailsFuture,
            builder: (context, snap) {
              final details = snap.data;
              if (details == null) return const SizedBox.shrink();
              if (details.viewerRole == RoomMemberRole.member) {
                return const SizedBox.shrink();
              }
              return PopupMenuButton<String>(
                onSelected: (key) {
                  if (key == 'banned') {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            BannedUsersScreen(roomId: widget.roomId),
                      ),
                    );
                  }
                },
                itemBuilder: (_) => [
                  PopupMenuItem<String>(
                    value: 'banned',
                    child: Text(l.participantsBannedMenuItem),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<RoomDetails>(
        future: _detailsFuture,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('${snap.error}', textAlign: TextAlign.center),
              ),
            );
          }
          final details = snap.data;
          if (details == null) {
            return const Center(child: CircularProgressIndicator());
          }
          final showAdminButton =
              details.viewerRole == RoomMemberRole.admin ||
              details.viewerRole == RoomMemberRole.owner;
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              itemCount: details.participants.length,
              itemBuilder: (context, i) {
                final p = details.participants[i];
                final isSelf = p.messengerUserId == _selfMessengerUserId;
                // Issue #6: правый клик (desktop/web) — то же меню действий
                // над участником, что и long-press. Гард ролей остаётся
                // внутри _onLongPress (member → no-op). ListTile не имеет
                // secondary-жеста, поэтому GestureDetector-обёртка;
                // primary-тапы она не перехватывает — ripple сохраняется.
                return GestureDetector(
                  onSecondaryTap: () => _onLongPress(details, p),
                  child: ListTile(
                    leading: NsgAvatarImage(
                      mxcUrl: p.avatarUrl,
                      fallbackName: p.displayName ?? p.matrixUserId,
                      size: 40,
                    ),
                    // TASK77 довесок A: бот в составе комнаты помечен явно —
                    // видно ДО того, как он что-то напишет.
                    title: Row(
                      children: [
                        Flexible(
                          child: Text(
                            p.displayName ?? p.matrixUserId,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (NsgBotBadge.isNonHuman(p.participantKind)) ...[
                          const SizedBox(width: 6),
                          NsgBotBadge(kind: p.participantKind),
                        ],
                      ],
                    ),
                    // **#5663**: подпись участника в этой комнате
                    // («Тренер „Зенит-2014“») вместо технического matrix id;
                    // без подписи — как раньше.
                    subtitle: visibleMemberLabel(p) != null
                        ? Text(
                            visibleMemberLabel(p)!,
                            key: const Key('participantMemberLabel'),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        : Text(
                            p.matrixUserId,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11),
                          ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RoleBadge(role: p.role),
                        if (showAdminButton && !isSelf) ...[
                          const SizedBox(width: 4),
                          IconButton(
                            icon: const Icon(Icons.more_vert),
                            tooltip: 'Действия',
                            onPressed: () => _onLongPress(details, p),
                          ),
                        ],
                      ],
                    ),
                    onLongPress: () => _onLongPress(details, p),
                    // **TASK63**: тап по участнику (не по себе) — профиль
                    // контакта: своё имя / заметка / метки.
                    //
                    // **TASK77 итер.3**: у бота профиля контакта нет (метки
                    // и заметки про программу бессмысленны) — вместо него
                    // карточка бота: описание, владелец, команды и, главное,
                    // режим чтения. Ветвимся ДО push-а профиля.
                    onTap: isSelf
                        ? null
                        : () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  NsgBotBadge.isNonHuman(p.participantKind)
                                  ? BotCardScreen(
                                      botMessengerUserId: p.messengerUserId,
                                      roomId: widget.roomId,
                                    )
                                  : ContactProfileScreen(
                                      contactMessengerUserId: p.messengerUserId,
                                    ),
                            ),
                          ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
