// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'nsg_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class NsgL10nEn extends NsgL10n {
  NsgL10nEn([String locale = 'en']) : super(locale);

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonNewChat => 'New chat';

  @override
  String get commonConnectionLost => 'Connection lost — showing cache';

  @override
  String get chatsListTitle => 'Chats';

  @override
  String get chatsListEmpty => 'No chats yet';

  @override
  String get chatsListLoadFailed => 'Failed to load chats';

  @override
  String get createChatInvalidId => 'Enter numeric messengerUserId';

  @override
  String get createChatPeerUnavailable => 'User unavailable';

  @override
  String get createChatHelp =>
      'Direct chat by messengerUserId. Name search — TASK42.';

  @override
  String get createChatSubmit => 'Create direct chat';

  @override
  String get chatScreenEmpty => 'No messages yet — write the first one';

  @override
  String get chatScreenLoadFailed => 'Failed to load messages';

  @override
  String get chatJumpToLatestTooltip => 'To the latest message';

  @override
  String get chatDateSeparatorToday => 'Today';

  @override
  String get chatDateSeparatorYesterday => 'Yesterday';

  @override
  String get chatScreenSendHint => 'Message…';

  @override
  String get chatScreenSendTooltip => 'Send';

  @override
  String get roomSummaryNoName => '(no name)';

  @override
  String get roomSummaryNoMessages => 'No messages';

  @override
  String get composerSplitTitle => 'Long text';

  @override
  String composerSplitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Will be sent as $count messages',
      one: 'Will be sent as $count message',
    );
    return '$_temp0';
  }

  @override
  String get composerSplitConfirm => 'Send';

  @override
  String composerEditTooLong(int limit) {
    return 'The edit exceeds the $limit-character limit — shorten it';
  }

  @override
  String get composerPasteImageFailed =>
      'Could not paste the image from the clipboard. Save it to a file and attach it with the paperclip.';

  @override
  String get commonUndo => 'Undo';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get roomActionSheetTitle => 'Chat actions';

  @override
  String get roomActionMute => 'Mute';

  @override
  String get roomActionUnmute => 'Unmute';

  @override
  String get roomActionMuteFor1Hour => '1 hour';

  @override
  String get roomActionMuteFor8Hours => '8 hours';

  @override
  String get roomActionMuteFor1Day => '1 day';

  @override
  String get roomActionMuteFor1Week => '1 week';

  @override
  String get roomActionMuteForever => 'Forever';

  @override
  String get roomActionMuteUntilTitle => 'Mute until';

  @override
  String get roomActionPin => 'Pin to top';

  @override
  String get roomActionUnpin => 'Unpin';

  @override
  String roomPinLimitSnack(int limit) {
    return 'You can pin up to $limit chats. Unpin one to pin another.';
  }

  @override
  String get roomActionArchive => 'Archive';

  @override
  String get roomActionUnarchive => 'Unarchive';

  @override
  String get roomActionMarkRead => 'Mark as read';

  @override
  String get roomActionDismissSupport => 'Close (until reply)';

  @override
  String get roomActionReturnToBot => 'Return to bot';

  @override
  String get roomActionLeave => 'Leave chat';

  @override
  String get roomActionLeaveConfirmTitle => 'Leave chat?';

  @override
  String get roomActionLeaveConfirmBody =>
      'You will be removed from the conversation. Other participants will see that you left.';

  @override
  String get roomActionFailedSnack => 'Action failed — try again';

  @override
  String get chatsListFilterMenuTooltip => 'Filter';

  @override
  String get chatsListFilterActive => 'Active';

  @override
  String get chatsListFilterArchived => 'Archived';

  @override
  String get chatsListFilterAll => 'All';

  @override
  String get chatsListSearchTooltip => 'Search';

  @override
  String get chatsListSearchHint => 'Search chats…';

  @override
  String get chatsListSearchClearTooltip => 'Clear';

  @override
  String get chatsListSearchEmpty => 'No matches';

  @override
  String get chatsListProductFilterTooltip => 'Product';

  @override
  String get chatsListProductFilterAll => 'All products';

  @override
  String get chatsListFolderAll => 'All';

  @override
  String get chatsListFolderPersonal => 'Personal';

  @override
  String chatsListFolderProductFallback(int productId) {
    return 'Product $productId';
  }

  @override
  String chatsListFolderRoomCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '$count chat',
    );
    return '$_temp0';
  }

  @override
  String get chatsListFolderSupportSection => 'Support';

  @override
  String get chatsListFolderOtherSection => 'Chats';

  @override
  String get chatsListFolderTeamSection => 'Teams';

  @override
  String get chatsListFolderTournamentSection => 'Tournaments';

  @override
  String get chatsListFolderOtherChatsSection => 'Other chats';

  @override
  String get chatsListFolderSupport => 'Support';

  @override
  String get chatsListFolderCustom => 'Folder';

  @override
  String get savedChatsTitle => 'Saved';

  @override
  String get savedChatsCreateAction => 'New section';

  @override
  String get savedChatsCreateHint => 'Section name';

  @override
  String get savedChatsEmpty =>
      'Send yourself notes, files and links — they sync across all your devices.';

  @override
  String savedChatsLimitReached(int limit) {
    return 'Section limit reached ($limit). Delete an unused one first.';
  }

  @override
  String get savedChatsNameTaken => 'A section with this name already exists.';

  @override
  String get autoCleanupTitle => 'Auto-delete messages';

  @override
  String get autoCleanupHint => 'Pinned messages are never deleted';

  @override
  String get autoCleanupOff => 'Never';

  @override
  String autoCleanupAfterDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'After $days days',
      one: 'After $days day',
    );
    return '$_temp0';
  }

  @override
  String get attachActionSheetTitle => 'Attach';

  @override
  String get attachActionCamera => 'Camera';

  @override
  String get attachActionGallery => 'Gallery';

  @override
  String get attachActionImage => 'Image';

  @override
  String get attachActionFile => 'File';

  @override
  String attachFileTooLarge(String names) {
    return 'Too large (limit 50 MB), not attached: $names';
  }

  @override
  String get attachUploadFailed => 'Upload failed — try again';

  @override
  String attachRejectedType(String filename) {
    return 'Can\'t send “$filename” — this file type isn\'t supported';
  }

  @override
  String attachRejectedExecutable(String filename) {
    return 'Can\'t send “$filename” — executable files aren\'t allowed';
  }

  @override
  String attachRejectedTooLarge(String filename, int maxMb) {
    return 'Can\'t send “$filename” — the file is larger than $maxMb MB';
  }

  @override
  String get fileActionPreview => 'Preview';

  @override
  String get fileActionOpenExternal => 'Open in external app';

  @override
  String get fileActionSave => 'Save to disk';

  @override
  String get fileShowInFolder => 'Open folder';

  @override
  String fileSavedTo(String path) {
    return 'Saved: $path';
  }

  @override
  String fileNoHandler(String filename) {
    return 'No app to open \"$filename\"';
  }

  @override
  String get filePreviewWrapOn => 'Wrap lines';

  @override
  String get filePreviewWrapOff => 'Do not wrap lines';

  @override
  String get fileOpenFailed => 'Could not open the file';

  @override
  String get attachUnnamedFallback => 'Unnamed file';

  @override
  String get attachTooltip => 'Attach file';

  @override
  String get voiceRecordTooltip => 'Hold to record';

  @override
  String get voiceRecordingHint => 'Recording…';

  @override
  String get voiceRecordTooShort => 'Recording too short';

  @override
  String get voiceRecordPermissionDenied => 'Microphone permission denied';

  @override
  String get voiceRecordError => 'Recording failed';

  @override
  String get messageActionSheetTitle => 'Message';

  @override
  String get messageActionEdit => 'Edit';

  @override
  String get messageActionDelete => 'Delete';

  @override
  String get messageActionCopy => 'Copy';

  @override
  String get messageActionEditDialogTitle => 'Edit message';

  @override
  String get messageActionEditSave => 'Save';

  @override
  String get messageActionDeleteConfirmTitle => 'Delete message?';

  @override
  String get messageActionDeleteConfirmBody =>
      'This action cannot be undone. The message will be removed for everyone in the chat.';

  @override
  String get messageEditFailed => 'Edit failed — try again';

  @override
  String get messageDeleteFailed => 'Delete failed — try again';

  @override
  String get messageDeletedPlaceholder => 'Message deleted';

  @override
  String get messageEditedBadge => 'edited';

  @override
  String get messageShowMore => 'Show more';

  @override
  String get messageCopiedSnack => 'Copied';

  @override
  String get messageActionReply => 'Reply';

  @override
  String get messageActionReplyWithMention => 'Reply with mention';

  @override
  String get mentionParticipantAction => 'Mention';

  @override
  String get emojiPickerTitle => 'Choose a reaction';

  @override
  String get emojiInsertPickerTitle => 'Choose an emoji';

  @override
  String get emojiInsertTooltip => 'Emoji';

  @override
  String get stickerTabEmoji => 'Emoji';

  @override
  String get stickerTabStickers => 'Stickers';

  @override
  String get stickerPacksEmpty => 'You have no stickers yet';

  @override
  String get stickerPacksLoadFailed => 'Could not load stickers';

  @override
  String get stickerPacksTitle => 'My stickers';

  @override
  String get stickerPacksNoneHint =>
      'Create a pack and put your own images in it — PNG, WebP or GIF.';

  @override
  String get stickerPackCreate => 'New pack';

  @override
  String get stickerPackNameHint => 'Pack name';

  @override
  String get stickerPackRename => 'Rename';

  @override
  String get stickerPackDelete => 'Delete pack';

  @override
  String stickerPackDeleteConfirm(String name) {
    return 'Delete “$name” together with its stickers?';
  }

  @override
  String get stickerAdd => 'Add sticker';

  @override
  String get stickerNameHint => 'Sticker name';

  @override
  String get stickerNameHelp =>
      'Lowercase latin letters, digits and underscore';

  @override
  String stickerDeleteConfirm(String alias) {
    return 'Delete sticker :$alias:?';
  }

  @override
  String get stickerDelete => 'Delete';

  @override
  String get stickerSave => 'Save';

  @override
  String get stickerActionFailed => 'Something went wrong. Try again';

  @override
  String get emojiCategorySmileys => 'Smileys & emotion';

  @override
  String get emojiCategoryGestures => 'Gestures & people';

  @override
  String get emojiCategoryHearts => 'Hearts & symbols';

  @override
  String get emojiCategoryAnimals => 'Animals & nature';

  @override
  String get emojiCategoryFood => 'Food & drink';

  @override
  String get emojiCategoryActivity => 'Activity & objects';

  @override
  String get emojiCategorySymbols => 'Symbols';

  @override
  String get messageActionCreateTask => 'Create task';

  @override
  String taskCreatedSnack(String taskKey) {
    return 'Task $taskKey created';
  }

  @override
  String get taskCreateFailed => 'Couldn\'t create task';

  @override
  String get taskIntegrationDisabled => 'Task integration is not configured';

  @override
  String composerReplyingTo(String name) {
    return 'Replying to $name';
  }

  @override
  String get composerCancelReply => 'Cancel reply';

  @override
  String get composerEditing => 'Editing';

  @override
  String get composerEditingAlbum => 'Editing album';

  @override
  String get composerFormatBold => 'Bold';

  @override
  String get composerFormatCode => 'Code';

  @override
  String get composerFormatItalic => 'Italic';

  @override
  String get composerCancelEdit => 'Cancel edit';

  @override
  String get messageComposerSaveTooltip => 'Save';

  @override
  String typingSingle(String name) {
    return '$name is typing…';
  }

  @override
  String typingPair(String name1, String name2) {
    return '$name1 and $name2 are typing…';
  }

  @override
  String typingSingleBot(String name) {
    return '$name is thinking…';
  }

  @override
  String typingManyMixed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants are preparing a reply…',
      one: '$count participant is preparing a reply…',
    );
    return '$_temp0';
  }

  @override
  String get roomRenameTitle => 'Rename chat';

  @override
  String get roomRenameHint => 'New chat name';

  @override
  String get roomRenameSave => 'Save';

  @override
  String get roomRenameCancel => 'Cancel';

  @override
  String get roomRenameFailed =>
      'Couldn\'t rename the chat — try again or check your role';

  @override
  String get readReceiptsSheetTitle => 'Seen by';

  @override
  String get readReceiptsSectionRead => 'Read';

  @override
  String get readReceiptsSectionUnread => 'Not read';

  @override
  String readReceiptsLargeGroupHint(int count, int total) {
    return 'Detailed read list is only available for groups of up to 25 members. $count of $total have read.';
  }

  @override
  String get readReceiptsNobodyRead => 'No one has read yet';

  @override
  String readReceiptsCountLabel(int count) {
    return '$count';
  }

  @override
  String get groupDissolveAction => 'Delete group';

  @override
  String groupDissolveConfirmTitle(String name) {
    return 'Delete group «$name»?';
  }

  @override
  String get groupDissolveConfirmBody =>
      'All members will be removed and the chat will close. This cannot be undone.';

  @override
  String get groupDissolveProgress => 'Deleting group…';

  @override
  String groupDissolveFailed(int kicked, int total) {
    return 'Couldn\'t fully delete — try again. Members removed: $kicked of $total.';
  }

  @override
  String get groupDissolveSuccess => 'Group deleted';

  @override
  String typingManyCount(int count) {
    return '$count people are typing…';
  }

  @override
  String get replyChipUnavailable => 'Original message unavailable';

  @override
  String get mentionTypeaheadEmpty => 'No matches';

  @override
  String mentionTypeaheadShowingHeader(int shown, int total) {
    return 'Showing $shown of $total';
  }

  @override
  String get botCommandsTypeaheadHeader => 'Bot commands';

  @override
  String get roleBadgeOwner => 'Owner';

  @override
  String get roleBadgeAdmin => 'Admin';

  @override
  String get roomAdminKickAction => 'Kick from room';

  @override
  String get roomAdminBanAction => 'Ban from room';

  @override
  String get roomAdminPromoteAction => 'Promote to admin';

  @override
  String get roomAdminPromoteOwnerAction => 'Promote to owner';

  @override
  String get roomAdminDemoteAction => 'Demote to member';

  @override
  String roomAdminKickConfirmTitle(String name) {
    return 'Kick $name?';
  }

  @override
  String roomAdminKickConfirmBody(String name) {
    return '$name can be re-invited later.';
  }

  @override
  String roomAdminBanConfirmTitle(String name) {
    return 'Ban $name?';
  }

  @override
  String roomAdminBanConfirmBody(String name) {
    return '$name cannot rejoin until unbanned.';
  }

  @override
  String get roomAdminLastOwnerError =>
      'Cannot demote the last owner. Promote another member first.';

  @override
  String get roomAdminInsufficientPowerError =>
      'You don\'t have permission to perform this action.';

  @override
  String get roomAdminGenericError => 'Action failed — try again.';

  @override
  String get bannedUsersTitle => 'Banned users';

  @override
  String get bannedUsersEmpty => 'No banned users';

  @override
  String get bannedUsersUnbanAction => 'Unban';

  @override
  String get bannedUsersUnbanSuccess =>
      'Unbanned — invite them again if needed';

  @override
  String get bannedUsersReinviteAction => 'Re-invite';

  @override
  String get bannedUsersReinviteSuccess => 'Invitation sent';

  @override
  String roomParticipantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String participantsHoverMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more',
      one: '$count more',
    );
    return '$_temp0';
  }

  @override
  String get participantsTitle => 'Participants';

  @override
  String get participantsBannedMenuItem => 'Banned users';

  @override
  String get notificationSettingsTitle => 'Notifications';

  @override
  String get notificationSettingsPreviewTitle => 'Show message preview';

  @override
  String get notificationSettingsPreviewSubtitle =>
      'Display sender and message text on the lock screen. Turn off to hide content.';

  @override
  String get notificationSettingsReadReceiptsTitle => 'Send read receipts';

  @override
  String get notificationSettingsReadReceiptsSubtitle =>
      'Others see when you\'ve read their messages. Turn off to read privately.';

  @override
  String get notificationSettingsSaveFailed =>
      'Couldn\'t save settings — try again';

  @override
  String get settingsPrivacySectionTitle => 'Privacy';

  @override
  String get notificationSettingsDiscoverableTitle => 'Findable in search';

  @override
  String get notificationSettingsDiscoverableSubtitle =>
      'Others can find you by name or email. Turn off to hide from search.';

  @override
  String get connectionStateHealthy => 'Connected';

  @override
  String get connectionStateReconnecting => 'Reconnecting…';

  @override
  String get connectionStateDisconnected => 'Connection lost';

  @override
  String get supportTeamTitle => 'Support team';

  @override
  String get supportTeamEmpty => 'No team members yet';

  @override
  String get supportTeamAddByEmail => 'By email';

  @override
  String get supportTeamAddHint => 'Add operator by email';

  @override
  String get supportTeamAddAction => 'Add';

  @override
  String get supportTeamRemoveAction => 'Remove';

  @override
  String get supportTeamTierEscalation => 'Escalation';

  @override
  String get supportTeamMakeEscalation => 'Make senior (escalation)';

  @override
  String get supportTeamMakeFrontline => 'Move back to front line';

  @override
  String get supportTeamMakeOwner => 'Make admin';

  @override
  String get supportTeamRevokeOwner => 'Revoke admin';

  @override
  String get supportTeamTimeoutLabel => 'Auto-escalation timeout';

  @override
  String get supportTeamMinutesShort => 'min';

  @override
  String get supportTeamRoleOwner => 'Owner';

  @override
  String get supportTeamRoleMember => 'Operator';

  @override
  String get supportTeamBotBadge => 'Bot';

  @override
  String get supportTeamUnavailable => 'Support team is not available';

  @override
  String get supportTeamAmbiguousProduct =>
      'This product key exists in more than one tenant — the server cannot tell which team you mean. Ask the platform admin to remove the duplicate.';

  @override
  String get supportTeamActionFailed => 'Action failed — please try again';

  @override
  String get supportTeamLeaveAction => 'Leave team';

  @override
  String get supportTeamLeaveConfirmTitle => 'Leave the support team?';

  @override
  String get supportTeamLeaveConfirmBody =>
      'You will stop receiving requests for this product and will be removed from its support chats. The team owner can add you back.';

  @override
  String get supportTeamLeaveLastOwner =>
      'You are the only owner of this team. Make someone else an administrator first — otherwise nobody could manage the team.';

  @override
  String get supportTeamRemoveConfirmTitle => 'Remove from the team?';

  @override
  String supportTeamRemoveConfirmBody(String name) {
    return '$name will stop receiving requests for this product and will be removed from its support chats.';
  }

  @override
  String get supportTeamAddNotFound =>
      'No user with that email. They must sign in to the app at least once first.';

  @override
  String get supportTeamRetry => 'Retry';

  @override
  String get escalateToDevelopersAction => 'Contact developers';

  @override
  String get escalateToDevelopersDone => 'NSG team connected';

  @override
  String get escalateToDevelopersFailed =>
      'Failed to connect the team — please try again';

  @override
  String get escalateSupportAction => 'Call senior operator';

  @override
  String get escalateSupportDone => 'Senior operator connected';

  @override
  String get escalateSupportFailed => 'Escalation failed — please try again';

  @override
  String get escalateSupportNoop =>
      'No one to escalate — no higher tier or already here';

  @override
  String objectRoomsCatalogTitle(String product) {
    return 'Object chats — $product';
  }

  @override
  String get objectRoomsCatalogEmpty => 'No object chats yet';

  @override
  String get objectRoomsCatalogUnavailable => 'Catalog is not available';

  @override
  String get objectRoomsCatalogJoinFailed =>
      'Failed to join the chat — please try again';

  @override
  String get objectRoomsCatalogMemberBadge => 'Joined';

  @override
  String get objectRoomsCatalogLeaveAction => 'Leave chat';

  @override
  String get objectRoomsCatalogLeaveDone => 'You left the chat';

  @override
  String get objectRoomsCatalogEntry => 'Object chats';

  @override
  String get callStartTooltip => 'Call';

  @override
  String get callAlreadyActive => 'A call is already in progress';

  @override
  String callOutgoingTitle(String peer) {
    return 'Calling $peer…';
  }

  @override
  String callIncomingTitle(String caller) {
    return '$caller is calling';
  }

  @override
  String get callIncomingSubtitle => 'Incoming call';

  @override
  String get callConnecting => 'Connecting…';

  @override
  String get callAccept => 'Accept';

  @override
  String get callDecline => 'Decline';

  @override
  String get callHangup => 'Hang up';

  @override
  String get callMute => 'Mute';

  @override
  String get callUnmute => 'Unmute';

  @override
  String get callSpeakerOn => 'Speaker on';

  @override
  String get callSpeakerOff => 'Speaker off';

  @override
  String get callPeerFallback => 'Contact';

  @override
  String get callEndedGeneric => 'Call ended';

  @override
  String get callEndedDeclined => 'Call declined';

  @override
  String get callEndedMicDenied => 'Allow microphone access';

  @override
  String get callEndedFailed => 'Call error';

  @override
  String get conferenceStartTooltip => 'Group call';

  @override
  String get conferenceTitle => 'Group call';

  @override
  String conferenceIncomingTitle(String room) {
    return 'Group call in $room';
  }

  @override
  String conferenceIncomingCaller(String caller) {
    return '$caller is inviting you';
  }

  @override
  String conferenceMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get conferenceOngoingBannerTitle => 'Group call in progress';

  @override
  String get conferenceJoin => 'Join';

  @override
  String conferenceEndedFull(int max) {
    return 'Conference is full (max $max)';
  }

  @override
  String get conferenceYou => 'You';

  @override
  String get conferencePairFailed => 'No connection';

  @override
  String get conferenceShareScreen => 'Share screen';

  @override
  String get conferenceStopScreenShare => 'Stop sharing';

  @override
  String get conferenceSelfPresenting => 'You are sharing your screen';

  @override
  String conferencePresenting(String name) {
    return '$name is sharing their screen';
  }

  @override
  String conferenceShareBusy(String name) {
    return '$name is sharing right now';
  }

  @override
  String get conferenceShowParticipants => 'Participants';

  @override
  String get conferenceShowScreen => 'Presenter\'s screen';

  @override
  String get conferencePickSourceTitle => 'What do you want to share?';

  @override
  String get conferencePickSourceEmpty => 'No sources found';

  @override
  String get conferenceSourceScreen => 'Screen';

  @override
  String get conferenceSourceWindow => 'Window';

  @override
  String get messageActionForward => 'Forward';

  @override
  String get messageActionPin => 'Pin';

  @override
  String get messageActionUnpin => 'Unpin';

  @override
  String get pinnedMessagesTitle => 'Pinned message';

  @override
  String get messagePinnedSnack => 'Message pinned';

  @override
  String get messageUnpinnedSnack => 'Message unpinned';

  @override
  String get pinMessageFailed => 'Failed to pin message';

  @override
  String get unpinMessageFailed => 'Failed to unpin message';

  @override
  String get pinNotAllowed => 'Only admins can pin messages here';

  @override
  String get messageActionSelect => 'Select';

  @override
  String selectedCountTitle(int count) {
    return '$count selected';
  }

  @override
  String get messageActionShare => 'Share';

  @override
  String get forwardPickerTitle => 'Forward to…';

  @override
  String get forwardSearchHint => 'Search chats';

  @override
  String get forwardNoRooms => 'No chats to forward to';

  @override
  String get forwardedSnack => 'Forwarded';

  @override
  String forwardMultiButton(int count) {
    return 'Forward ($count)';
  }

  @override
  String forwardedToChatsSnack(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Forwarded to $count chats',
      one: 'Forwarded to $count chat',
    );
    return '$_temp0';
  }

  @override
  String get forwardOpenChat => 'Open';

  @override
  String get forwardFailed => 'Couldn\'t forward — try again';

  @override
  String get shareFailed => 'Couldn\'t share — try again';

  @override
  String get messageActionCopyImage => 'Copy image';

  @override
  String get imageCopiedSnack => 'Image copied to clipboard';

  @override
  String get messageActionCancelSend => 'Cancel sending';

  @override
  String get messageCancelSendFailed => 'Couldn\'t cancel sending';

  @override
  String get imageCopyFailed => 'Couldn\'t copy the image';

  @override
  String get sharePickerTitle => 'Send to…';

  @override
  String shareConfirmTitle(String name) {
    return 'Send to $name?';
  }

  @override
  String shareConfirmFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '$count file',
    );
    return '$_temp0';
  }

  @override
  String get shareSend => 'Send';

  @override
  String shareProgress(int current, int total) {
    return 'Sending $current of $total…';
  }

  @override
  String get shareSent => 'Sent';

  @override
  String get shareQueued => 'Added to send queue';

  @override
  String get shareSomeFailed => 'Some items couldn\'t be sent';

  @override
  String shareFileTooLarge(String names) {
    return 'Too large to send: $names';
  }

  @override
  String get shareBusy => 'Sending is still in progress';

  @override
  String messageForwardedFrom(String name) {
    return 'Forwarded from $name';
  }

  @override
  String get forwardSourceUnavailable => 'Source chat is unavailable';

  @override
  String get commonOk => 'OK';

  @override
  String get statusCardOpenLink => 'Open';

  @override
  String get integrationsTitle => 'Integrations';

  @override
  String get integrationsAutopostsSection => 'Autoposts';

  @override
  String get integrationsBotsSection => 'Bots';

  @override
  String get integrationsAddAutopost => 'Add autopost';

  @override
  String get integrationsEmpty => 'No autoposts yet';

  @override
  String get integrationsLoadFailed => 'Failed to load integrations';

  @override
  String get integrationsNameLabel => 'Name';

  @override
  String get integrationsNameHint => 'e.g. CI · Deploy';

  @override
  String get integrationsCreate => 'Create';

  @override
  String get integrationsWebhookUrlLabel => 'Webhook URL';

  @override
  String get integrationsWebhookUrlOnce =>
      'Copy this URL now — the token is shown only once.';

  @override
  String get integrationsCopied => 'URL copied';

  @override
  String get integrationsCopy => 'Copy';

  @override
  String get integrationsTestPost => 'Test post';

  @override
  String get integrationsRotateToken => 'Regenerate token';

  @override
  String get integrationsEnable => 'Enable';

  @override
  String get integrationsDisable => 'Disable';

  @override
  String get integrationsDelete => 'Delete';

  @override
  String get integrationsDeleteConfirmTitle => 'Delete autopost?';

  @override
  String get integrationsDeleteConfirmBody =>
      'The webhook will stop working and its URL will be revoked.';

  @override
  String get integrationsDisabledBadge => 'disabled';

  @override
  String integrationsLastPost(String when) {
    return 'last post $when';
  }

  @override
  String get integrationsNeverPosted => 'no posts yet';

  @override
  String get integrationsTestPostSent => 'Test post sent';

  @override
  String get integrationsActionFailed => 'Action failed — try again';

  @override
  String get integrationsCopiedGeneric => 'Copied';

  @override
  String get integrationsAddBot => 'Add bot';

  @override
  String get integrationsBotsEmpty => 'No bots yet';

  @override
  String get integrationsBotNameHint => 'e.g. Deploy Bot';

  @override
  String get integrationsBotWebhookUrlLabel => 'Webhook URL';

  @override
  String get integrationsBotWebhookUrlHint => 'https://example.com/webhook';

  @override
  String get integrationsBotWebhookUrlInvalid => 'Enter a valid https:// URL';

  @override
  String get integrationsBotCredentialsTitle => 'Bot credentials';

  @override
  String get integrationsBotCredentialsOnce =>
      'These secrets are shown only once — copy them now.';

  @override
  String get integrationsBotTokenLabel => 'Bot token';

  @override
  String get integrationsBotSecretLabel => 'Webhook secret';

  @override
  String get integrationsApiBaseLabel => 'API base';

  @override
  String get integrationsRoomIdLabel => 'Room ID';

  @override
  String get integrationsBotUserIdLabel => 'Bot user id';

  @override
  String get integrationsBotUserIdCaption =>
      'Use it to filter out the bot\'s own echoed messages.';

  @override
  String get integrationsEventsLabel => 'Events';

  @override
  String get integrationsBotHandoffHint =>
      'Hand these credentials to your developer together with a link to the documentation.';

  @override
  String get integrationsRotateSecret => 'Regenerate secret';

  @override
  String get integrationsBotDeleteConfirmTitle => 'Delete bot?';

  @override
  String get integrationsBotDeleteConfirmBody =>
      'The bot will be removed from the room and its webhook subscription deleted.';

  @override
  String get botsAdminTitle => 'Bots';

  @override
  String get botsAdminEmpty =>
      'No bots yet. A bot is a program that posts to chats with its own token.';

  @override
  String get botsAdminLoadFailed => 'Failed to load bots';

  @override
  String get botsAdminActionFailed => 'Action failed — try again';

  @override
  String get botsAdminCreate => 'Add bot';

  @override
  String get botsAdminNameLabel => 'Name';

  @override
  String get botsAdminNameHint => 'Deploy notifier';

  @override
  String get botsAdminOwnerEmailLabel => 'Owner email';

  @override
  String get botsAdminOwnerEmailHint => 'owner@company.com';

  @override
  String get botsAdminCapabilitiesLabel => 'What the bot is allowed to do';

  @override
  String get botsAdminCapReadOnly => 'Read only';

  @override
  String get botsAdminCapSendMessages => 'Send messages';

  @override
  String get botsAdminCapManageRoom => 'Manage chats';

  @override
  String get botsAdminCapWebhookTarget => 'Receive webhooks';

  @override
  String get botsAdminNoCapabilities => 'no capabilities';

  @override
  String get botsAdminNoCommands => 'no commands declared';

  @override
  String botsAdminCommandsLabel(String commands) {
    return 'Commands: $commands';
  }

  @override
  String get botsAdminReadModeLabel => 'What the bot reads';

  @override
  String get botsAdminReadModeAll => 'Reads ALL messages';

  @override
  String get botsAdminReadModeAllHint =>
      'The bot sees every message in the chats it belongs to — including messages not addressed to it';

  @override
  String get botsAdminReadModeAddressed =>
      'Reads only messages addressed to it';

  @override
  String get botsAdminReadModeAddressedHint =>
      'Mentions, «/» commands, replies to its messages, discussions it takes part in and 1:1 chats. The rest of the conversation is never delivered to the bot';

  @override
  String get botsAdminReadModeAllowAll => 'Allow reading all messages';

  @override
  String get botsAdminReadModeRestrict =>
      'Limit reading to messages addressed to it';

  @override
  String get botsAdminReadModeConfirmTitle => 'Let the bot read everything?';

  @override
  String get botsAdminReadModeConfirmBody =>
      'The bot will see every message in the chats it belongs to — including messages not addressed to it. Enable this only for bots you trust.';

  @override
  String get botsAdminTokenTitle => 'Bot access token';

  @override
  String get botsAdminTokenOnce =>
      'Shown once. Save it now — if lost, the only way back is to rotate the token.';

  @override
  String get botsAdminRotateToken => 'Rotate token';

  @override
  String get botsAdminRotateConfirmTitle => 'Rotate token?';

  @override
  String get botsAdminRotateConfirmBody =>
      'The current token stops working immediately. The bot will go silent until its program is updated with the new token. The bot itself, its chats and its history are kept.';

  @override
  String get botsAdminEnable => 'Enable';

  @override
  String get botsAdminDisable => 'Disable';

  @override
  String get botsAdminDisabledBadge => 'disabled';

  @override
  String get botsAdminAddToRoom => 'Add to chat';

  @override
  String get botsAdminAddToRoomTitle => 'Choose a chat';

  @override
  String get botsAdminAddedToRoom => 'Bot added to the chat';

  @override
  String get botsAdminAlreadyInRoom => 'Already added';

  @override
  String get botsAdminNoRooms => 'No chats available';

  @override
  String get botsAdminAudit => 'Audit log';

  @override
  String botsAdminAuditTitle(String name) {
    return 'Audit log — $name';
  }

  @override
  String get botsAdminAuditEmpty => 'No events yet';

  @override
  String get botsAdminAuditActorBot => 'the bot itself';

  @override
  String get botsAdminAuditActorSystem => 'system';

  @override
  String get botsAdminAuditCreated => 'Bot created';

  @override
  String get botsAdminAuditTokenRotated => 'Token rotated';

  @override
  String get botsAdminAuditEnabled => 'Enabled';

  @override
  String get botsAdminAuditDisabled => 'Disabled';

  @override
  String get botsAdminAuditAddedToRoom => 'Added to a chat';

  @override
  String get botsAdminAuditCapabilityDenied => 'Action denied';

  @override
  String get botsAdminAuditRemovedFromRoom => 'Removed from a chat';

  @override
  String get botsAdminAuditDiscoverableOn => 'Made visible in search';

  @override
  String get botsAdminAuditDiscoverableOff => 'Hidden from search';

  @override
  String get botsAdminAuditReadModeSet => 'Reading mode changed';

  @override
  String get platformAdminCreateTenant => 'New tenant';

  @override
  String get platformAdminCreateProduct => 'New product';

  @override
  String get platformAdminKeyLabel => 'Key (lowercase latin, digits, _ and -)';

  @override
  String get platformAdminNameLabel => 'Name';

  @override
  String get platformAdminCreateAction => 'Create';

  @override
  String get platformAdminKeyInvalid =>
      'Invalid key: lowercase latin, digits, _ and -, at least 2 characters';

  @override
  String get platformAdminAlreadyExists => 'That key is already taken';

  @override
  String get platformAdminCreated => 'Created';

  @override
  String get platformAdminDeleteProduct => 'Delete product';

  @override
  String platformAdminDeleteProductConfirm(Object name) {
    return 'Delete product “$name”? Its support team and issued access keys go with it. This cannot be undone.';
  }

  @override
  String platformAdminDeleteProductBusy(Object what) {
    return 'Product is in use and was not deleted: $what. Clear that first — otherwise conversations would outlive the product.';
  }

  @override
  String get platformAdminDeleted => 'Deleted';

  @override
  String platformAdminBusyRooms(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms',
      one: '$count room',
    );
    return '$_temp0';
  }

  @override
  String platformAdminBusyTickets(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets',
      one: '$count ticket',
    );
    return '$_temp0';
  }

  @override
  String platformAdminBusyBots(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bots',
      one: '$count bot',
    );
    return '$_temp0';
  }

  @override
  String platformAdminBusyIdentities(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count users',
      one: '$count user',
    );
    return '$_temp0';
  }

  @override
  String platformAdminBusyDevices(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '$count device',
    );
    return '$_temp0';
  }

  @override
  String platformAdminBusyWebhooks(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count webhooks',
      one: '$count webhook',
    );
    return '$_temp0';
  }

  @override
  String get platformAdminTenantSupport => 'Tenant support';

  @override
  String get platformAdminTenantSupportHint =>
      'These people belong to every product team of the tenant. Remove here and they disappear from all of them at once.';

  @override
  String get platformAdminTenantSupportEmpty =>
      'Nobody — operators are listed per product team';

  @override
  String get platformAdminTenantSupportAdd => 'Add to tenant support';

  @override
  String get platformAdminTenantSupportRemove => 'Remove from tenant support';

  @override
  String platformAdminTenantSupportRemoveConfirm(Object name) {
    return 'Remove $name from tenant support? They will disappear from every product team of this tenant.';
  }

  @override
  String get supportTeamInherited => 'From tenant';

  @override
  String supportTeamRemoveInheritedConfirm(Object name) {
    return '$name comes from tenant support. Remove them from this product only? They stay in other products.';
  }

  @override
  String get platformAdminNoProducts => 'No products';

  @override
  String get platformAdminNoSupportTeam => 'No support team';

  @override
  String platformAdminSupportTeamSize(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Support: $count members',
      one: 'Support: $count member',
    );
    return '$_temp0';
  }

  @override
  String get platformAdminCreateSupportTeam => 'Set up support';

  @override
  String get platformAdminSetOwner => 'Change owner';

  @override
  String get platformAdminOwnerEmailLabel => 'Owner email';

  @override
  String get platformAdminOwnerEmailHint =>
      'The person must have signed in already: the email is matched against existing users, no account is created';

  @override
  String platformAdminOwnerNotFound(String email) {
    return 'User $email not found — they have never signed in';
  }

  @override
  String get platformAdminSupportMembers => 'Members';

  @override
  String get platformAdminTitle => 'Platform';

  @override
  String get platformAdminEmpty =>
      'No tenants — or no access. The list is served only to platform admins.';

  @override
  String get platformAdminActionFailed => 'Action failed — try again';

  @override
  String get platformAdminStatusEnabled => 'enabled';

  @override
  String get platformAdminStatusDisabled => 'disabled';

  @override
  String get platformAdminSecretSet => 'secret set';

  @override
  String get platformAdminSecretMissing => 'no secret';

  @override
  String platformAdminGraceUntil(String until) {
    return 'previous secret valid until $until';
  }

  @override
  String get platformAdminEnableGenerate => 'Enable & generate secret';

  @override
  String get platformAdminRotate => 'Rotate secret';

  @override
  String get platformAdminRotateTitle => 'Rotate secret?';

  @override
  String get platformAdminRotateBody =>
      'A new secret will be issued. The old one keeps working for the grace period below, then dies.';

  @override
  String platformAdminGraceLabel(int max) {
    return 'Grace, minutes (max $max)';
  }

  @override
  String get platformAdminSecretTitle => 'Tenant service secret';

  @override
  String get platformAdminSecretOnce =>
      'The secret is shown ONCE. The server stores only its hash — if lost, the only way back is rotation.';

  @override
  String get platformAdminDisable => 'Disable';

  @override
  String get platformAdminDisableConfirmTitle => 'Disable issued-token mode?';

  @override
  String get platformAdminDisableConfirmBody =>
      'Kill-switch: both secret hashes are wiped and the product loses access immediately. Re-enabling issues a brand-new secret.';

  @override
  String get platformAdminAudit => 'Audit log';

  @override
  String platformAdminAuditTitle(String name) {
    return 'Audit — $name';
  }

  @override
  String get platformAdminAuditEmpty => 'No events yet';

  @override
  String get platformAdminAuditEnabledGenerated => 'Enabled, secret generated';

  @override
  String get platformAdminAuditRotated => 'Secret rotated';

  @override
  String get platformAdminAuditDisabled => 'Disabled';

  @override
  String get myBotsTitle => 'My bots';

  @override
  String get myBotsEmpty =>
      'No bots yet. A bot is a program that posts to chats under its own account using an access token: deploy notifications, reminders, integrations. Create one, add it to your chats — or make it public so others can find it in search.';

  @override
  String get myBotsDiscoverable => 'Visible in search';

  @override
  String get myBotsDiscoverableSubtitle =>
      'Anyone can find the bot and add it to their chats';

  @override
  String get myBotsPublicBadge => 'in search';

  @override
  String get myBotsMakeDiscoverable => 'Show in search';

  @override
  String get myBotsMakeHidden => 'Hide from search';

  @override
  String get myBotsRooms => 'Bot\'s chats';

  @override
  String myBotsRoomsTitle(String name) {
    return 'Chats — $name';
  }

  @override
  String get myBotsRoomsEmpty => 'The bot is not in any chats yet';

  @override
  String get myBotsRevoke => 'Remove';

  @override
  String get myBotsRevokeConfirmTitle => 'Remove bot from this chat?';

  @override
  String get myBotsRevokeConfirmBody =>
      'The bot will leave the chat. Its messages stay; the bot can be added back later.';

  @override
  String get myBotsRevoked => 'Bot removed from the chat';

  @override
  String myBotsLimitReached(int limit) {
    return 'Bot limit reached ($limit). Rotate a token or reuse an existing bot instead of creating a new one.';
  }

  @override
  String get myBotsDescription => 'Description';

  @override
  String get myBotsDescriptionEmpty =>
      'No description — the catalog will show this bot without explaining what it does';

  @override
  String get myBotsEditDescription => 'Edit description';

  @override
  String get myBotsDescriptionHint => 'What does this bot do';

  @override
  String get botCatalogTitle => 'Add a bot';

  @override
  String get botCatalogIntro =>
      'The bot will get access to this chat. Check what it reads — that is the main thing to verify before letting someone else\'s program in.';

  @override
  String get botCatalogEmpty =>
      'No public bots yet. A bot appears in the catalog only when its owner turns on search visibility.';

  @override
  String get botCatalogLoadFailed => 'Could not load the bot catalog';

  @override
  String get botCatalogConnect => 'Connect';

  @override
  String botCatalogConnected(String name) {
    return 'Bot «$name» connected to the chat';
  }

  @override
  String get botCatalogNoDescription => 'The author added no description';

  @override
  String get botCardTitle => 'Bot';

  @override
  String get openBotCardAction => 'Bot card';

  @override
  String botCardOwner(String owner) {
    return 'Owner: $owner';
  }

  @override
  String get botCardCommandsTitle => 'Commands';

  @override
  String get botCardAddToRoom => 'Add to a chat…';

  @override
  String get botCardRemoveFromRoom => 'Disconnect from this chat';

  @override
  String get botCardRemoveConfirmTitle => 'Disconnect the bot?';

  @override
  String botCardRemoveConfirmBody(String name) {
    return '«$name» will leave the chat and stop receiving its messages. What the bot already wrote stays.';
  }

  @override
  String get botCardRemoveAction => 'Disconnect';

  @override
  String get botCardRemoved => 'Bot disconnected from the chat';

  @override
  String get botCardUnavailable => 'This bot is not available';

  @override
  String botCardAddedToRoom(String room) {
    return 'Bot added to «$room»';
  }

  @override
  String get botCardPickRoomTitle => 'Which chat to add it to';

  @override
  String get botCardNoAdminRooms =>
      'No chats where you are the owner or an admin — only a chat admin can connect a bot';

  @override
  String get botsPrivacyUnboundTitle => 'Privacy will not apply everywhere';

  @override
  String botsPrivacyUnboundBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count event subscriptions were created by the platform administrator and are not bound to the bot, so the read mode does not apply to them.',
      one:
          'One event subscription was created by the platform administrator and is not bound to the bot, so the read mode does not apply to it.',
    );
    return '$_temp0 History reading is restricted for the bot, but the event stream will keep flowing in full.';
  }

  @override
  String get pulseTitle => 'Monitoring';

  @override
  String get pulseNoAccess => 'You don\'t have access to monitoring.';

  @override
  String get pulseEmpty => 'No monitors yet';

  @override
  String get pulseLoadFailed => 'Failed to load monitoring';

  @override
  String get pulseLoadFailedOffline => 'No connection to the server';

  @override
  String get pulseActionFailed => 'Action failed — try again';

  @override
  String get pulseAddFolder => 'Folder';

  @override
  String get pulseAddMonitor => 'Monitor';

  @override
  String get pulseNewFolder => 'New folder';

  @override
  String get pulseNewMonitor => 'New monitor';

  @override
  String get pulseNameLabel => 'Name';

  @override
  String get pulseFolderNameHint => 'e.g. Production';

  @override
  String get pulseMonitorNameHint => 'e.g. Nightly backup';

  @override
  String get pulseCreate => 'Create';

  @override
  String get pulseRename => 'Rename';

  @override
  String get pulseParentFolderLabel => 'Folder';

  @override
  String get pulseFolderRoot => 'Root';

  @override
  String get pulsePeriodLabel => 'Period';

  @override
  String get pulseGraceLabel => 'Grace period (sec)';

  @override
  String get pulsePeriod60s => '60 sec';

  @override
  String get pulsePeriod5m => '5 min';

  @override
  String get pulsePeriod15m => '15 min';

  @override
  String get pulsePeriod30m => '30 min';

  @override
  String get pulsePeriod1h => '1 hour';

  @override
  String get pulsePeriod24h => '24 hours';

  @override
  String pulseLastSignal(String when) {
    return 'signal $when';
  }

  @override
  String get pulseNoSignal => 'no signal yet';

  @override
  String get pulseBadgeLate => 'late';

  @override
  String get pulseBadgeDown => 'down';

  @override
  String get pulsePaused => 'paused';

  @override
  String pulseDetailPeriodGrace(String period, int grace) {
    return 'Period $period · grace ${grace}s';
  }

  @override
  String get pulseLastSignalLabel => 'Last signal';

  @override
  String get pulseIncidents => 'Incidents';

  @override
  String get pulseNoIncidents => 'No incidents';

  @override
  String get pulseAck => 'Take';

  @override
  String get pulseIncidentOpen => 'open';

  @override
  String get pulseIncidentResolved => 'resolved';

  @override
  String get pulseIncidentAcked => 'in progress';

  @override
  String get pulsePause => 'Pause';

  @override
  String get pulseResume => 'Resume';

  @override
  String get pulseRotateToken => 'Regenerate token';

  @override
  String get pulseDelete => 'Delete';

  @override
  String get pulseDeleteMonitorConfirmTitle => 'Delete monitor?';

  @override
  String get pulseDeleteMonitorConfirmBody =>
      'The monitor and its beat token will stop working and its history will be removed.';

  @override
  String get pulseDeleteFolderConfirmTitle => 'Delete folder?';

  @override
  String get pulseDeleteFolderConfirmBody =>
      'Only empty folders can be deleted.';

  @override
  String get pulseFolderNotEmpty => 'Folder is not empty';

  @override
  String get pulseBeatUrlLabel => 'Beat URL';

  @override
  String get pulseBeatTokenLabel => 'Token';

  @override
  String get pulseBeatUrlOnce =>
      'Copy this now — the token is shown only once.';

  @override
  String get pulseCurlHint => 'Ready-to-use snippet:';

  @override
  String get pulseCopy => 'Copy';

  @override
  String get pulseCopied => 'Copied';

  @override
  String get pulseAlerts => 'Alerts';

  @override
  String get pulseAddRule => 'Add rule';

  @override
  String get pulseNoRules => 'No alert rules';

  @override
  String get pulseRoomLabel => 'Room';

  @override
  String get pulsePickRoom => 'Pick a room';

  @override
  String get pulseMinSeverityLabel => 'Minimum severity';

  @override
  String get pulseStatusLabel => 'Status';

  @override
  String get pulseSeverityWarn => 'Warning';

  @override
  String get pulseSeverityError => 'Error';

  @override
  String get pulseSeverityDown => 'Down';

  @override
  String get pulseEscalateAfterLabel => 'Escalate after (min)';

  @override
  String get pulseLevel1Label => 'Responsible (MUID)';

  @override
  String get pulseLevel1Helper =>
      'Comma-separated messenger user ids to DM on escalation.';

  @override
  String get pulseMembers => 'Members';

  @override
  String pulseMembersOf(String name) {
    return 'Members · $name';
  }

  @override
  String get pulseAddMember => 'Add member';

  @override
  String get pulseRemoveMember => 'Revoke access';

  @override
  String get pulseNoMembers => 'No members yet';

  @override
  String get pulseRoleOwner => 'Owner';

  @override
  String get pulseRoleAdmin => 'Admin';

  @override
  String get pulseRoleViewer => 'Viewer';

  @override
  String get pulseRoleLabel => 'Role';

  @override
  String get pulseRoleInherited => 'Inherited from folder';

  @override
  String get pulseMemberInheritedHint =>
      'Access comes from a parent folder. Change it there.';

  @override
  String get pulseLastOwnerError =>
      'The last owner cannot be removed or demoted.';

  @override
  String get pulsePickMember => 'Pick a person';

  @override
  String get pulseMemberSearchHint => 'Email or nickname';

  @override
  String get pulseMemberSearchEmpty => 'Nobody found';

  @override
  String get pulseReadOnlyHint => 'You have view-only access';

  @override
  String pulseRuleSummary(String severity, String room) {
    return '≥ $severity → room $room';
  }

  @override
  String get pulseDeleteRule => 'Delete rule';

  @override
  String get contactTitle => 'Contact';

  @override
  String get contactCustomNameLabel => 'Custom name';

  @override
  String get contactCustomNameHelper =>
      'Only you see it — in the chat list and participants';

  @override
  String get contactNoteLabel => 'Note';

  @override
  String get contactNoteHelper => 'Private note about this contact';

  @override
  String get contactSave => 'Save';

  @override
  String get contactSaved => 'Saved';

  @override
  String get contactSaveFailed => 'Failed to save';

  @override
  String get contactLabelsTitle => 'Labels';

  @override
  String get contactNewLabel => 'New label';

  @override
  String get contactNewLabelHint => 'E.g.: office, Moscow…';

  @override
  String get contactCreate => 'Create';

  @override
  String get contactCreateLabelFailed => 'Failed to create label';

  @override
  String contactRenameLabelMenu(Object name) {
    return 'Rename “$name”';
  }

  @override
  String get contactRenameLabelTitle => 'Rename label';

  @override
  String get contactDeleteLabel => 'Delete label';

  @override
  String contactDeleteLabelConfirm(Object name) {
    return 'Delete label “$name”?';
  }

  @override
  String get contactDeleteLabelBody =>
      'The label will be removed from all contacts.';

  @override
  String get contactDelete => 'Delete';

  @override
  String get contactRenameFailed => 'Failed to rename';

  @override
  String get contactDeleteLabelFailed => 'Failed to delete label';

  @override
  String get contactLoadFailed => 'Failed to load contact';

  @override
  String get contactBlock => 'Block';

  @override
  String get contactUnblock => 'Unblock';

  @override
  String get contactBlocked => 'Blocked';

  @override
  String contactBlockConfirm(Object name) {
    return 'Block $name?';
  }

  @override
  String get contactBlockBody =>
      'They won\'t be able to message you, and you both stop getting notifications from each other. You can undo this later.';

  @override
  String get contactBlockFailed => 'Failed to block';

  @override
  String get contactUnblockFailed => 'Failed to unblock';

  @override
  String get contactUnblocked => 'Unblocked';

  @override
  String get sharedContactListTitle => 'Contacts';

  @override
  String get sharedContactListAddAll => 'Add all';

  @override
  String get sharedContactShareLabel => 'Share list';

  @override
  String get sharedContactTitle => 'Contact';

  @override
  String get sharedContactAdd => 'Add';

  @override
  String get sharedContactAlreadyKnown => 'Already in list';

  @override
  String get sharedContactShare => 'Share contact';

  @override
  String get contactAddedToContacts => 'Added to contacts';

  @override
  String get contactRequestOfferTitle => 'Can\'t message directly';

  @override
  String contactRequestOfferBody(Object name) {
    return '$name limited who can message them. Send a request with your card — they decide whether to reply.';
  }

  @override
  String get contactRequestSend => 'Send request';

  @override
  String get contactRequestSent => 'Request sent';

  @override
  String get contactRequestSendFailed => 'Couldn\'t send the request';

  @override
  String get contactRequestCooldown =>
      'You recently sent a request — try again later';

  @override
  String get requestsTitle => 'Message requests';

  @override
  String get requestsEmpty => 'No requests';

  @override
  String get requestsEmptyHint =>
      'When someone who isn\'t in your contacts wants to message you, their request shows up here.';

  @override
  String get requestsLoadFailed => 'Failed to load requests';

  @override
  String get requestWantsToConnect => 'wants to connect';

  @override
  String get requestAccept => 'Accept';

  @override
  String get requestDecline => 'Decline';

  @override
  String get requestDeclined => 'Request declined';

  @override
  String get requestActionFailed => 'Action failed';

  @override
  String get contactSaveToContacts => 'Save to contacts';

  @override
  String get contactShareMyCard => 'Share my card';

  @override
  String get contactShareCardFailed => 'Couldn\'t share the card';

  @override
  String get chatIntroConnected => 'You\'re now connected — say hello 👋';

  @override
  String get peopleTitle => 'People';

  @override
  String get peopleAll => 'All';

  @override
  String get peopleEmpty => 'No contacts yet';

  @override
  String get peopleEmptyLabel =>
      'No one with this label yet — assign labels from a contact\'s profile';

  @override
  String get peopleLoadFailed => 'Failed to load';

  @override
  String folderPickerTitle(Object name) {
    return 'Folders for “$name”';
  }

  @override
  String get folderPickerEmpty =>
      'No folders yet — create the first one and this chat will be added to it. One chat can be in several folders.';

  @override
  String get folderNewRow => 'New folder…';

  @override
  String get folderNewTitle => 'New folder';

  @override
  String get folderNameHint => 'Folder name';

  @override
  String get folderCreateFailed => 'Failed to create folder';

  @override
  String folderRenameMenu(Object name) {
    return 'Rename “$name”';
  }

  @override
  String get folderRenameTitle => 'Rename folder';

  @override
  String get folderDelete => 'Delete folder';

  @override
  String folderDeleteConfirm(Object name) {
    return 'Delete folder “$name”?';
  }

  @override
  String get folderDeleteBody =>
      'Chats will remain — only the folder is deleted.';

  @override
  String get folderChangeFailed => 'Failed to update folder';

  @override
  String get folderDeleteFailed => 'Failed to delete folder';

  @override
  String get peopleSearchHint => 'Search by name or @username';

  @override
  String peopleCount(Object count) {
    return 'Contacts · $count';
  }

  @override
  String get peopleNotFound => 'Nothing found';

  @override
  String get peopleWrite => 'Message';

  @override
  String get peopleProfile => 'Contact profile';

  @override
  String folderChatCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '$count chat',
      zero: 'empty',
    );
    return '$_temp0';
  }

  @override
  String get folderDone => 'Done';

  @override
  String folderDoneN(Object count) {
    return 'Done · $count';
  }

  @override
  String get folderOk => 'OK';

  @override
  String get folderPickerHeader => 'Add to folder';

  @override
  String get lastSeenJustNow => 'last seen just now';

  @override
  String lastSeenMinutes(Object count) {
    return 'last seen $count min ago';
  }

  @override
  String lastSeenToday(Object time) {
    return 'last seen today at $time';
  }

  @override
  String lastSeenYesterday(Object time) {
    return 'last seen yesterday at $time';
  }

  @override
  String lastSeenDate(Object date) {
    return 'last seen $date';
  }

  @override
  String get lastSeenOnline => 'online';

  @override
  String get cardEditorTitle => 'My card';

  @override
  String get cardSectionStyle => 'Style';

  @override
  String get cardSectionFields => 'About you';

  @override
  String get cardTemplatePhoto => 'Photo';

  @override
  String get cardTemplateGradient => 'Gradient';

  @override
  String get cardTemplateMonogram => 'Monogram';

  @override
  String get cardFontClassic => 'Classic';

  @override
  String get cardFontBold => 'Bold';

  @override
  String get cardFontAiry => 'Airy';

  @override
  String get cardFontMono => 'Mono';

  @override
  String get cardColorAuto => 'Auto';

  @override
  String get cardPickPhoto => 'Choose photo';

  @override
  String get cardPhotoUploadFailed => 'Failed to upload photo';

  @override
  String get cardAboutLabel => 'About';

  @override
  String get cardJobTitleLabel => 'Job title';

  @override
  String get cardCompanyLabel => 'Company';

  @override
  String get cardPhoneLabel => 'Phone';

  @override
  String get cardEmailLabel => 'Email';

  @override
  String get cardWebsiteLabel => 'Website';

  @override
  String get cardVisibilityEveryone => 'Visible to everyone';

  @override
  String get cardVisibilityContacts => 'Contacts only';

  @override
  String get cardVisibilityHint =>
      'Fields with a lock are visible only to your contacts (people you share a chat with)';

  @override
  String get cardSaved => 'Card saved';

  @override
  String get cardSaveFailed => 'Failed to save card';

  @override
  String get cardDelete => 'Delete card';

  @override
  String get cardDeleteConfirmTitle => 'Delete card?';

  @override
  String get cardDeleteConfirmBody =>
      'The design and “about you” fields will be removed. This cannot be undone.';

  @override
  String get cardHiddenFieldsNote => 'The full card is visible to contacts';

  @override
  String get settingsWhoCanMessageTitle => 'Only contacts can message me';

  @override
  String get settingsWhoCanMessageSubtitle =>
      'Only people you already share a chat with can start a new chat with you';

  @override
  String get settingsShowCardsOnCallTitle => 'Cards on call screen';

  @override
  String get settingsShowCardsOnCallSubtitle =>
      'Show the caller\'s card full-screen on incoming calls';

  @override
  String get settingsPresenceVisibleTitle => 'Show when I\'m online';

  @override
  String get settingsPresenceVisibleSubtitle =>
      'Peers can see “online” and “last seen…”. If you turn this off, you won\'t see others\' status either';

  @override
  String peopleSelectedCount(int count) {
    return 'Selected: $count';
  }

  @override
  String get peopleAssignLabelAction => 'Label';

  @override
  String peopleBatchLabelTitle(int count) {
    return 'Assign label · $count';
  }

  @override
  String get profileLangBase => 'Primary';

  @override
  String profileLangDefault(String locale) {
    return 'Default · $locale';
  }

  @override
  String get profileLangMakeDefault => 'Make the default profile';

  @override
  String get profileLangMakeDefaultHint =>
      'People whose language is not filled in will see this version';

  @override
  String profileLangDelete(String locale) {
    return 'Delete the $locale version';
  }

  @override
  String profileLangDeleted(String locale) {
    return '$locale version deleted';
  }

  @override
  String get profileLangDefaultUpdated => 'Default profile updated';

  @override
  String get profileLangActionFailed => 'Could not complete the action';

  @override
  String get profileLangAdd => '+ Language';

  @override
  String get profileLangAddTitle => 'Add profile language';

  @override
  String profileLangHelper(String locale) {
    return 'People using $locale will see these fields. Empty fields fall back to the English or primary version.';
  }

  @override
  String profileLangSaved(String locale) {
    return '$locale version saved';
  }

  @override
  String get roomCustomNameAction => 'Custom chat name';

  @override
  String get roomCustomNameHint =>
      'Visible only to you — others see the regular name';

  @override
  String get roomCustomNameReset => 'Reset';

  @override
  String get roomAdminWriteBanAction => 'Forbid writing';

  @override
  String get roomAdminWriteUnbanAction => 'Allow writing';

  @override
  String get roomAdminWriteBanDurationTitle => 'Forbid writing for…';

  @override
  String get roomAdminWriteBanHour => '1 hour';

  @override
  String get roomAdminWriteBanDay => '1 day';

  @override
  String get roomAdminWriteBanWeek => '7 days';

  @override
  String get roomAdminWriteBanForever => 'Forever';

  @override
  String roomAdminWriteBannedUntil(String until) {
    return 'Forbidden until $until';
  }

  @override
  String get writeBannedForeverSnack =>
      'An admin has forbidden you from writing in this chat';

  @override
  String writeBannedUntilSnack(String until) {
    return 'You cannot write in this chat until $until';
  }

  @override
  String threadOpenDiscussion(int count) {
    return 'Discussion ($count)';
  }

  @override
  String get threadScreenTitle => 'Task discussion';

  @override
  String get threadScreenEmpty =>
      'No replies yet. Ask a question about the task here.';

  @override
  String taskBadgeTooltip(String status) {
    return 'Task: $status';
  }

  @override
  String get taskStageCreated => 'Filed';

  @override
  String get taskStageNew => 'New';

  @override
  String get taskStageInProgress => 'In progress';

  @override
  String get taskStageAccepted => 'Accepted';

  @override
  String get taskStageRejected => 'Rejected';

  @override
  String get taskStageAwaitingUser => 'Awaiting your reply';

  @override
  String get taskStageOnHold => 'On hold';

  @override
  String get tasksScreenTitle => 'Tasks';

  @override
  String get tasksTabAll => 'All';

  @override
  String get tasksTabInitiator => 'Initiated by me';

  @override
  String get tasksEmptyAll => 'No tasks in your rooms yet.';

  @override
  String get tasksEmptyInitiator => 'You haven\'t filed any tasks yet.';

  @override
  String get tasksLoadError => 'Failed to load tasks';

  @override
  String get taskLabel => 'Task';

  @override
  String tasksScreenTitleForRoom(String room) {
    return 'Tasks: $room';
  }

  @override
  String get announcementDismiss => 'Got it';

  @override
  String get announcementOpen => 'Open';

  @override
  String get announcementFollowLink => 'Go';

  @override
  String get attachmentDropHint => 'Drop files to attach';

  @override
  String get participantsHiddenToggle => 'Hide member list';

  @override
  String get participantsHiddenHint =>
      'Only admins will see who is in the group';

  @override
  String get participantsHiddenNotice => 'The admin has hidden the member list';

  @override
  String get supportInboxEmpty => 'No requests';

  @override
  String get inAppBannerNewMessage => 'New message';

  @override
  String get inAppBannerAttachment => 'Attachment';

  @override
  String get messageActionDirectMessage => 'Direct message';

  @override
  String get messageActionDirectMessageFailed =>
      'Couldn\'t open the chat — try again';

  @override
  String get platformAdminTeams => 'Tenant teams';

  @override
  String get platformAdminTeamsHint =>
      'Company directory. People in one team can see each other, so a newcomer needs nobody\'s address. A team does not open private card fields and does not override «who can message me».';

  @override
  String get platformAdminTeamsEmpty =>
      'No teams yet — a newcomer will see an empty people list';

  @override
  String get platformAdminTeamCreate => 'New team';

  @override
  String get platformAdminTeamName => 'Name';

  @override
  String get platformAdminTeamDescription => 'Description (optional)';

  @override
  String get platformAdminTeamNameTaken =>
      'A team with this name already exists';

  @override
  String get platformAdminTeamDelete => 'Disband team';

  @override
  String platformAdminTeamDeleteConfirm(String name) {
    return 'Disband «$name»? Members will stop seeing each other through this team. Chats and history remain.';
  }

  @override
  String platformAdminTeamMembers(int count) {
    return 'Members: $count';
  }

  @override
  String get platformAdminTeamMemberAdd => 'Add to team';

  @override
  String get platformAdminTeamMemberRemove => 'Remove from team';

  @override
  String platformAdminTeamMemberRemoveConfirm(String name) {
    return 'Remove $name from the team? They will disappear from other people\'s lists — unless they are known for another reason (a shared chat, another shared team).';
  }

  @override
  String get platformAdminTeamMemberAddWarning =>
      'They will see the whole team, and the whole team will see them.';

  @override
  String get platformAdminTeamFull => 'The team is already at its member limit';

  @override
  String get platformAdminTeamMembersEmpty =>
      'Empty — this team introduces nobody';

  @override
  String get myTeamsTitle => 'Teams';

  @override
  String get myTeamsHint =>
      'A team is a list of people without a chat: members see each other. You can only add people you already know. A team does not open private contact card fields and does not override the «who can message me» setting.';

  @override
  String get myTeamsEmpty =>
      'No teams yet. Gather people you already know — they will see each other without starting a group chat.';

  @override
  String get myTeamsOrgBadge => 'Company team';

  @override
  String get myTeamsCreate => 'New team';

  @override
  String get myTeamsName => 'Name';

  @override
  String get myTeamsDescription => 'Description (optional)';

  @override
  String myTeamsMembers(int count) {
    return 'Members: $count';
  }

  @override
  String get myTeamsMembersEmpty => 'Empty — this team introduces nobody';

  @override
  String get myTeamsMemberAdd => 'Add to team';

  @override
  String get myTeamsMemberAddWarning =>
      'They will see everyone in the team, and everyone will see them.';

  @override
  String get myTeamsMemberRemove => 'Remove from team';

  @override
  String myTeamsMemberRemoveConfirm(String name) {
    return 'Remove $name from the team? They will disappear from other members\' people list — unless something else connects them (a shared chat, another shared team).';
  }

  @override
  String get myTeamsDelete => 'Disband team';

  @override
  String myTeamsDeleteConfirm(String name) {
    return 'Disband «$name»? Members will stop seeing each other through this team. Chats and history stay.';
  }

  @override
  String get myTeamsLeave => 'Leave team';

  @override
  String myTeamsLeaveConfirm(String name) {
    return 'Leave «$name»? Other members will disappear from your people list — those you are not connected to otherwise.';
  }

  @override
  String get myTeamsPeerUnknown =>
      'You do not know this person yet. Get acquainted first: a shared chat, a shared company team, or «Add to contacts».';

  @override
  String get myTeamsFull =>
      'This team already has the maximum number of members';

  @override
  String get myTeamsAccessDenied => 'Only the team owner manages its members';

  @override
  String get myTeamsActionFailed => 'Could not complete the action';

  @override
  String get peopleTeamFromLabel => 'Create a team from this label';

  @override
  String peopleTeamFromLabelDone(String name, int count) {
    return 'Team «$name»: $count added';
  }

  @override
  String get contactKnownVia => 'Known via';

  @override
  String contactKnownViaTeam(String name) {
    return 'from team «$name»';
  }

  @override
  String get contactKnownViaSharedRoom => 'a shared chat';

  @override
  String get contactKnownViaManual => 'added by you';

  @override
  String get pushStatusNotConnectedTitle => 'Notifications are not connected';

  @override
  String get pushStatusPermissionDenied =>
      'This app is not allowed to show notifications. Until you allow it, new messages are only visible while the app is open.';

  @override
  String get pushStatusTokenUnavailable =>
      'Permission is granted, but the device did not register with the delivery service. Usually the network is at fault: Wi-Fi blocks port 5223 to push.apple.com — try mobile data and restart the app.';

  @override
  String get pushStatusOpenSystemSettings => 'Open settings';

  @override
  String get pushStatusBannerText =>
      'Notifications are not connected — nothing will arrive in the background';

  @override
  String get pushStatusBannerDismiss => 'Hide';

  @override
  String get avatarCropTitle => 'Avatar';

  @override
  String get avatarCropDone => 'Done';

  @override
  String get avatarCropRotate => 'Rotate';

  @override
  String get avatarCropFailed => 'Could not crop the image';

  @override
  String get commonBack => 'Back';

  @override
  String get photoEditTitle => 'Edit';

  @override
  String get photoEditDone => 'Done';

  @override
  String get photoEditCrop => 'Crop';

  @override
  String get photoEditDraw => 'Draw';

  @override
  String get photoEditUndo => 'Undo';

  @override
  String get photoEditToolBrush => 'Brush';

  @override
  String get photoEditToolArrow => 'Arrow';

  @override
  String get photoEditToolRect => 'Frame';

  @override
  String get photoEditToolText => 'Text';

  @override
  String get photoEditTextTitle => 'Caption';

  @override
  String get photoEditTextOk => 'Add';

  @override
  String get photoEditFailed => 'Could not crop the image';

  @override
  String get pulseKindLabel => 'Monitor type';

  @override
  String get pulseKindHeartbeat => 'Heartbeat — the service signals us';

  @override
  String get pulseKindTlsProbe => 'TLS probe — we check the certificate';

  @override
  String get pulseProbeHostLabel => 'Host or IP';

  @override
  String get pulseProbePortLabel => 'Port';

  @override
  String get pulseProbeSniLabel => 'Server name (SNI)';

  @override
  String get pulseProbeSniHelp =>
      'Separate from the address: DNS may point to another server';

  @override
  String get pulseProbeTimeoutLabel => 'Timeout, s';

  @override
  String get pulseProbeValidationLabel => 'Validation';

  @override
  String get pulseProbeValidationPublic => 'Public CA';

  @override
  String get pulseProbeValidationPinned => 'Pinned thumbprint';

  @override
  String get pulseProbeThumbprintLabel => 'Expected thumbprint (SHA-256)';

  @override
  String get pulseProbeWarnDaysLabel => 'Warn before, days';

  @override
  String get pulseProbeErrorDaysLabel => 'Error before, days';

  @override
  String get pulseCertificateTitle => 'Certificate';

  @override
  String get pulseCertNoData => 'No checks yet';

  @override
  String get pulseCertSubject => 'Subject';

  @override
  String get pulseCertIssuer => 'Issuer';

  @override
  String get pulseCertSans => 'Names (SAN)';

  @override
  String get pulseCertValidUntil => 'Valid until';

  @override
  String get pulseCertDaysLeftLabel => 'Days left';

  @override
  String get pulseCertThumbprint => 'Thumbprint';

  @override
  String get pulseCertLatency => 'Handshake';

  @override
  String get pulseCertAddress => 'Connected to';

  @override
  String get pulseCertLastCheck => 'Last attempt';

  @override
  String get pulseCertLastSuccess => 'Last success';

  @override
  String get pulseCertProblem => 'Problem';

  @override
  String get pulseProbeRunNow => 'Check now';

  @override
  String get pulseProbeTargetLabel => 'Target';

  @override
  String get pulseReminderThresholdsLabel => 'Reminder thresholds, days';

  @override
  String get pulseReminderThresholdsHelp =>
      'One card at each first crossing. Empty — no reminders';

  @override
  String get pulseReminderLastLabel => 'Last reminder';

  @override
  String get pulseReminderNone => 'none yet';

  @override
  String get pulseProbeSetKeyLabel => 'Certificate set (optional)';

  @override
  String get pulseProbeSetKeyHelp =>
      'Same key on endpoints that must serve the same certificate';

  @override
  String pulseProbeCheckedAgo(String when) {
    return 'checked $when';
  }

  @override
  String get pulseProbeNoChecks => 'no checks yet';

  @override
  String pulseCertLeftUntil(int days, String date) {
    return '$days d until $date';
  }

  @override
  String get pulseCertExpiredShort => 'certificate expired';

  @override
  String get pulseMoveMonitor => 'Move to folder';

  @override
  String get pulseMoveMonitorTitle => 'Move monitor';

  @override
  String get pulseAllowlistTitle => 'Allowed probe targets';

  @override
  String get pulseAllowlistEmpty => 'No allowed targets yet';

  @override
  String get pulseAllowlistAdd => 'Allow target';

  @override
  String get pulseAllowlistAddress => 'Address or network';

  @override
  String get pulseAllowlistPrefix => 'Mask, bits';

  @override
  String get pulseAllowlistNote => 'Why (visible in a year)';

  @override
  String get pulseAllowlistRemove => 'Remove from list';

  @override
  String get pulseAllowlistRemoveBody =>
      'Probes to this target will start failing with «target not allowed». Monitors are not paused.';

  @override
  String get pulseValues => 'Values';

  @override
  String get pulseValuesEmpty => 'No numbers sent yet';

  @override
  String get pulseValueThresholds => 'Value thresholds';

  @override
  String get pulseValueThresholdAdd => 'Add threshold';

  @override
  String get pulseValueName => 'Value name';

  @override
  String get pulseValueWarnBelow => 'Warn below';

  @override
  String get pulseValueErrorBelow => 'Error below';

  @override
  String get pulseValueWarnAbove => 'Warn above';

  @override
  String get pulseValueErrorAbove => 'Error above';

  @override
  String get pulseValueThresholdHint =>
      'At least one bound. Free disk space alarms from below, backup age from above, temperature from both.';

  @override
  String get pulseValueNoThreshold => 'no threshold';

  @override
  String get pulseValueRemoveThreshold => 'Remove threshold';

  @override
  String get deliveryHealthTitle => 'Notification delivery';

  @override
  String get deliveryHealthEmpty => 'No delivery data';

  @override
  String deliveryHealthDevices(int fcm, int rustore, int voip) {
    return 'devices: $fcm FCM · $rustore RuStore · $voip VoIP';
  }

  @override
  String deliveryHealthStale(int count) {
    return 'not refreshed: $count';
  }

  @override
  String get deliveryHealthNever => 'no registrations yet';

  @override
  String get deliveryHealthOk => 'delivery works';

  @override
  String get deliveryHealthNoDevices =>
      'no devices — the app does not register tokens';

  @override
  String get deliveryHealthNoCredentials =>
      'no sending keys — nothing to deliver with';

  @override
  String get deliveryHealthStaleAll => 'all registrations are stale';

  @override
  String deliveryHealthKeys(String list) {
    return 'keys: $list';
  }

  @override
  String get deliveryHealthNoKeys => 'no keys';

  @override
  String get pulseProbeEditTarget => 'Change target';

  @override
  String get pulseProbeEditTargetBody =>
      'Observations of the previous target are cleared: certificate, thumbprint and dates belonged to it. Incident history and members stay.';

  @override
  String get pulseEditMonitor => 'Edit';

  @override
  String get pulseEditMonitorTitle => 'Monitor settings';

  @override
  String get pulseEditMonitorBody =>
      'New values apply from the next check — nothing needs restarting.';

  @override
  String get pulseEditMonitorHeartbeatHint =>
      'The period must match how often the service sends a signal: set it shorter and the monitor turns red over a healthy service.';

  @override
  String get pulseEditMonitorSave => 'Save';

  @override
  String get pulseProbeHost => 'Address';

  @override
  String get pulseProbeSni => 'SNI name';

  @override
  String get pulseAllowlistPaste => 'Paste a list';

  @override
  String get pulseAllowlistPasteHint =>
      'One target per line: 78.37.191.63:8896. IPv6 in brackets: [2001:db8::1]:443';

  @override
  String pulseAllowlistPasteCount(int count) {
    return 'Targets parsed: $count';
  }

  @override
  String pulseAllowlistPasteBad(int count) {
    return 'Lines not parsed: $count';
  }

  @override
  String pulseAllowlistPasteResult(int added, int existing, int failed) {
    return 'Added $added, already there $existing, rejected $failed';
  }

  @override
  String pulseAllowlistRejected(String reason) {
    return 'Address not allowed: $reason';
  }

  @override
  String get pulsePeriod7d => 'every 7 days';

  @override
  String get messageActionReport => 'Report';

  @override
  String get crmTitle => 'CRM';

  @override
  String get crmSteps => 'My steps';

  @override
  String get crmPipeline => 'Pipeline';

  @override
  String get crmCompanies => 'Companies';

  @override
  String get crmToday => 'Today';

  @override
  String get crmOverdue => 'Overdue';

  @override
  String get crmWeek => 'Week';

  @override
  String get crmPending => 'Clarify';

  @override
  String get crmDone => 'Done → next';

  @override
  String get crmReschedule => 'Reschedule';

  @override
  String get crmAgent => 'Talk to agent';

  @override
  String get crmUnavailable => 'Could not load. Try again.';

  @override
  String get crmDenied => 'No access';

  @override
  String get crmEmpty => 'Nothing here yet';

  @override
  String get crmConflict => 'Data changed. Refresh the card.';

  @override
  String get crmMine => 'Mine';

  @override
  String get crmAll => 'All';

  @override
  String get crmClosed => 'Closed';

  @override
  String get crmList => 'List';

  @override
  String get crmKanban => 'Kanban';

  @override
  String get crmNewDeal => 'New deal';

  @override
  String get crmAmount => 'Amount';

  @override
  String get crmCurrency => 'Currency';

  @override
  String get crmOwner => 'Owner';

  @override
  String get crmStage => 'Stage';

  @override
  String get crmNextStep => 'Next step';

  @override
  String get crmDue => 'Due';

  @override
  String get crmContacts => 'Contacts';

  @override
  String get crmActivities => 'Activities';

  @override
  String get crmDocuments => 'Documents';

  @override
  String get crmDealChat => 'Deal chat';

  @override
  String get crmFutbolistaStub => 'Futbolista · not linked';

  @override
  String get crmLinkOrganizer => 'Link organizer';

  @override
  String get crmNotes => 'Notes';

  @override
  String get crmActivity => 'Activity';

  @override
  String get crmMeeting => 'Meeting';

  @override
  String get crmCall => 'Call';

  @override
  String get crmMessage => 'Conversation';

  @override
  String get crmNote => 'Note';

  @override
  String get crmWhen => 'When';

  @override
  String get crmOutcome => 'Outcome';

  @override
  String get crmSave => 'Save';

  @override
  String get crmCancel => 'Cancel';

  @override
  String get crmYes => 'Yes';

  @override
  String get crmNo => 'No';

  @override
  String get crmCloseReason => 'Closing reason';

  @override
  String get crmSaved => 'Saved';

  @override
  String get crmQueued => 'Activity queued. Will send when connection returns.';

  @override
  String get crmOffline => 'Offline · cached copy';

  @override
  String get crmNewContact => 'New contact';

  @override
  String get crmCompany => 'Company';

  @override
  String get crmSegment => 'Segment';

  @override
  String get crmTitleField => 'Title';

  @override
  String get crmThroughAgent => 'via agent';

  @override
  String get crmPersonalAgent => 'CRM agent · just you and agent';

  @override
  String get crmMore => 'Load more';

  @override
  String get crmSearch => 'Search';

  @override
  String get crmPdHidden => 'Personal data hidden';

  @override
  String crmProposalStatus(String status) {
    return 'Status: $status';
  }

  @override
  String get crmProposed => 'Awaiting confirmation';

  @override
  String get crmApplied => 'Applied';

  @override
  String get crmRejected => 'Rejected';

  @override
  String get crmStale => 'Data changed';

  @override
  String get crmSuperseded => 'Replaced by a new proposal';

  @override
  String get crmExpired => 'Expired';

  @override
  String get crmAgentRoom => 'CRM agent';

  @override
  String get crmActive => 'Active';

  @override
  String get crmPaused => 'Paused';

  @override
  String get crmClosedCompany => 'Closed';

  @override
  String get crmOrganizer => 'Organizer';

  @override
  String get crmArena => 'Arena';

  @override
  String get crmClub => 'Club';

  @override
  String get crmFederation => 'Federation';

  @override
  String get crmContest => 'Contest';

  @override
  String get crmSponsor => 'Sponsor';

  @override
  String get crmMedia => 'Media';

  @override
  String get crmForeignPartner => 'External partner';

  @override
  String get crmOther => 'Other';

  @override
  String get crmOpenDocument => 'Open';

  @override
  String get crmOpenDeal => 'Open deal';

  @override
  String crmProposalTitle(int id) {
    return 'Proposal #$id';
  }

  @override
  String crmExpiresAt(String date) {
    return 'Expires $date';
  }

  @override
  String get crmReplySent => 'Reply sent — waiting for the server';

  @override
  String get crmYesterday => 'yesterday';

  @override
  String crmOverdueDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days overdue',
      one: '$days day overdue',
    );
    return '$_temp0';
  }

  @override
  String get crmChangeStage => 'Change stage';

  @override
  String get crmNoCompanies => 'Create a company before adding a deal';

  @override
  String get crmNewCompany => 'New company';

  @override
  String get crmNoOpenStages =>
      'This pipeline has no open stage. Contact your CRM administrator.';

  @override
  String get crmChooseCompany => 'Choose company';

  @override
  String crmQueueExpired(int count) {
    return 'Expired queued activities removed: $count. Please recreate them.';
  }

  @override
  String get crmAgentPrivacy => 'only you and the agent · your permissions';

  @override
  String get crmHeaderSteps => 'steps';

  @override
  String get crmWhatHappened => 'What happened';

  @override
  String get crmDoneShort => 'Done';

  @override
  String get crmLead => 'Owner';

  @override
  String get crmAssignee => 'Assignee';

  @override
  String get crmDeals => 'Deals';

  @override
  String get crmLatestActivities => 'Latest activities';

  @override
  String get crmPhonePresent => 'phone available';

  @override
  String get crmEmailPresent => 'email available';

  @override
  String get crmPdNotice =>
      'Phone and email require personal data access; every disclosure is audited.';

  @override
  String crmStageAge(int days) {
    return '$days days in stage';
  }

  @override
  String get crmDragHint =>
      'Drag between stages to change stage. Won and lost require a reason. Paused and lost are in Closed.';

  @override
  String get crmOpenTotal => 'in open deals';

  @override
  String get crmFutbolistaNotice =>
      'This company is not linked to a Futbolista organizer. Once linked, only tournament, match and player aggregates will appear here.';

  @override
  String get crmAddDeal => '+ Deal';

  @override
  String get crmAddContact => '+ Contact';

  @override
  String get crmTournaments => 'tournaments';

  @override
  String get crmMatches => 'matches';

  @override
  String get crmPlayers => 'players';

  @override
  String get crmAggregatesOnly => 'Aggregates only, no personal data · TASK103';
}
