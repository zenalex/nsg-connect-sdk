/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i1;
import 'package:serverpod_client/serverpod_client.dart' as _i2;
import 'dart:async' as _i3;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i4;
import 'package:nsg_connect_client/src/protocol/webhook_subscription.dart'
    as _i5;
import 'package:nsg_connect_client/src/protocol/webhook_delivery.dart' as _i6;
import 'package:nsg_connect_client/src/protocol/announcement.dart' as _i7;
import 'package:nsg_connect_client/src/protocol/bot.dart' as _i8;
import 'package:nsg_connect_client/src/protocol/bot_read_mode_result.dart'
    as _i9;
import 'package:nsg_connect_client/src/protocol/bot_audit_event.dart' as _i10;
import 'package:nsg_connect_client/src/protocol/room_summary.dart' as _i11;
import 'package:nsg_connect_client/src/protocol/available_bot.dart' as _i12;
import 'package:nsg_connect_client/src/protocol/bot_integration_created.dart'
    as _i13;
import 'package:nsg_connect_client/src/protocol/bot_integration_view.dart'
    as _i14;
import 'package:nsg_connect_client/src/protocol/identity_link_code_issued.dart'
    as _i15;
import 'package:nsg_connect_client/src/protocol/identity_link_status.dart'
    as _i16;
import 'package:nsg_connect_client/src/protocol/identity_link_preview.dart'
    as _i17;
import 'package:nsg_connect_client/src/protocol/identity_link_result.dart'
    as _i18;
import 'package:nsg_connect_client/src/protocol/connect_tenant_status.dart'
    as _i19;
import 'package:nsg_connect_client/src/protocol/product_delivery_health.dart'
    as _i20;
import 'package:nsg_connect_client/src/protocol/tenant_support_member_view.dart'
    as _i21;
import 'package:nsg_connect_client/src/protocol/product_admin_view.dart'
    as _i22;
import 'package:nsg_connect_client/src/protocol/connect_key_audit_event.dart'
    as _i23;
import 'package:nsg_connect_client/src/protocol/team_view.dart' as _i24;
import 'package:nsg_connect_client/src/protocol/team_member_view.dart' as _i25;
import 'package:nsg_connect_client/src/protocol/connect_issued_token_result.dart'
    as _i26;
import 'package:nsg_connect_client/src/protocol/crm/crm_user_view.dart' as _i27;
import 'package:nsg_connect_client/src/protocol/crm/crm_changeset_view.dart'
    as _i28;
import 'package:nsg_connect_client/src/protocol/crm/crm_personal_grant_view.dart'
    as _i29;
import 'package:nsg_connect_client/src/protocol/messenger_message.dart' as _i30;
import 'package:nsg_connect_client/src/protocol/crm/crm_deal_page.dart' as _i31;
import 'package:nsg_connect_client/src/protocol/crm/crm_company_view.dart'
    as _i32;
import 'package:nsg_connect_client/src/protocol/crm/crm_contact_view.dart'
    as _i33;
import 'package:nsg_connect_client/src/protocol/crm/crm_entity_kind.dart'
    as _i34;
import 'package:nsg_connect_client/src/protocol/crm/crm_deal_view.dart' as _i35;
import 'package:nsg_connect_client/src/protocol/crm/crm_digest.dart' as _i36;
import 'package:nsg_connect_client/src/protocol/crm/crm_activity_view.dart'
    as _i37;
import 'package:nsg_connect_client/src/protocol/crm/crm_company_details.dart'
    as _i38;
import 'package:nsg_connect_client/src/protocol/crm/crm_document_view.dart'
    as _i39;
import 'package:nsg_connect_client/src/protocol/crm/crm_next_step_state.dart'
    as _i40;
import 'package:nsg_connect_client/src/protocol/crm/crm_proposal.dart' as _i41;
import 'package:nsg_connect_client/src/protocol/messenger_message_list_page.dart'
    as _i42;
import 'package:nsg_connect_client/src/protocol/crm/crm_stage_kind.dart'
    as _i43;
import 'package:nsg_connect_client/src/protocol/crm/crm_segment_role.dart'
    as _i44;
import 'package:nsg_connect_client/src/protocol/delivery_recipient_status.dart'
    as _i45;
import 'package:nsg_connect_client/src/protocol/delivery_journal_page.dart'
    as _i46;
import 'package:nsg_connect_client/src/protocol/delivery_silent_page.dart'
    as _i47;
import 'package:nsg_connect_client/src/protocol/messenger_auth_context.dart'
    as _i48;
import 'package:nsg_connect_client/src/protocol/enums/device_platform.dart'
    as _i49;
import 'package:nsg_connect_client/src/protocol/device_session_info.dart'
    as _i50;
import 'package:nsg_connect_client/src/protocol/incoming_webhook.dart' as _i51;
import 'package:nsg_connect_client/src/protocol/incoming_webhook_created.dart'
    as _i52;
import 'package:nsg_connect_client/src/protocol/support_event_attestation.dart'
    as _i53;
import 'package:nsg_connect_client/src/protocol/managed_room_result.dart'
    as _i54;
import 'package:nsg_connect_client/src/protocol/managed_room_member.dart'
    as _i55;
import 'package:nsg_connect_client/src/protocol/feedback_thread_result.dart'
    as _i56;
import 'package:nsg_connect_client/src/protocol/feedback_card_field.dart'
    as _i57;
import 'package:nsg_connect_client/src/protocol/feedback_status_event_result.dart'
    as _i58;
import 'package:nsg_connect_client/src/protocol/messenger_session.dart' as _i59;
import 'package:nsg_connect_client/src/protocol/attachment_ref.dart' as _i60;
import 'package:nsg_connect_client/src/protocol/task_link.dart' as _i61;
import 'package:nsg_connect_client/src/protocol/ticket.dart' as _i62;
import 'package:nsg_connect_client/src/protocol/bot_command.dart' as _i63;
import 'package:nsg_connect_client/src/protocol/bot_channel_health.dart'
    as _i64;
import 'package:nsg_connect_client/src/protocol/room_bot_commands.dart' as _i65;
import 'package:nsg_connect_client/src/protocol/enums/call_event_type.dart'
    as _i66;
import 'package:nsg_connect_client/src/protocol/call_ice_candidate.dart'
    as _i67;
import 'package:nsg_connect_client/src/protocol/turn_credentials.dart' as _i68;
import 'package:nsg_connect_client/src/protocol/messenger_event.dart' as _i69;
import 'package:nsg_connect_client/src/protocol/call_history_entry.dart'
    as _i70;
import 'package:nsg_connect_client/src/protocol/conference_state.dart' as _i71;
import 'package:nsg_connect_client/src/protocol/link_preview_view.dart' as _i72;
import 'package:nsg_connect_client/src/protocol/enums/room_member_role.dart'
    as _i73;
import 'package:nsg_connect_client/src/protocol/room_participant.dart' as _i74;
import 'dart:typed_data' as _i75;
import 'package:nsg_connect_client/src/protocol/support_sender_identity.dart'
    as _i76;
import 'package:nsg_connect_client/src/protocol/attachment_bytes.dart' as _i77;
import 'package:nsg_connect_client/src/protocol/attachment_url.dart' as _i78;
import 'package:nsg_connect_client/src/protocol/device_registration.dart'
    as _i79;
import 'package:nsg_connect_client/src/protocol/enums/push_service.dart'
    as _i80;
import 'package:nsg_connect_client/src/protocol/enums/room_state.dart' as _i81;
import 'package:nsg_connect_client/src/protocol/room_list_page.dart' as _i82;
import 'package:nsg_connect_client/src/protocol/room_details.dart' as _i83;
import 'package:nsg_connect_client/src/protocol/enums/room_type.dart' as _i84;
import 'package:nsg_connect_client/src/protocol/ticket_view.dart' as _i85;
import 'package:nsg_connect_client/src/protocol/announcement_view.dart' as _i86;
import 'package:nsg_connect_client/src/protocol/room_task_view.dart' as _i87;
import 'package:nsg_connect_client/src/protocol/room_task_stats.dart' as _i88;
import 'package:nsg_connect_client/src/protocol/presence_info.dart' as _i89;
import 'package:nsg_connect_client/src/protocol/chat_folder_view.dart' as _i90;
import 'package:nsg_connect_client/src/protocol/contact_relation.dart' as _i91;
import 'package:nsg_connect_client/src/protocol/contact_request_view.dart'
    as _i92;
import 'package:nsg_connect_client/src/protocol/trust_token_issued.dart'
    as _i93;
import 'package:nsg_connect_client/src/protocol/enums/trust_token_kind.dart'
    as _i94;
import 'package:nsg_connect_client/src/protocol/trust_redeem_result.dart'
    as _i95;
import 'package:nsg_connect_client/src/protocol/nearby_confirm_result.dart'
    as _i96;
import 'package:nsg_connect_client/src/protocol/contact_card_info.dart' as _i97;
import 'package:nsg_connect_client/src/protocol/contact_card.dart' as _i98;
import 'package:nsg_connect_client/src/protocol/contact_profile_view.dart'
    as _i99;
import 'package:nsg_connect_client/src/protocol/contact_label.dart' as _i100;
import 'package:nsg_connect_client/src/protocol/contact_label_assignment.dart'
    as _i101;
import 'package:nsg_connect_client/src/protocol/support_team_view.dart'
    as _i102;
import 'package:nsg_connect_client/src/protocol/enums/support_team_role.dart'
    as _i103;
import 'package:nsg_connect_client/src/protocol/product_object_room.dart'
    as _i104;
import 'package:nsg_connect_client/src/protocol/escalation_result.dart'
    as _i105;
import 'package:nsg_connect_client/src/protocol/product.dart' as _i106;
import 'package:nsg_connect_client/src/protocol/presence_state.dart' as _i107;
import 'package:nsg_connect_client/src/protocol/notification_settings.dart'
    as _i108;
import 'package:nsg_connect_client/src/protocol/push_test_result.dart' as _i109;
import 'package:nsg_connect_client/src/protocol/profile_translation.dart'
    as _i110;
import 'package:nsg_connect_client/src/protocol/product_announcement_view.dart'
    as _i111;
import 'package:nsg_connect_client/src/protocol/product_notification_send_result.dart'
    as _i112;
import 'package:nsg_connect_client/src/protocol/pulse_event.dart' as _i113;
import 'package:nsg_connect_client/src/protocol/pulse_folder.dart' as _i114;
import 'package:nsg_connect_client/src/protocol/pulse_monitor.dart' as _i115;
import 'package:nsg_connect_client/src/protocol/pulse_monitor_created.dart'
    as _i116;
import 'package:nsg_connect_client/src/protocol/pulse_alert_rule.dart' as _i117;
import 'package:nsg_connect_client/src/protocol/pulse_incident.dart' as _i118;
import 'package:nsg_connect_client/src/protocol/pulse_access_entry.dart'
    as _i119;
import 'package:nsg_connect_client/src/protocol/pulse_member_view.dart'
    as _i120;
import 'package:nsg_connect_client/src/protocol/pulse_access_audit_event.dart'
    as _i121;
import 'package:nsg_connect_client/src/protocol/pulse_tls_probe.dart' as _i122;
import 'package:nsg_connect_client/src/protocol/pulse_expiry_reminder.dart'
    as _i123;
import 'package:nsg_connect_client/src/protocol/pulse_value_threshold.dart'
    as _i124;
import 'package:nsg_connect_client/src/protocol/pulse_probe_allowlist_entry.dart'
    as _i125;
import 'package:nsg_connect_client/src/protocol/sticker_pack_view.dart'
    as _i126;
import 'package:nsg_connect_client/src/protocol/sticker_pack.dart' as _i127;
import 'package:nsg_connect_client/src/protocol/sticker.dart' as _i128;
import 'package:nsg_connect_client/src/protocol/task_manager_config.dart'
    as _i129;
import 'package:nsg_connect_client/src/protocol/greetings/greeting.dart'
    as _i130;
import 'protocol.dart' as _i131;
import 'package:nsg_connect_client/src/protocol/scoped_appeal_thread.dart' as _i132;
import 'package:nsg_connect_client/src/protocol/support_thread_grant_receipt.dart' as _i133;

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _i1.EndpointEmailIdpBase {
  EndpointEmailIdp(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<_i4.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _i3.Future<_i2.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _i3.Future<String> verifyRegistrationCode({
    required _i2.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _i3.Future<_i4.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _i3.Future<_i2.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_i2.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _i3.Future<String> verifyPasswordResetCode({
    required _i2.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _i3.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _i3.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _i4.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _i3.Future<_i4.AuthSuccess> refreshAccessToken({
    required String refreshToken,
  }) => caller.callServerEndpoint<_i4.AuthSuccess>(
    'jwtRefresh',
    'refreshAccessToken',
    {'refreshToken': refreshToken},
    authenticated: false,
  );
}

/// **TASK35**: admin-only управление outbound-webhook подписками.
/// КАЖДЫЙ метод gate-ится через [requireMessengerUserId] + email caller-а
/// в allowlist-е env `WEBHOOK_ADMIN_EMAILS` (CSV) либо платформенный админ.
/// Привязка к боту требует также `BOT_ADMIN_EMAILS` (либо platform admin).
/// Unauthorized →
/// [MessengerNotAuthenticatedException] (anti-enumeration: тот же
/// exception, что и для unauthenticated; не раскрываем существование
/// endpoint-а).
///
/// Резолв tenant/product — по externalKey (`nsg` / `chatista`), как в
/// клиентском MessengerAuthContext. URL-ы валидируются [WebhookUrlValidator]
/// на create/update (SSRF-гард).
/// {@category Endpoint}
class EndpointAdminWebhook extends _i2.EndpointRef {
  EndpointAdminWebhook(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminWebhook';

  /// Список подписок tenant-а (опц. фильтр по продукту).
  _i3.Future<List<_i5.WebhookSubscription>> listSubscriptions({
    required String tenantExternalKey,
    String? productExternalKey,
  }) => caller.callServerEndpoint<List<_i5.WebhookSubscription>>(
    'adminWebhook',
    'listSubscriptions',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
    },
  );

  /// Создать подписку. Валидирует url (SSRF), генерит секрет если не задан.
  _i3.Future<_i5.WebhookSubscription> createSubscription({
    required String tenantExternalKey,
    String? productExternalKey,
    required String url,
    required String eventTypes,
    String? secret,
    String? description,
    int? botId,
    String? deliveryMode,
  }) => caller.callServerEndpoint<_i5.WebhookSubscription>(
    'adminWebhook',
    'createSubscription',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'url': url,
      'eventTypes': eventTypes,
      'secret': secret,
      'description': description,
      'botId': botId,
      'deliveryMode': deliveryMode,
    },
  );

  /// Обновить подписку. Re-validate url если меняется. `enabled=true`
  /// сбрасывает circuit-breaker (failureCount=0, disabledAt=null).
  _i3.Future<_i5.WebhookSubscription> updateSubscription({
    required int id,
    String? url,
    String? eventTypes,
    bool? enabled,
    String? secret,
    String? description,
    String? deliveryMode,
    int? botId,
    bool? unbindBot,
  }) => caller.callServerEndpoint<_i5.WebhookSubscription>(
    'adminWebhook',
    'updateSubscription',
    {
      'id': id,
      'url': url,
      'eventTypes': eventTypes,
      'enabled': enabled,
      'secret': secret,
      'description': description,
      'deliveryMode': deliveryMode,
      'botId': botId,
      'unbindBot': unbindBot,
    },
  );

  /// Удалить подписку (cascade удаляет её deliveries).
  _i3.Future<void> deleteSubscription({required int id}) =>
      caller.callServerEndpoint<void>(
        'adminWebhook',
        'deleteSubscription',
        {'id': id},
      );

  /// Тестовая доставка: вставляет `webhook.test` delivery и выполняет
  /// ОДНУ попытку inline, возвращая итоговую [WebhookDelivery].
  _i3.Future<_i6.WebhookDelivery> testDelivery({required int id}) =>
      caller.callServerEndpoint<_i6.WebhookDelivery>(
        'adminWebhook',
        'testDelivery',
        {'id': id},
      );

  /// Журнал/DLQ доставок по подписке (новые сверху).
  _i3.Future<List<_i6.WebhookDelivery>> listDeliveries({
    required int subscriptionId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i6.WebhookDelivery>>(
    'adminWebhook',
    'listDeliveries',
    {
      'subscriptionId': subscriptionId,
      'limit': limit,
    },
  );
}

/// **TASK91 (issue #65)**: заведение объявлений оператором.
///
/// Отдельный админский вход, как у ботов и вебхуков: объявление видят ВСЕ
/// пользователи тенанта, и право его создать — не пользовательское.
///
/// Продукт и тенант задаются внешними ключами, а не id: оператор работает с
/// `chatista`/`titan112`, а не с числами, и числа в чужих руках — источник
/// ошибок, которые заметны только после показа объявления всем.
///
/// **Не единственный вход.** Свои объявления сервер продукта заводит сам —
/// `ProductAnnouncementEndpoint`, тот же секрет, что у рассылки уведомлений.
/// Здесь остаётся то, чего продукту нельзя: объявление ВСЕМУ ТЕНАНТУ
/// (`productExternalKey` не задан) и работа с чужими продуктами. Строку в
/// базу оба входа кладут одной функцией ([AnnouncementService.insert]) —
/// расходиться им нечем.
/// {@category Endpoint}
class EndpointAnnouncementAdmin extends _i2.EndpointRef {
  EndpointAnnouncementAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'announcementAdmin';

  /// Завести объявление.
  ///
  /// [kind] `text` — показать текст; `route` — предложить открыть экран
  /// приложения ([route] + [payloadJson]); `link` — предложить открыть внешнюю
  /// ссылку ([url]). Маршрут сервер не разбирает: он в терминах продукта, и
  /// знать чужие пути серверу не положено.
  ///
  /// [body] — markdown (тот же subset, что в пузырях чата).
  _i3.Future<_i7.Announcement> createAnnouncement({
    required String tenantExternalKey,
    String? productExternalKey,
    required String title,
    required String body,
    required String kind,
    String? route,
    String? payloadJson,
    String? url,
    required String severity,
    DateTime? startsAt,
    DateTime? expiresAt,
  }) => caller.callServerEndpoint<_i7.Announcement>(
    'announcementAdmin',
    'createAnnouncement',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'title': title,
      'body': body,
      'kind': kind,
      'route': route,
      'payloadJson': payloadJson,
      'url': url,
      'severity': severity,
      'startsAt': startsAt,
      'expiresAt': expiresAt,
    },
  );

  /// Список объявлений тенанта (включая выключенные и протухшие) — оператору
  /// нужно видеть всё, что он заводил, а не только живое.
  _i3.Future<List<_i7.Announcement>> listAnnouncements({
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<List<_i7.Announcement>>(
    'announcementAdmin',
    'listAnnouncements',
    {'tenantExternalKey': tenantExternalKey},
  );

  /// Снять объявление с показа, не удаляя: отметки о просмотре переживут
  /// выключение, и при повторном включении никто не увидит его дважды.
  _i3.Future<_i7.Announcement> setAnnouncementEnabled({
    required int id,
    required bool enabled,
  }) => caller.callServerEndpoint<_i7.Announcement>(
    'announcementAdmin',
    'setAnnouncementEnabled',
    {
      'id': id,
      'enabled': enabled,
    },
  );
}

/// **TASK36**: admin-only управление ботами (программными клиентами
/// мессенджера). КАЖДЫЙ метод gate-ится через [requireMessengerUserId] +
/// email caller-а в allowlist-е env `BOT_ADMIN_EMAILS` (CSV). Unauthorized
/// → [MessengerNotAuthenticatedException] (anti-enumeration: тот же
/// exception, что и для unauthenticated; не раскрываем существование
/// endpoint-а). Зеркалит `AdminWebhookEndpoint._gate`.
///
/// Резолв tenant/product — по externalKey (`nsg` / `chatista`).
///
/// `createBot` возвращает [Bot] с `accessToken` — он показывается админу
/// ОДИН раз (далее токен в БД, но это long-lived bot-credential).
/// {@category Endpoint}
class EndpointBotAdmin extends _i2.EndpointRef {
  EndpointBotAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'botAdmin';

  /// **TASK36 (admin UI)**: доступна ли caller-у админка ботов. Нужен
  /// клиенту, чтобы не показывать пункт меню тому, кому все методы всё
  /// равно ответят отказом. Не гейтится: авторизацию по-прежнему решает
  /// сервер на каждом методе, а сам факт «я не админ» ничего не раскрывает.
  _i3.Future<bool> isBotAdmin() => caller.callServerEndpoint<bool>(
    'botAdmin',
    'isBotAdmin',
    {},
  );

  /// Создать бота. `capabilities` — CSV (`send_messages,manage_room`).
  /// Возвращаемый [Bot] содержит `accessToken` — показать админу ОДИН раз.
  ///
  /// **Issue #49**: [discoverable] — виден ли бот в поиске. Дефолт false:
  /// публичность бота — осознанный выбор владельца, а не побочный эффект
  /// админского заведения. Проброс до общего [BotService.createBot] (тот же
  /// путь, что и у self-service `myBots.create`) — второго механизма не
  /// заводим.
  ///
  /// **TASK77 итер.2**: [readMode] — `read_addressed` (дефолт, privacy by
  /// default) либо `read_all` («бот читает все сообщения» — осознанный
  /// выбор, видимый в админ-экране). Старый клиент параметр не шлёт и
  /// получает приватный дефолт.
  _i3.Future<_i8.Bot> createBot({
    required String tenantExternalKey,
    String? productExternalKey,
    required String name,
    required String ownerEmail,
    required String capabilities,
    required bool discoverable,
    required String readMode,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'botAdmin',
    'createBot',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'name': name,
      'ownerEmail': ownerEmail,
      'capabilities': capabilities,
      'discoverable': discoverable,
      'readMode': readMode,
    },
  );

  /// **TASK77 итер.2**: сменить режим чтения бота (`read_addressed` /
  /// `read_all`). Смена пишется в аудит — она меняет, сколько чужой
  /// переписки видит программа.
  ///
  /// **TASK77 итер.3**: ответ несёт [BotReadModeResult.unboundSubscriptionCount]
  /// — сколько webhook-подписок БЕЗ `botId` покрывают комнаты бота. При
  /// `read_addressed` это ровно те каналы, где privacy mode не сработает
  /// (фильтровать нечем — у подписки нет владельца-бота). Не блокируем,
  /// но говорим вслух.
  _i3.Future<_i9.BotReadModeResult> setBotReadMode({
    required int botId,
    required String readMode,
  }) => caller.callServerEndpoint<_i9.BotReadModeResult>(
    'botAdmin',
    'setBotReadMode',
    {
      'botId': botId,
      'readMode': readMode,
    },
  );

  /// **TASK36 (риск «Token leak»)**: выдать боту новый `accessToken`,
  /// отозвав все прежние. Личность бота, его членство в комнатах и история
  /// постов сохраняются — в отличие от прежнего совета «пересоздать бота».
  ///
  /// Возвращаемый [Bot] содержит новый `accessToken` — показать админу ОДИН
  /// раз. Программе бота нужно подставить новый токен: до этого момента её
  /// вызовы будут отвергнуты (старый токен отозван немедленно).
  _i3.Future<_i8.Bot> rotateBotToken({required int botId}) =>
      caller.callServerEndpoint<_i8.Bot>(
        'botAdmin',
        'rotateBotToken',
        {'botId': botId},
      );

  /// **TASK36 (аудит)**: журнал событий бота, свежие сверху. Кто завёл,
  /// кто ротировал credential, кто выключал, куда добавляли, во что бот
  /// ломился без grant-а (`capability_denied`).
  _i3.Future<List<_i10.BotAuditEvent>> listAuditEvents({
    required int botId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i10.BotAuditEvent>>(
    'botAdmin',
    'listAuditEvents',
    {
      'botId': botId,
      'limit': limit,
    },
  );

  /// Список ботов tenant-а. `accessToken` наружу НЕ отдаётся (зануляется):
  /// credential виден один раз — в ответе [createBot] / [rotateBotToken].
  /// Скрытия в UI недостаточно — иначе токены всех ботов уезжали бы на
  /// клиента (wire/логи/память) при каждом открытии списка.
  _i3.Future<List<_i8.Bot>> listBots({required String tenantExternalKey}) =>
      caller.callServerEndpoint<List<_i8.Bot>>(
        'botAdmin',
        'listBots',
        {'tenantExternalKey': tenantExternalKey},
      );

  /// Включить / выключить бота (kill-switch). `enabled=false` →
  /// requireCapability бросает на любой gated-action.
  _i3.Future<_i8.Bot> setBotEnabled({
    required int botId,
    required bool enabled,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'botAdmin',
    'setBotEnabled',
    {
      'botId': botId,
      'enabled': enabled,
    },
  );

  /// Видимость бота в поиске и каталоге — админский путь к тому же флагу,
  /// что `myBots.setDiscoverable`.
  ///
  /// Раньше его тут не было, и это оставляло тупик: бот, заведённый админом
  /// на ЧУЖОЙ `ownerEmail`, невидим по умолчанию (`discoverable` = false,
  /// issue #49), а включить видимость мог только владелец — гейт `_ownedBot`
  /// сверяет `ownerEmail` с вызывающим. Владелец при этом мог и не знать,
  /// что на него записан бот. Единственным выходом оставался SQL по живой
  /// базе — то есть ровно то, ради чего админку и делали.
  _i3.Future<_i8.Bot> setBotDiscoverable({
    required int botId,
    required bool discoverable,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'botAdmin',
    'setBotDiscoverable',
    {
      'botId': botId,
      'discoverable': discoverable,
    },
  );

  /// **issue #50**: все активные комнаты tenant-а для пикера «добавить
  /// бота в комнату». Обычный `rooms.list()` показывает комнаты самого
  /// админа — и целевой комнаты в пикере могло не быть, хотя
  /// [addBotToRoom] членства caller-а не требует. Anti-enumeration не
  /// аргумент: caller уже прошёл BOT_ADMIN_EMAILS-гейт и видит все боты
  /// tenant-а.
  _i3.Future<List<_i11.RoomSummary>> listAllRooms({required int limit}) =>
      caller.callServerEndpoint<List<_i11.RoomSummary>>(
        'botAdmin',
        'listAllRooms',
        {'limit': limit},
      );

  /// **issue #50, follow-up**: комнаты, где бот уже состоит, — пикер
  /// помечает их «уже добавлен» вместо молчаливого no-op при повторе.
  _i3.Future<List<int>> listBotRoomIds({required int botId}) =>
      caller.callServerEndpoint<List<int>>(
        'botAdmin',
        'listBotRoomIds',
        {'botId': botId},
      );

  /// Добавить бота в комнату: RoomMembership(participantKind=bot) +
  /// Matrix-join через bridge (reuse invite/add path). Идемпотентно —
  /// если бот уже member, no-op.
  _i3.Future<void> addBotToRoom({
    required int botId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'botAdmin',
    'addBotToRoom',
    {
      'botId': botId,
      'roomId': roomId,
    },
  );
}

/// **TASK77 итер.3**: каталог ботов и self-service-подключение бота в свою
/// комнату.
///
/// До этого `botAdmin.addBotToRoom` был доступен только платформенному
/// allowlist-у `BOT_ADMIN_EMAILS` — владелец группы не мог сам подключить
/// уже существующего бота, и каждое подключение проходило через человека.
/// Здесь право отдано владельцу/админу КОНКРЕТНОЙ комнаты (прецедент —
/// self-service бот-интеграции TASK59, `BotIntegrationEndpoint`), а
/// видимость бота в каталоге остаётся за его владельцем
/// (`Bot.discoverable`, `myBots.setDiscoverable`).
///
/// Границы, которые здесь НЕ ослабляются:
///   * чужой тенант не виден и не подключается никогда;
///   * непубличный бот из каталога не подключается — только прежним
///     админским путём;
///   * режим чтения (privacy mode, итер.2) отдаётся клиенту в каждой
///     записи каталога — «читает ВСЕ сообщения» пользователь обязан
///     увидеть ДО того, как пустит программу в свою группу.
/// {@category Endpoint}
class EndpointBotCatalog extends _i2.EndpointRef {
  EndpointBotCatalog(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'botCatalog';

  /// Каталог: публичные включённые боты тенанта caller-а.
  ///
  /// [roomId] — необязательный контекст «куда собираемся подключать»: он
  /// помечает уже подключённых ботов (`inRoom`). Контекст учитывается,
  /// ТОЛЬКО если caller состоит в этой комнате: иначе перебором roomId
  /// можно было бы выяснять состав ботов чужих комнат — сам список ботов
  /// тенанта не секрет, а «кто где сидит» уже да. Не участник → каталог без
  /// пометок, без ошибки (это hot-path UI, а не защита: реальные права
  /// проверит [addBotToMyRoom]).
  _i3.Future<List<_i12.AvailableBot>> listAvailableBots({int? roomId}) =>
      caller.callServerEndpoint<List<_i12.AvailableBot>>(
        'botCatalog',
        'listAvailableBots',
        {'roomId': roomId},
      );

  /// Карточка бота по его `messengerUserId` — точка входа «тапнул по боту».
  ///
  /// Показывается и для НЕпубличного бота, если он уже сидит в общей с
  /// caller-ом комнате: именно про такого бота важнее всего знать, что он
  /// читает. `null` — бота нет, он из чужого тенанта или caller не имеет к
  /// нему отношения (одинаковый ответ на все три случая).
  _i3.Future<_i12.AvailableBot?> getBotCard({
    required int botMessengerUserId,
    int? roomId,
  }) => caller.callServerEndpoint<_i12.AvailableBot?>(
    'botCatalog',
    'getBotCard',
    {
      'botMessengerUserId': botMessengerUserId,
      'roomId': roomId,
    },
  );

  /// Комнаты, куда caller ВПРАВЕ подключить бота (он там владелец/админ).
  /// Источник данных для кнопки «добавить в комнату…» в карточке: показывать
  /// пикер со всеми комнатами, половина которых ответит отказом, — значит
  /// врать пользователю про его права.
  _i3.Future<List<_i11.RoomSummary>> listMyAdminRooms({required int limit}) =>
      caller.callServerEndpoint<List<_i11.RoomSummary>>(
        'botCatalog',
        'listMyAdminRooms',
        {'limit': limit},
      );

  /// Подключить публичного бота в СВОЮ комнату. Гейт — владелец/админ этой
  /// комнаты (НЕ `BOT_ADMIN_EMAILS`).
  ///
  /// Идемпотентно: повторный вызов не плодит ни членство, ни подписку.
  ///
  /// Помимо членства заводится **room-scoped webhook-подписка с `botId`**
  /// (если у бота есть собственный приёмник) — без привязки к боту фильтр
  /// privacy mode на push-пути не работает вовсе, см.
  /// [BotCatalogService.ensureBotSubscriptionForRoom].
  _i3.Future<void> addBotToMyRoom({
    required int botId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'botCatalog',
    'addBotToMyRoom',
    {
      'botId': botId,
      'roomId': roomId,
    },
  );

  /// Отключить бота от СВОЕЙ комнаты — тем же гейтом «админ этой комнаты».
  /// Идемпотентно (бот не в комнате → no-op).
  ///
  /// В отличие от подключения, бот здесь НЕ обязан быть `discoverable`:
  /// право убрать программу из своей комнаты не должно зависеть от того,
  /// передумал ли её автор насчёт публичности. Ограничение одно — тот же
  /// тенант.
  _i3.Future<void> removeBotFromMyRoom({
    required int botId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'botCatalog',
    'removeBotFromMyRoom',
    {
      'botId': botId,
      'roomId': roomId,
    },
  );
}

/// **TASK59**: self-service бот-интеграция, принимающая сообщения.
///
/// Владелец/админ комнаты создаёт бота, который: (а) добавлен в его комнату,
/// (б) получает `message.created`/membership-события ЭТОЙ комнаты на свой
/// webhook-URL (room-scoped `WebhookSubscription` — приватность других комнат
/// tenant-а сохранена), (в) отвечает через `messenger/sendMessage` своим
/// bot-токеном. Гейт — owner/admin **этой** комнаты (self-service, НЕ
/// `BOT_ADMIN_EMAILS`), как у incoming-webhook. Provisioning из приложения
/// (v1); web-портал разработчика — следующий шаг.
/// {@category Endpoint}
class EndpointBotIntegration extends _i2.EndpointRef {
  EndpointBotIntegration(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'botIntegration';

  /// Создать бот-интеграцию: бот (`send_messages`) в комнате + room-scoped
  /// подписка на webhook-URL разработчика. Возвращает bot-токен + webhook-
  /// секрет + apiBase (показать один раз).
  _i3.Future<_i13.BotIntegrationCreated> createBotIntegration({
    required int roomId,
    required String name,
    required String webhookUrl,
    required String eventTypes,
  }) => caller.callServerEndpoint<_i13.BotIntegrationCreated>(
    'botIntegration',
    'createBotIntegration',
    {
      'roomId': roomId,
      'name': name,
      'webhookUrl': webhookUrl,
      'eventTypes': eventTypes,
    },
  );

  /// Список бот-интеграций комнаты (безопасный вид, без токенов/секретов).
  _i3.Future<List<_i14.BotIntegrationView>> listBotIntegrations({
    required int roomId,
  }) => caller.callServerEndpoint<List<_i14.BotIntegrationView>>(
    'botIntegration',
    'listBotIntegrations',
    {'roomId': roomId},
  );

  /// Ротация webhook-секрета (тот же бот). Старая подпись немедленно
  /// перестаёт совпадать. Возвращает новый секрет (показать один раз).
  _i3.Future<_i13.BotIntegrationCreated> rotateWebhookSecret({
    required int botId,
  }) => caller.callServerEndpoint<_i13.BotIntegrationCreated>(
    'botIntegration',
    'rotateWebhookSecret',
    {'botId': botId},
  );

  /// Вкл/выкл бот-интеграцию (бот + подписка вместе). `enabled=true` сбрасывает
  /// circuit-breaker подписки.
  _i3.Future<void> setEnabled({
    required int botId,
    required bool enabled,
  }) => caller.callServerEndpoint<void>(
    'botIntegration',
    'setEnabled',
    {
      'botId': botId,
      'enabled': enabled,
    },
  );

  /// Удалить бот-интеграцию (idempotent): удаляет подписку, гасит бота.
  _i3.Future<void> deleteBotIntegration({required int botId}) =>
      caller.callServerEndpoint<void>(
        'botIntegration',
        'deleteBotIntegration',
        {'botId': botId},
      );
}

/// **TASK102 этап 1б**: связка учётки продукта (TaskTuner) с учёткой
/// Chatista — см. [ConnectIdentityLinkService].
///
/// * [issueLinkCode], [linkStatus] — S2S, авторизация serviceSecret
///   tenant-а (как `connectToken.issueToken`); messenger-сессии нет.
/// * [previewLinkCode], [redeemLinkCode], [unlinkProduct] — пользователь
///   Chatista в своей messenger-сессии; гасит код только email-учётка.
/// {@category Endpoint}
class EndpointConnectIdentityLink extends _i2.EndpointRef {
  EndpointConnectIdentityLink(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'connectIdentityLink';

  _i3.Future<_i15.IdentityLinkCodeIssued> issueLinkCode({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String externalUserId,
    required String displayName,
  }) => caller.callServerEndpoint<_i15.IdentityLinkCodeIssued>(
    'connectIdentityLink',
    'issueLinkCode',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserId': externalUserId,
      'displayName': displayName,
    },
    authenticated: false,
  );

  _i3.Future<_i16.IdentityLinkStatus> linkStatus({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String externalUserId,
  }) => caller.callServerEndpoint<_i16.IdentityLinkStatus>(
    'connectIdentityLink',
    'linkStatus',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserId': externalUserId,
    },
    authenticated: false,
  );

  _i3.Future<_i17.IdentityLinkPreview> previewLinkCode({
    required String code,
  }) => caller.callServerEndpoint<_i17.IdentityLinkPreview>(
    'connectIdentityLink',
    'previewLinkCode',
    {'code': code},
  );

  _i3.Future<_i18.IdentityLinkResult> redeemLinkCode({required String code}) =>
      caller.callServerEndpoint<_i18.IdentityLinkResult>(
        'connectIdentityLink',
        'redeemLinkCode',
        {'code': code},
      );

  _i3.Future<int> unlinkProduct({required String productExternalKey}) =>
      caller.callServerEndpoint<int>(
        'connectIdentityLink',
        'unlinkProduct',
        {'productExternalKey': productExternalKey},
      );
}

/// **TASK78 п.1-3/5**: платформенное управление issued-token-режимом
/// tenant-ов — включение, генерация/ротация/отзыв serviceSecret, статус.
/// Это seam, который позже вызовет админ-экран «Интеграции»; сейчас
/// делает то же, что раньше требовало SQL + env + рестарт прода.
///
/// **Гейт** — email-allowlist env `PLATFORM_ADMIN_EMAILS` (те же правила,
/// что у BotAdminEndpoint, но отдельный список: управление tenant-ами
/// мощнее управления ботами). Env не задан → доступ запрещён всем
/// (безопасный дефолт: фича спит, пока платформа её не откроет). Unauthorized
/// → [MessengerNotAuthenticatedException] (anti-enumeration).
///
/// Секрет из [enableAndGenerate]/[rotateSecret] возвращается РОВНО ОДИН
/// РАЗ — в БД только sha256, повторно не показывается.
/// {@category Endpoint}
class EndpointConnectTenantAdmin extends _i2.EndpointRef {
  EndpointConnectTenantAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'connectTenantAdmin';

  /// **TASK78 п.3 (админ-UI)**: доступна ли caller-у платформенная
  /// админка. Нужен клиенту, чтобы не показывать пункт меню тому, кому
  /// все методы всё равно ответят отказом. НЕ гейтится и не бросает:
  /// авторизацию по-прежнему решает сервер на каждом методе, а сам факт
  /// «я не админ» ничего не раскрывает (образец — BotAdminEndpoint.isBotAdmin).
  _i3.Future<bool> isPlatformAdmin() => caller.callServerEndpoint<bool>(
    'connectTenantAdmin',
    'isPlatformAdmin',
    {},
  );

  /// **TASK78 п.3 (админ-UI)**: статусы issued-token-режима ВСЕХ
  /// tenant-ов (externalKey/имя/включён/секрет/grace, без секретов) —
  /// стартовый список админ-экрана. Гейт тот же, что у остальных методов.
  _i3.Future<List<_i19.ConnectTenantStatus>> listTenants() =>
      caller.callServerEndpoint<List<_i19.ConnectTenantStatus>>(
        'connectTenantAdmin',
        'listTenants',
        {},
      );

  /// **issue #120**: здоровье доставки уведомлений по каждому продукту.
  ///
  /// Отсутствие пушей выглядит как тишина: ни экрана, ни лога. Что у всех
  /// продуктов, кроме Chatista, ноль зарегистрированных устройств —
  /// выяснилось запросом в прод-базу, при полностью готовой нашей стороне.
  /// Здесь это становится видно без похода в базу.
  ///
  /// Гейт тот же: список показывает, у кого из клиентов интеграция не
  /// доведена, — знать это посторонним незачем.
  _i3.Future<List<_i20.ProductDeliveryHealth>> listDeliveryHealth() =>
      caller.callServerEndpoint<List<_i20.ProductDeliveryHealth>>(
        'connectTenantAdmin',
        'listDeliveryHealth',
        {},
      );

  /// **Завести tenant** (issue #49-смежное: провижн без доступа к прод-базе).
  ///
  /// До этого tenant и продукт создавались только SQL-ом — «Платформа»
  /// умела лишь включать issued-token у УЖЕ существующего tenant-а. Чтобы
  /// подключить новый продукт (например Titan ЛК), приходилось идти в
  /// прод-базу руками; теперь это операция платформенного админа в UI.
  ///
  /// Не путать с self-service из TASK78 п.4: там посторонний интегратор
  /// сам регистрирует sandbox-тенант по email-верификации, с квотами и
  /// защитой от захвата чужого ключа. Здесь — кнопка для владельца
  /// платформы, провижн остаётся ручной операцией.
  _i3.Future<_i19.ConnectTenantStatus> createTenant({
    required String externalKey,
    required String name,
  }) => caller.callServerEndpoint<_i19.ConnectTenantStatus>(
    'connectTenantAdmin',
    'createTenant',
    {
      'externalKey': externalKey,
      'name': name,
    },
  );

  /// **Завести продукт внутри tenant-а.** Ключ продукта — тот самый
  /// `productExternalKey`, который клиент шлёт в `MessengerAuthContext`.
  _i3.Future<void> createProduct({
    required String tenantExternalKey,
    required String externalKey,
    required String displayName,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'createProduct',
    {
      'tenantExternalKey': tenantExternalKey,
      'externalKey': externalKey,
      'displayName': displayName,
    },
  );

  /// **Удалить продукт** — только пустой, с гейтом и аудитом.
  ///
  /// Отказ [ProductInUseException] несёт счётчики того, что мешает: молча
  /// осиротить комнаты и обращения (`SET NULL` по FK) нельзя, а «действие
  /// не удалось» не говорит администратору, что именно разбирать.
  _i3.Future<void> deleteProduct({
    required String tenantExternalKey,
    required String productExternalKey,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'deleteProduct',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
    },
  );

  /// **Транспорт последней мили продукта** (issue #121): `platformPush`
  /// (сами дёргаем ключи продукта) или `webhook` (шлём инструкцию их
  /// серверу существующей машиной подписок).
  ///
  /// Решение «будить ли этого человека» этой ручкой не меняется — оно
  /// остаётся у платформы при любом транспорте.
  ///
  /// **Незнакомое значение отвергаем здесь.** Внутри платформы разбор
  /// терпимый (незнакомое едет `platformPush`, чтобы опечатка не значила
  /// «не доставлять»), но принять её на входе значило бы позволить
  /// администратору думать, что он настроил вебхук, когда доставка идёт
  /// нашими ключами.
  _i3.Future<void> setProductDeliveryTransport({
    required String tenantExternalKey,
    required String productExternalKey,
    required String transport,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'setProductDeliveryTransport',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'transport': transport,
    },
  );

  /// **Список поддержки тенанта.** Эти люди числятся в команде КАЖДОГО
  /// продукта тенанта, пока состоят здесь: одни и те же операторы ведут
  /// все продукты заказчика, а вписывать их приходилось в каждую команду
  /// заново.
  _i3.Future<List<_i21.TenantSupportMemberView>> listTenantSupport({
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<List<_i21.TenantSupportMemberView>>(
    'connectTenantAdmin',
    'listTenantSupport',
    {'tenantExternalKey': tenantExternalKey},
  );

  /// Добавить человека в поддержку тенанта — появится в командах всех его
  /// продуктов. Идемпотентно.
  _i3.Future<void> addTenantSupportMember({
    required String tenantExternalKey,
    required int messengerUserId,
    int? tier,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'addTenantSupportMember',
    {
      'tenantExternalKey': tenantExternalKey,
      'messengerUserId': messengerUserId,
      'tier': tier,
    },
  );

  /// Убрать человека из поддержки тенанта — исчезнет из команд ВСЕХ его
  /// продуктов сразу (в этом и смысл живого наследования).
  _i3.Future<void> removeTenantSupportMember({
    required String tenantExternalKey,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'removeTenantSupportMember',
    {
      'tenantExternalKey': tenantExternalKey,
      'messengerUserId': messengerUserId,
    },
  );

  /// Продукты тенанта — второй уровень дерева «тенант → продукт →
  /// команда поддержки». Раньше продукты в админке не показывались вовсе:
  /// завести можно было, увидеть — нет.
  _i3.Future<List<_i22.ProductAdminView>> listProducts({
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<List<_i22.ProductAdminView>>(
    'connectTenantAdmin',
    'listProducts',
    {'tenantExternalKey': tenantExternalKey},
  );

  /// **Завести команду поддержки продукта.**
  ///
  /// Обычный `createSupportTeam` ищет продукт в тенанте вызывающего — и
  /// для продукта в ЧУЖОМ тенанте упирается в курицу и яйцо: команду
  /// некому создать, пока там нет ни одного пользователя, а первый
  /// пользователь приходит уже в поддержку. Раньше лечилось env
  /// `SUPPORT_OPERATOR_*` + рестартом прода.
  ///
  /// Владелец задаётся по email и резолвится с фолбэком в тенант
  /// операторов (`nsg`): люди поддержки живут там, отдельные учётки в
  /// тенанте продукта им не нужны.
  _i3.Future<void> provisionSupportTeam({
    required String tenantExternalKey,
    required String productExternalKey,
    String? ownerEmail,
    int? ownerMessengerUserId,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'provisionSupportTeam',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'ownerEmail': ownerEmail,
      'ownerMessengerUserId': ownerMessengerUserId,
    },
  );

  /// Включить режим и выдать первый serviceSecret. Плейнтекст — в ответе,
  /// один раз. На уже включённом tenant-е это ротация (см. сервис).
  _i3.Future<String> enableAndGenerate({required String tenantExternalKey}) =>
      caller.callServerEndpoint<String>(
        'connectTenantAdmin',
        'enableAndGenerate',
        {'tenantExternalKey': tenantExternalKey},
      );

  /// Ротация без простоя: старый секрет живёт [graceSeconds] (по умолчанию
  /// 300). Возвращает новый плейнтекст.
  _i3.Future<String> rotateSecret({
    required String tenantExternalKey,
    int? graceSeconds,
  }) => caller.callServerEndpoint<String>(
    'connectTenantAdmin',
    'rotateSecret',
    {
      'tenantExternalKey': tenantExternalKey,
      'graceSeconds': graceSeconds,
    },
  );

  /// Отзыв режима (kill-switch). Со следующей аутентификации tenant не
  /// пускает; секрет очищается.
  _i3.Future<void> disable({required String tenantExternalKey}) =>
      caller.callServerEndpoint<void>(
        'connectTenantAdmin',
        'disable',
        {'tenantExternalKey': tenantExternalKey},
      );

  /// Статус режима (без секретов): включён / есть ли секрет / активен ли
  /// grace ротации.
  _i3.Future<_i19.ConnectTenantStatus> status({
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<_i19.ConnectTenantStatus>(
    'connectTenantAdmin',
    'status',
    {'tenantExternalKey': tenantExternalKey},
  );

  /// Журнал операций с ключами tenant-а (свежие сверху), для аудита и
  /// диагностики. Секретов не содержит.
  _i3.Future<List<_i23.ConnectKeyAuditEvent>> listAuditEvents({
    required String tenantExternalKey,
    required int limit,
  }) => caller.callServerEndpoint<List<_i23.ConnectKeyAuditEvent>>(
    'connectTenantAdmin',
    'listAuditEvents',
    {
      'tenantExternalKey': tenantExternalKey,
      'limit': limit,
    },
  );

  /// Команды тенанта с размером состава.
  _i3.Future<List<_i24.TeamView>> listTeams({
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<List<_i24.TeamView>>(
    'connectTenantAdmin',
    'listTeams',
    {'tenantExternalKey': tenantExternalKey},
  );

  /// Завести оргкоманду. Тёзка в том же тенанте — отказ: справочник с
  /// двумя «Разработками» бесполезен.
  _i3.Future<_i24.TeamView> createTeam({
    required String tenantExternalKey,
    required String name,
    String? description,
  }) => caller.callServerEndpoint<_i24.TeamView>(
    'connectTenantAdmin',
    'createTeam',
    {
      'tenantExternalKey': tenantExternalKey,
      'name': name,
      'description': description,
    },
  );

  /// Удалить команду. Переписку не трогает: пропадает знакомство, а
  /// комнаты, сообщения и история остаются.
  _i3.Future<void> deleteTeam({
    required String tenantExternalKey,
    required int teamId,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'deleteTeam',
    {
      'tenantExternalKey': tenantExternalKey,
      'teamId': teamId,
    },
  );

  _i3.Future<List<_i25.TeamMemberView>> listTeamMembers({
    required String tenantExternalKey,
    required int teamId,
  }) => caller.callServerEndpoint<List<_i25.TeamMemberView>>(
    'connectTenantAdmin',
    'listTeamMembers',
    {
      'tenantExternalKey': tenantExternalKey,
      'teamId': teamId,
    },
  );

  /// Добавить человека в команду. Идемпотентно; чужой тенант и перебор
  /// потолка отсекаются в сервисе.
  _i3.Future<void> addTeamMember({
    required String tenantExternalKey,
    required int teamId,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'addTeamMember',
    {
      'tenantExternalKey': tenantExternalKey,
      'teamId': teamId,
      'messengerUserId': messengerUserId,
    },
  );

  /// Убрать человека из команды. Он исчезнет из списка знакомых у
  /// остальных — если не остался знакомым по другой причине (общий чат,
  /// ручной контакт, другая общая команда).
  _i3.Future<void> removeTeamMember({
    required String tenantExternalKey,
    required int teamId,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'connectTenantAdmin',
    'removeTeamMember',
    {
      'tenantExternalKey': tenantExternalKey,
      'teamId': teamId,
      'messengerUserId': messengerUserId,
    },
  );
}

/// **S2S-endpoint варианта C** (DESIGN_CONNECT_ISSUED_TOKENS.md):
/// продукт-сервер, проверив СВОЕГО пользователя своим штатным способом
/// (сессия жива, isActive), делает один вызов [issueToken] и отдаёт
/// полученный токен своему клиенту. Клиент кладёт токен в
/// `MessengerAuthContext.accessToken` → [IssuedTokenAuthAdapter] гасит
/// его по таблице. Обратного connectVerify в продукт нет.
///
/// Авторизация вызова — per-tenant serviceSecret (sha256-хэш в
/// `Tenant.connectServiceSecretHash`, сравнение constant-time).
/// Секрет передаётся в ТЕЛЕ запроса (Serverpod RPC = POST), в query и в
/// логи не попадает.
/// {@category Endpoint}
class EndpointConnectToken extends _i2.EndpointRef {
  EndpointConnectToken(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'connectToken';

  /// Выдать одноразовый connect-токен (TTL 5 минут, см.
  /// [ConnectIssuedTokenService.tokenTtl]).
  ///
  /// Отказы: [InvalidTokenException] `reason=issue_denied` на ЛЮБУЮ
  /// проблему авторизации — «tenant не существует», «issued-token-режим
  /// выключен», «секрет неверен» снаружи неразличимы (реальная причина
  /// в server-логе). [ProductNotFoundException] — только после успешной
  /// проверки секрета. [RateLimitExceededException] — флуд выдачи либо
  /// серия неверных секретов.
  ///
  /// **[unauthenticatedClientCall]**: вызывающий — продукт-сервер, у
  /// него нет и не будет messenger-сессии; авторизация — serviceSecret.
  /// **TASK78 п.3**: опциональные [claims] (строка→строка, например
  /// `{'futbolista_organizer': 'true'}`) записываются в строку токена и
  /// при погашении возвращаются в `AuthAdapterResult.claims` — тем же
  /// контрактом, что у legacy-адаптеров варианта B. Продукт-сервер уже
  /// доказал себя serviceSecret-ом, поэтому claims-ам доверяем как и
  /// externalUserId/displayName.
  _i3.Future<_i26.ConnectIssuedTokenResult> issueToken({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String externalUserId,
    required String displayName,
    Map<String, String>? claims,
  }) => caller.callServerEndpoint<_i26.ConnectIssuedTokenResult>(
    'connectToken',
    'issueToken',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserId': externalUserId,
      'displayName': displayName,
      'claims': claims,
    },
    authenticated: false,
  );
}

/// Transport only. Each service enforces scope/policy even without this endpoint.
/// {@category Endpoint}
class EndpointCrm extends _i2.EndpointRef {
  EndpointCrm(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'crm';

  /// TASK101: human-only, no grant and no audit, empty list without a role.
  _i3.Future<String> getContext() => caller.callServerEndpoint<String>(
    'crm',
    'getContext',
    {},
  );

  _i3.Future<List<_i27.CrmUserView>> getAssignableUsers(
    int spaceId,
    int segmentId,
  ) => caller.callServerEndpoint<List<_i27.CrmUserView>>(
    'crm',
    'getAssignableUsers',
    {
      'spaceId': spaceId,
      'segmentId': segmentId,
    },
  );

  /// TASK101: status only, with the same author/admin and current scope gates
  /// as changeset viewing. Agent confirmation remains an ordinary reply.
  _i3.Future<String> getProposalStatus(int proposalId) =>
      caller.callServerEndpoint<String>(
        'crm',
        'getProposalStatus',
        {'proposalId': proposalId},
      );

  /// Background notices use authoritative timezone and current admin ids.
  /// Only the assigned read-capable bot may read this non-personal metadata.
  _i3.Future<String> getAgentScheduleContext(int spaceId) =>
      caller.callServerEndpoint<String>(
        'crm',
        'getAgentScheduleContext',
        {'spaceId': spaceId},
      );

  _i3.Future<_i28.CrmChangesetView> setAgentBot(
    int spaceId,
    int version,
    int? botId, {
    String? idempotencyKey,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'setAgentBot',
    {
      'spaceId': spaceId,
      'version': version,
      'botId': botId,
      'idempotencyKey': idempotencyKey,
    },
  );

  _i3.Future<String> issuePersonalAgentGrant(
    int spaceId, {
    required int ttlHours,
    required String idempotencyKey,
  }) => caller.callServerEndpoint<String>(
    'crm',
    'issuePersonalAgentGrant',
    {
      'spaceId': spaceId,
      'ttlHours': ttlHours,
      'idempotencyKey': idempotencyKey,
    },
  );

  _i3.Future<List<_i29.CrmPersonalGrantView>> listPersonalAgentGrants() =>
      caller.callServerEndpoint<List<_i29.CrmPersonalGrantView>>(
        'crm',
        'listPersonalAgentGrants',
        {},
      );

  _i3.Future<void> revokePersonalAgentGrant(String grantId) =>
      caller.callServerEndpoint<void>(
        'crm',
        'revokePersonalAgentGrant',
        {'grantId': grantId},
      );

  _i3.Future<_i30.MessengerMessage> postProposalCard(
    int proposalId,
    String grant,
  ) => caller.callServerEndpoint<_i30.MessengerMessage>(
    'crm',
    'postProposalCard',
    {
      'proposalId': proposalId,
      'grant': grant,
    },
  );

  _i3.Future<bool> getConfirmEverything(
    int spaceId, {
    String? grant,
  }) => caller.callServerEndpoint<bool>(
    'crm',
    'getConfirmEverything',
    {
      'spaceId': spaceId,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> setConfirmEverything(
    int spaceId,
    bool value, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'setConfirmEverything',
    {
      'spaceId': spaceId,
      'value': value,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i31.CrmDealPage> listDeals(
    int spaceId, {
    String? cursor,
    required int limit,
    int? stageId,
    int? companyId,
    int? ownerUserId,
    int? segmentId,
    int? assigneeId,
    required bool overdue,
    required bool stale,
    DateTime? nextStepBefore,
    String? text,
    required String sort,
    required bool descending,
    String? grant,
  }) => caller.callServerEndpoint<_i31.CrmDealPage>(
    'crm',
    'listDeals',
    {
      'spaceId': spaceId,
      'cursor': cursor,
      'limit': limit,
      'stageId': stageId,
      'companyId': companyId,
      'ownerUserId': ownerUserId,
      'segmentId': segmentId,
      'assigneeId': assigneeId,
      'overdue': overdue,
      'stale': stale,
      'nextStepBefore': nextStepBefore,
      'text': text,
      'sort': sort,
      'descending': descending,
      'grant': grant,
    },
  );

  _i3.Future<List<_i32.CrmCompanyView>> listCompanies(
    int spaceId, {
    int? cursor,
    required int limit,
    String? grant,
  }) => caller.callServerEndpoint<List<_i32.CrmCompanyView>>(
    'crm',
    'listCompanies',
    {
      'spaceId': spaceId,
      'cursor': cursor,
      'limit': limit,
      'grant': grant,
    },
  );

  _i3.Future<List<_i33.CrmContactView>> listContacts(
    int spaceId, {
    int? cursor,
    required int limit,
    int? companyId,
    int? dealId,
    String? grant,
  }) => caller.callServerEndpoint<List<_i33.CrmContactView>>(
    'crm',
    'listContacts',
    {
      'spaceId': spaceId,
      'cursor': cursor,
      'limit': limit,
      'companyId': companyId,
      'dealId': dealId,
      'grant': grant,
    },
  );

  _i3.Future<String> search(
    int spaceId,
    String query, {
    required int limit,
    List<_i34.CrmEntityKind>? types,
    String? grant,
  }) => caller.callServerEndpoint<String>(
    'crm',
    'search',
    {
      'spaceId': spaceId,
      'query': query,
      'limit': limit,
      'types': types,
      'grant': grant,
    },
  );

  _i3.Future<List<_i35.CrmDealView>> overdueNextSteps(
    int spaceId, {
    int? cursor,
    required int limit,
    DateTime? asOf,
    int? assigneeId,
    String? grant,
  }) => caller.callServerEndpoint<List<_i35.CrmDealView>>(
    'crm',
    'overdueNextSteps',
    {
      'spaceId': spaceId,
      'cursor': cursor,
      'limit': limit,
      'asOf': asOf,
      'assigneeId': assigneeId,
      'grant': grant,
    },
  );

  _i3.Future<_i36.CrmDigest> digest(
    int spaceId,
    DateTime from,
    DateTime to, {
    String? grant,
  }) => caller.callServerEndpoint<_i36.CrmDigest>(
    'crm',
    'digest',
    {
      'spaceId': spaceId,
      'from': from,
      'to': to,
      'grant': grant,
    },
  );

  _i3.Future<List<_i37.CrmActivityView>> timeline(
    int dealId, {
    int? cursor,
    required int limit,
    required _i34.CrmEntityKind entity,
    String? grant,
  }) => caller.callServerEndpoint<List<_i37.CrmActivityView>>(
    'crm',
    'timeline',
    {
      'dealId': dealId,
      'cursor': cursor,
      'limit': limit,
      'entity': entity,
      'grant': grant,
    },
  );

  _i3.Future<String> listPipelines(
    int spaceId, {
    String? grant,
  }) => caller.callServerEndpoint<String>(
    'crm',
    'listPipelines',
    {
      'spaceId': spaceId,
      'grant': grant,
    },
  );

  _i3.Future<_i35.CrmDealView> getDeal(
    int id, {
    String? grant,
  }) => caller.callServerEndpoint<_i35.CrmDealView>(
    'crm',
    'getDeal',
    {
      'id': id,
      'grant': grant,
    },
  );

  _i3.Future<_i38.CrmCompanyDetails> getCompany(
    int id, {
    String? grant,
  }) => caller.callServerEndpoint<_i38.CrmCompanyDetails>(
    'crm',
    'getCompany',
    {
      'id': id,
      'grant': grant,
    },
  );

  _i3.Future<_i33.CrmContactView> getContact(
    int id, {
    String? grant,
  }) => caller.callServerEndpoint<_i33.CrmContactView>(
    'crm',
    'getContact',
    {
      'id': id,
      'grant': grant,
    },
  );

  _i3.Future<_i39.CrmDocumentView> getDocument(
    int id, {
    String? grant,
  }) => caller.callServerEndpoint<_i39.CrmDocumentView>(
    'crm',
    'getDocument',
    {
      'id': id,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> createCompany(
    int spaceId,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'createCompany',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> updateCompany(
    int spaceId,
    int id,
    int version,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'updateCompany',
    {
      'spaceId': spaceId,
      'id': id,
      'version': version,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> createContact(
    int spaceId,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'createContact',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> updateContact(
    int spaceId,
    int id,
    int version,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'updateContact',
    {
      'spaceId': spaceId,
      'id': id,
      'version': version,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> createDeal(
    int spaceId,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'createDeal',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> updateDeal(
    int spaceId,
    int id,
    int version,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'updateDeal',
    {
      'spaceId': spaceId,
      'id': id,
      'version': version,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> moveStage(
    int spaceId,
    int dealId,
    int version,
    int stageId, {
    String? closeReason,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'moveStage',
    {
      'spaceId': spaceId,
      'dealId': dealId,
      'version': version,
      'stageId': stageId,
      'closeReason': closeReason,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> setNextStep(
    int spaceId,
    int dealId,
    int version, {
    String? nextStep,
    DateTime? nextStepAt,
    required bool pending,
    _i40.CrmNextStepState? state,
    int? assigneeId,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'setNextStep',
    {
      'spaceId': spaceId,
      'dealId': dealId,
      'version': version,
      'nextStep': nextStep,
      'nextStepAt': nextStepAt,
      'pending': pending,
      'state': state,
      'assigneeId': assigneeId,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> addActivity(
    int spaceId,
    String fieldsJson, {
    String? idempotencyKey,
    String? nextStepJson,
    int? dealVersion,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'addActivity',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'nextStepJson': nextStepJson,
      'dealVersion': dealVersion,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> addDocument(
    int spaceId,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'addDocument',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> archive(
    int spaceId,
    _i34.CrmEntityKind entity,
    int id,
    int version, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'archive',
    {
      'spaceId': spaceId,
      'entity': entity,
      'id': id,
      'version': version,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i41.CrmProposal> propose(
    int spaceId,
    String itemsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i41.CrmProposal>(
    'crm',
    'propose',
    {
      'spaceId': spaceId,
      'itemsJson': itemsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> apply(
    int spaceId,
    String itemsJson, {
    required String idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'apply',
    {
      'spaceId': spaceId,
      'itemsJson': itemsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i33.CrmContactView> getContactPd(
    int id,
    String reason, {
    String? grant,
  }) => caller.callServerEndpoint<_i33.CrmContactView>(
    'crm',
    'getContactPd',
    {
      'id': id,
      'reason': reason,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> attachTranscript(
    int spaceId,
    String title,
    String idempotencyKey, {
    int? activityId,
    int? dealId,
    String? text,
    int? attachmentObjectId,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'attachTranscript',
    {
      'spaceId': spaceId,
      'title': title,
      'idempotencyKey': idempotencyKey,
      'activityId': activityId,
      'dealId': dealId,
      'text': text,
      'attachmentObjectId': attachmentObjectId,
      'grant': grant,
    },
  );

  _i3.Future<_i30.MessengerMessage?> postToRoom(
    int spaceId,
    int? dealId,
    String text,
    String idempotencyKey, {
    int? reportRoomId,
    String? grant,
  }) => caller.callServerEndpoint<_i30.MessengerMessage?>(
    'crm',
    'postToRoom',
    {
      'spaceId': spaceId,
      'dealId': dealId,
      'text': text,
      'idempotencyKey': idempotencyKey,
      'reportRoomId': reportRoomId,
      'grant': grant,
    },
  );

  _i3.Future<_i42.MessengerMessageListPage> roomMessages(
    int dealId,
    DateTime since, {
    String? fromToken,
    required int limit,
    String? grant,
  }) => caller.callServerEndpoint<_i42.MessengerMessageListPage>(
    'crm',
    'roomMessages',
    {
      'dealId': dealId,
      'since': since,
      'fromToken': fromToken,
      'limit': limit,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> confirmProposal(
    int proposalId, {
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'confirmProposal',
    {
      'proposalId': proposalId,
      'grant': grant,
    },
  );

  _i3.Future<_i41.CrmProposal> reproposeStale(
    int proposalId,
    String grant,
  ) => caller.callServerEndpoint<_i41.CrmProposal>(
    'crm',
    'reproposeStale',
    {
      'proposalId': proposalId,
      'grant': grant,
    },
  );

  _i3.Future<void> rejectProposal(
    int proposalId, {
    String? grant,
  }) => caller.callServerEndpoint<void>(
    'crm',
    'rejectProposal',
    {
      'proposalId': proposalId,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> undo(
    int changesetId, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'undo',
    {
      'changesetId': changesetId,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<int> getOrCreateDealRoom(
    int dealId, {
    String? grant,
  }) => caller.callServerEndpoint<int>(
    'crm',
    'getOrCreateDealRoom',
    {
      'dealId': dealId,
      'grant': grant,
    },
  );

  _i3.Future<int> createStage(
    int pipelineId,
    String name,
    int sortOrder,
    _i43.CrmStageKind kind, {
    int? staleAfterDays,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<int>(
    'crm',
    'createStage',
    {
      'pipelineId': pipelineId,
      'name': name,
      'sortOrder': sortOrder,
      'kind': kind,
      'staleAfterDays': staleAfterDays,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<int> createSpace(
    String name, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<int>(
    'crm',
    'createSpace',
    {
      'name': name,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> upsertSegment(
    int spaceId,
    String fieldsJson, {
    int? id,
    int? version,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'upsertSegment',
    {
      'spaceId': spaceId,
      'fieldsJson': fieldsJson,
      'id': id,
      'version': version,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> setSegmentMember(
    int spaceId,
    int segmentId,
    int messengerUserId,
    _i44.CrmSegmentRole role, {
    bool? pdRead,
    required bool archived,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'setSegmentMember',
    {
      'spaceId': spaceId,
      'segmentId': segmentId,
      'messengerUserId': messengerUserId,
      'role': role,
      'pdRead': pdRead,
      'archived': archived,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> setSpaceAdmin(
    int spaceId,
    int messengerUserId,
    bool enabled, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'setSpaceAdmin',
    {
      'spaceId': spaceId,
      'messengerUserId': messengerUserId,
      'enabled': enabled,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<int> upsertPipeline(
    int spaceId,
    String name,
    String stagesJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<int>(
    'crm',
    'upsertPipeline',
    {
      'spaceId': spaceId,
      'name': name,
      'stagesJson': stagesJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<_i28.CrmChangesetView> activityFromMessage(
    int spaceId,
    int roomId,
    String eventId,
    String fieldsJson, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<_i28.CrmChangesetView>(
    'crm',
    'activityFromMessage',
    {
      'spaceId': spaceId,
      'roomId': roomId,
      'eventId': eventId,
      'fieldsJson': fieldsJson,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<void> upsertStages(
    int stageId, {
    String? name,
    int? sortOrder,
    _i43.CrmStageKind? kind,
    required bool archive,
    int? moveOpenDealsToStageId,
    String? closeReason,
    required bool nextStepPending,
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<void>(
    'crm',
    'upsertStages',
    {
      'stageId': stageId,
      'name': name,
      'sortOrder': sortOrder,
      'kind': kind,
      'archive': archive,
      'moveOpenDealsToStageId': moveOpenDealsToStageId,
      'closeReason': closeReason,
      'nextStepPending': nextStepPending,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );

  _i3.Future<void> renamePipeline(
    int pipelineId,
    String name, {
    String? idempotencyKey,
    String? grant,
  }) => caller.callServerEndpoint<void>(
    'crm',
    'renamePipeline',
    {
      'pipelineId': pipelineId,
      'name': name,
      'idempotencyKey': idempotencyKey,
      'grant': grant,
    },
  );
}

/// **issue #160: реестр доставки.** Три читающие ручки под тем же
/// продуктовым ключом, что и отправка.
///
/// **Почему это вообще понадобилось.** Связь была односторонней: продукт
/// отправлял и получал ответ на этот вызов, а что стало с адресатом
/// дальше — узнать было неоткуда. Титан полтора месяца слал по 3020
/// тревог в сутки двум дежурным, которых у нас нет; заметили это мы, и
/// то случайно, разбираясь с задержками. Продукт, у которого есть эти
/// ручки, увидел бы такое за секунду и сам.
///
/// **Границы.**
///
///   * только чтение — реестр ничего не меняет;
///   * только свой продукт — `productId` стоит в условии запроса, а не в
///     проверке после;
///   * никаких личных данных — ни имён, ни моделей телефонов, ни токенов,
///     ни текстов уведомлений. Продукт спрашивает про свою отправку, а не
///     про человека;
///   * чужой `externalUserId` неотличим от несуществующего — иначе
///     перебором вскрывается состав чужой базы.
///
/// Авторизация и её отказы — как у отправки (см. [ProductApiAuth]):
/// секрет в теле запроса, единый `send_denied` на любую проблему,
/// отдельный лимит на серию неудачных проверок.
/// {@category Endpoint}
class EndpointDeliveryRegistry extends _i2.EndpointRef {
  EndpointDeliveryRegistry(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'deliveryRegistry';

  /// **Ручка 1: дойдёт ли до этих людей.**
  ///
  /// Спрашивается ПЕРЕД рассылкой: если путей нет, рассылку по такому
  /// адресату можно не начинать — и это дешевле для всех, включая нас.
  ///
  /// Ответ приходит на КАЖДЫЙ запрошенный id, в том же порядке.
  /// Неизвестный — со `known: false`, а не пропуском: молчание продукт
  /// прочитал бы как «всё в порядке», и петля прожила бы ещё полтора
  /// месяца.
  ///
  /// Сотня адресатов стоит столько же, сколько один: три запроса в БД
  /// независимо от размера списка. Больше сотни — `too_many_recipients`.
  _i3.Future<List<_i45.DeliveryRecipientStatus>> recipientStatus({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required List<String> externalUserIds,
  }) => caller.callServerEndpoint<List<_i45.DeliveryRecipientStatus>>(
    'deliveryRegistry',
    'recipientStatus',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserIds': externalUserIds,
    },
    authenticated: false,
  );

  /// **Ручка 2: журнал — что, когда, чем кончилось.**
  ///
  /// [externalUserId] `null` — весь продукт за период; задан — один
  /// адресат. Порядок — от свежего к старому, страница до 500 записей,
  /// продолжение по `nextOffset`.
  ///
  /// **Про границу хранения ответ говорит вслух.** Спросили за
  /// позапрошлый год — придёт `beyondRetention: true` и `coverageFrom` с
  /// реальной границей. Пустой список без этой оговорки читался бы как
  /// «ничего не отправляли», хотя означает «не знаем», — и продукт сделал
  /// бы неверный вывод ровно в момент разбора инцидента.
  _i3.Future<_i46.DeliveryJournalPage> journal({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    String? externalUserId,
    required DateTime from,
    required DateTime to,
    int? limit,
    int? offset,
  }) => caller.callServerEndpoint<_i46.DeliveryJournalPage>(
    'deliveryRegistry',
    'journal',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserId': externalUserId,
      'from': from,
      'to': to,
      'limit': limit,
      'offset': offset,
    },
    authenticated: false,
  );

  /// **Ручка 3: кому мы шлём в пустоту.**
  ///
  /// Адресаты, к которым за период обращались, но которым за него ничего
  /// не ушло. Первыми — те, кому не доходило ни разу: это обычно не беда
  /// человека, а ошибка интеграции, и чинится она за минуты.
  ///
  /// Вместе с `totalSilent` и `totalAddressed` ответ даёт долю пустоты —
  /// ту самую цифру, из-за которой всё это написано (у Титана она была
  /// 99–100%).
  _i3.Future<_i47.DeliverySilentPage> silentRecipients({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required DateTime from,
    required DateTime to,
    int? limit,
  }) => caller.callServerEndpoint<_i47.DeliverySilentPage>(
    'deliveryRegistry',
    'silentRecipients',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'from': from,
      'to': to,
      'limit': limit,
    },
    authenticated: false,
  );
}

/// **Email auth endpoint** — signup / signin / signout flow for tenants
/// using embedded email-password auth (alternative to customer SSO /
/// JWT bearer adapters of TASK24). Issues opaque session tokens stored
/// in [EmailSession]; tokens are then used as `MessengerAuthContext
/// .accessToken` in subsequent `MessengerEndpoint.session()` calls
/// (verified by `EmailAuthAdapter`).
///
/// **Anti-enumeration**: signIn returns identical exception reason
/// (`invalid_credentials`) for both "email not found" and "wrong
/// password" — prevents attacker enumerating valid emails. Server-side
/// log records the actual reason for ops.
///
/// **[unauthenticatedClientCall]** on all methods — каждый из них
/// первичная entry-point ДО получения session token. Без аннотации
/// `MutexRefresherClientAuthKeyProvider` на клиенте триггерит
/// `refreshAuthKey` перед каждым запросом → recursive deadlock
/// (см. TASK20 Chunk 5 cold-start fix).
/// {@category Endpoint}
class EndpointEmailAuth extends _i2.EndpointRef {
  EndpointEmailAuth(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailAuth';

  /// **Sign up** — создаёт нового [EmailAccount] и issuing-сессию.
  /// Возвращает [MessengerAuthContext] для последующего
  /// `MessengerEndpoint.session(ctx)` вызова.
  ///
  /// **Validations**:
  ///   * email matches `_emailRegex` (иначе `email_invalid_format`).
  ///   * password.length >= 8 (иначе `password_too_short`).
  ///   * username matches `^[a-z0-9_]{3,20}$` (иначе
  ///     `username_invalid_format`).
  ///   * email не существует в этом tenant-е (иначе `email_already_taken`).
  ///   * username не занят в этом tenant-е (иначе `username_taken`).
  ///
  /// **Вариант B (@username)** — username обязателен при регистрации,
  /// хранится lowercase, уникален per tenant (case-insensitive). DB
  /// unique-индекс — race-safe backstop (concurrent signUp с тем же
  /// handle → `username_taken`).
  ///
  /// **Email-гейт (issue #4)**: аккаунт создаётся с `verified: false` и
  /// сразу получает email-session token — он нужен клиенту для
  /// [verifyEmail]/[resendVerification]. Но «рабочей» сессии приложения
  /// у аккаунта НЕТ: обмен этого токена на messenger-сессию заблокирован
  /// в `EmailAuthAdapter` (reason='email_not_verified') до ввода кода из
  /// письма. Код отправляется здесь РОВНО ОДИН раз; повторная отправка —
  /// только явный [resendVerification] (rate-limited).
  _i3.Future<_i48.MessengerAuthContext> signUp({
    required String email,
    required String password,
    required String username,
    String? displayName,
    required String tenantExternalKey,
    String? productExternalKey,
    String? deviceId,
    _i49.DevicePlatform? platform,
    String? deviceName,
    String? appVersion,
  }) => caller.callServerEndpoint<_i48.MessengerAuthContext>(
    'emailAuth',
    'signUp',
    {
      'email': email,
      'password': password,
      'username': username,
      'displayName': displayName,
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'deviceId': deviceId,
      'platform': platform,
      'deviceName': deviceName,
      'appVersion': appVersion,
    },
    authenticated: false,
  );

  /// **Вариант B (@username)** — проверка доступности handle для live-
  /// валидации в UI регистрации (debounced на клиенте).
  ///
  /// Возвращает `true` если username:
  ///   * валиден по формату `^[a-z0-9_]{3,20}$` (после нормализации), И
  ///   * не занят в указанном tenant-е (case-insensitive).
  ///
  /// Невалидный формат → `false` (UI отдельно подсказывает формат через
  /// локальную проверку). Это не authoritative — финальная проверка
  /// уникальности происходит в [signUp] под защитой unique-индекса
  /// (между check и signUp возможна гонка).
  ///
  /// Rate-limit не вешаем: low-risk read-only lookup, без SMTP/enumeration-
  /// чувствительности (публичные handle-ы и так раскрываются в поиске).
  _i3.Future<bool> checkUsernameAvailable({
    required String username,
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<bool>(
    'emailAuth',
    'checkUsernameAvailable',
    {
      'username': username,
      'tenantExternalKey': tenantExternalKey,
    },
    authenticated: false,
  );

  /// **Sign in** — verifies email+password, выдаёт новую [EmailSession].
  /// Returns [MessengerAuthContext] для последующего session-вызова.
  ///
  /// **Anti-enumeration**: invalid email OR wrong password оба бросают
  /// `EmailAuthException(reason: 'invalid_credentials')`. Atomic password
  /// verify time (PBKDF2 takes ~50ms regardless) убирает timing-side-
  /// channel на existence check.
  ///
  /// **Email-гейт (issue #4)**: для `verified: false` аккаунта signIn
  /// НАМЕРЕННО выдаёт email-session token (иначе клиенту нечем
  /// аутентифицировать [verifyEmail]/[resendVerification]), но этот токен
  /// НЕ обменивается на messenger-сессию — `EmailAuthAdapter` отвергает
  /// его с reason='email_not_verified' до подтверждения. Клиент после
  /// signIn читает [getAccountVerifiedStatus] и ведёт на экран кода.
  _i3.Future<_i48.MessengerAuthContext> signIn({
    required String email,
    required String password,
    required String tenantExternalKey,
    String? productExternalKey,
    String? deviceId,
    _i49.DevicePlatform? platform,
    String? deviceName,
    String? appVersion,
  }) => caller.callServerEndpoint<_i48.MessengerAuthContext>(
    'emailAuth',
    'signIn',
    {
      'email': email,
      'password': password,
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'deviceId': deviceId,
      'platform': platform,
      'deviceName': deviceName,
      'appVersion': appVersion,
    },
    authenticated: false,
  );

  /// **Sign out** — revokes a single session token.
  ///
  /// Idempotent: revoking an already-revoked / missing token is a no-op
  /// (no exception thrown). Client doesn't need to handle errors here —
  /// just clears its local store either way.
  _i3.Future<void> signOut({required String sessionToken}) =>
      caller.callServerEndpoint<void>(
        'emailAuth',
        'signOut',
        {'sessionToken': sessionToken},
        authenticated: false,
      );

  /// **Settings (Аккаунт)**: сменить пароль, зная текущий (в отличие от
  /// email-code reset). Авторизация — через [sessionToken] текущей
  /// сессии. Существующие сессии НЕ отзываются (для этого —
  /// [signOutAllOtherDevices]).
  _i3.Future<void> changePassword({
    required String sessionToken,
    required String currentPassword,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailAuth',
    'changePassword',
    {
      'sessionToken': sessionToken,
      'currentPassword': currentPassword,
      'newPassword': newPassword,
    },
    authenticated: false,
  );

  /// **Guideline 5.1.1(v)**: удаление аккаунта из приложения.
  ///
  /// Apple требует, чтобы человек мог запустить удаление ИЗ приложения, и
  /// прямо запрещает отсылать его писать в поддержку («only apps in
  /// highly-regulated industries may require users to use customer service
  /// resources»). Наша страница `/delete-account` вела именно на почту —
  /// за это в числе прочего завернули сборку 165.
  ///
  /// Пароль спрашиваем не для галочки: сессионный токен живёт 90 дней и
  /// лежит на устройстве, поэтому одного его мало — с чужого разблокированного
  /// телефона аккаунт стирался бы в два тапа. Тот же порядок, что в
  /// [changePassword].
  ///
  /// **Порядок шагов важен.** Сначала Matrix (там переписка и членство в
  /// комнатах), потом наши таблицы. Если оборвётся посередине, у человека
  /// останется запись в `email_accounts`, но matrix-аккаунт будет уже стёрт —
  /// он повторит удаление, и вызов дойдёт до конца (все шаги идемпотентны).
  /// Обратный порядок оставил бы живой matrix-аккаунт без всякой ссылки на
  /// него с нашей стороны — то есть данные, которые уже нечем удалить.
  ///
  /// Что стирается: matrix-аккаунт с `erase` (профиль, устройства, токены,
  /// выход из комнат), запись `MessengerUser`, связка `IdentityMapping`,
  /// все сессии и коды подтверждения, сама запись `EmailAccount`.
  ///
  /// Чего мы НЕ можем стереть: уже отправленные сообщения в чужих комнатах.
  /// Matrix не даёт удалить события у других участников — это свойство
  /// протокола, а не наша недоработка; отправитель после `erase` показан как
  /// «Deleted User». Об этом сказано на экране подтверждения, чтобы человек
  /// не рассчитывал на большее.
  _i3.Future<void> deleteMyAccount({
    required String sessionToken,
    required String password,
  }) => caller.callServerEndpoint<void>(
    'emailAuth',
    'deleteMyAccount',
    {
      'sessionToken': sessionToken,
      'password': password,
    },
    authenticated: false,
  );

  /// **Settings (Аккаунт)**: «выйти со всех остальных устройств» —
  /// отзывает все EmailSession аккаунта КРОМЕ текущей. Другие устройства
  /// теряют свою email-сессию → не могут переоформить messenger-сессию
  /// (на следующем refresh выпадают). Текущее устройство остаётся в
  /// сессии. Возвращает число отозванных сессий.
  ///
  /// Messenger-токены здесь не трогаем: их revoke без точного «кроме
  /// текущего» рискует разлогинить текущее устройство; они истекут на
  /// ближайшем refresh-е, который у других устройств упадёт (email-сессия
  /// отозвана).
  _i3.Future<int> signOutAllOtherDevices({required String sessionToken}) =>
      caller.callServerEndpoint<int>(
        'emailAuth',
        'signOutAllOtherDevices',
        {'sessionToken': sessionToken},
        authenticated: false,
      );

  /// **Settings (Аккаунт) → «Устройства» (issue #23)**: список активных
  /// сессий аккаунта — устройство, платформа, версия, дата первого входа
  /// и последней активности. Аутентификация — по [sessionToken] текущей
  /// сессии (как остальные settings-методы).
  ///
  /// «Активная» = не отозвана (`revokedAt == null`) И не истекла
  /// (`expiresAt > now`). Отсортированы по последней активности (свежие
  /// сверху); текущее устройство помечено `isCurrent`.
  ///
  /// Возвращает `[]` если токен неизвестен / отозван / истёк (клиент и так
  /// в этот момент разлогинивается) — без исключения, чтобы экран не падал.
  ///
  /// **Безопасность**: наружу отдаётся только `EmailSession.id` (не
  /// секрет), а не `sessionToken` других устройств.
  _i3.Future<List<_i50.DeviceSessionInfo>> listMyDevices({
    required String sessionToken,
  }) => caller.callServerEndpoint<List<_i50.DeviceSessionInfo>>(
    'emailAuth',
    'listMyDevices',
    {'sessionToken': sessionToken},
    authenticated: false,
  );

  /// **Settings (Аккаунт) → «Устройства» (issue #23)**: точечный выход —
  /// отзывает ОДНУ сессию по её `id` (из [listMyDevices]). Аутентификация —
  /// по [sessionToken] вызывающего устройства.
  ///
  /// **Ownership-гейт**: отозвать можно только сессию ТОГО ЖЕ аккаунта
  /// (сверяем `emailAccountId` цели и вызывающего). Чужая / несуществующая
  /// цель → `false`, ничего не меняем (никакого раскрытия факта
  /// существования сессии другого аккаунта).
  ///
  /// Идемпотентно: повторный вызов на уже отозванной сессии → `false`.
  /// Отозвать можно и текущую сессию (id совпадает) — по сути logout;
  /// но UI для текущего устройства использует обычный выход (чистит
  /// локальное хранилище), а точечный revoke прячет.
  _i3.Future<bool> revokeDevice({
    required String sessionToken,
    required int targetSessionId,
  }) => caller.callServerEndpoint<bool>(
    'emailAuth',
    'revokeDevice',
    {
      'sessionToken': sessionToken,
      'targetSessionId': targetSessionId,
    },
    authenticated: false,
  );

  /// **Settings (Аккаунт) → «Устройства» (issue #23) — бэкфилл device-info**:
  /// заполняет `platform` / `deviceName` / `appVersion` на СУЩЕСТВУЮЩЕЙ
  /// сессии текущего устройства. Нужно для сессий, выпущенных до 1.0.58, —
  /// device-метаданные тогда слались только при signIn/signUp, поэтому в
  /// списке «Устройства» такие строки висели без платформы/имени/версии.
  /// Клиент вызывает этот метод один раз на старте (после init рантайма),
  /// передавая уже резолвнутые значения.
  ///
  /// **Семантика бэкфилла** (не даём кривому/устаревшему клиенту затереть
  /// то, что реально пришло при входе):
  ///   * `platform` / `deviceName` — пишем ТОЛЬКО если в строке они `null`;
  ///   * `appVersion` — освежаем всегда (версия приложения могла обновиться
  ///     с момента входа; точная метка полезна для триажа).
  ///
  /// Аутентификация — по [sessionToken] (как остальные settings-методы).
  /// Идемпотентно и best-effort: неизвестный / отозванный / истёкший токен →
  /// no-op → `false` (клиент в этот момент и так разлогинивается). `true`
  /// означает, что сессия найдена и активна (сама запись могла и не
  /// измениться, если бэкфиллить нечего).
  _i3.Future<bool> updateMyDeviceInfo({
    required String sessionToken,
    _i49.DevicePlatform? platform,
    String? deviceName,
    String? appVersion,
  }) => caller.callServerEndpoint<bool>(
    'emailAuth',
    'updateMyDeviceInfo',
    {
      'sessionToken': sessionToken,
      'platform': platform,
      'deviceName': deviceName,
      'appVersion': appVersion,
    },
    authenticated: false,
  );

  /// **Verify email** — exchange a 6-digit code for `account.verified = true`.
  /// On success returns the (possibly updated) [MessengerAuthContext] —
  /// идентичный тому, что выдан signUp / signIn, чтобы client не должен
  /// был ничего перевыпускать.
  ///
  /// **Auth** — caller passes their `sessionToken` (issued by signUp).
  /// Looks up account via session → matches code by `(accountId, code,
  /// unused, unexpired)`. Reasons на failure:
  ///   * `invalid_credentials` — session token bad.
  ///   * `code_invalid` — no match.
  ///   * `code_expired` — found but past expiresAt.
  ///   * `code_already_used` — usedAt is set.
  _i3.Future<_i48.MessengerAuthContext> verifyEmail({
    required String sessionToken,
    required String code,
    required String tenantExternalKey,
    String? productExternalKey,
    String? deviceId,
  }) => caller.callServerEndpoint<_i48.MessengerAuthContext>(
    'emailAuth',
    'verifyEmail',
    {
      'sessionToken': sessionToken,
      'code': code,
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'deviceId': deviceId,
    },
    authenticated: false,
  );

  /// **Request password reset** — generates a 6-digit code, stores with
  /// purpose='reset', sends via SMTP. Anti-enumeration: ALWAYS returns
  /// void / success, regardless of whether email exists. Attackers can't
  /// distinguish "email registered" from "email unknown" through this
  /// endpoint.
  ///
  /// Rate-limit: not implemented MVP (Phase2 — 1 send per 60s per email).
  /// SMTP failures don't propagate — logged for ops.
  _i3.Future<void> requestPasswordReset({
    required String email,
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<void>(
    'emailAuth',
    'requestPasswordReset',
    {
      'email': email,
      'tenantExternalKey': tenantExternalKey,
    },
    authenticated: false,
  );

  /// **Confirm password reset** — exchange (email, code, newPassword)
  /// for a password update. On success the old password no longer
  /// works; the reset code is marked used; existing sessions remain
  /// valid (user not auto-logged-out). Phase2 may add `revokeAllSessions
  /// = true` toggle.
  ///
  /// Failure reasons (anti-enumeration unified for unknown-email):
  ///   * `invalid_credentials` — unknown email (same as "wrong code"
  ///     to prevent enumeration via timing).
  ///   * `code_invalid` / `code_expired` / `code_already_used` — known
  ///     email but bad code state.
  ///   * `password_too_short` — new password < 8 chars.
  _i3.Future<void> confirmPasswordReset({
    required String email,
    required String code,
    required String newPassword,
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<void>(
    'emailAuth',
    'confirmPasswordReset',
    {
      'email': email,
      'code': code,
      'newPassword': newPassword,
      'tenantExternalKey': tenantExternalKey,
    },
    authenticated: false,
  );

  /// **Resend verification code** — generates a NEW code (previous codes
  /// remain in DB but expire naturally) and sends it. If account is
  /// already verified, throws [EmailAuthException(reason:
  /// 'already_verified')] — client receives this as a signal to refresh
  /// its local verified state (was potentially stale at `false`).
  ///
  /// **Phase2 rate-limit**: 1 send per 60s per account.
  _i3.Future<void> resendVerification({required String sessionToken}) =>
      caller.callServerEndpoint<void>(
        'emailAuth',
        'resendVerification',
        {'sessionToken': sessionToken},
        authenticated: false,
      );

  /// **Get account verified status** — lightweight read for client to
  /// refresh local state after signIn / hydrate. Bypasses code-send
  /// flow.
  ///
  /// Throws [EmailAuthException(reason: 'invalid_credentials')] if
  /// session token is bad. Returns `true` if account.verified.
  _i3.Future<bool> getAccountVerifiedStatus({required String sessionToken}) =>
      caller.callServerEndpoint<bool>(
        'emailAuth',
        'getAccountVerifiedStatus',
        {'sessionToken': sessionToken},
        authenticated: false,
      );
}

/// **TASK58**: in-app управление интеграциями комнаты (входящие webhook-и для
/// автопоста статусов).
///
/// Гейт — админ/owner **именно этой комнаты** (self-service, НЕ глобальный
/// `BOT_ADMIN_EMAILS`): владелец группы сам заводит и обслуживает автопосты.
/// Unauthorized → [MessengerNotAuthenticatedException] (anti-enumeration).
///
/// Создание webhook-а под капотом заводит бота-подпорку
/// ([BotService.createBot]) с capability `send_messages` и добавляет его в
/// комнату — постинг идёт через существующий messenger send-path. Ротация
/// токена бота НЕ пересоздаёт (имя отправителя/история постов сохраняются).
/// {@category Endpoint}
class EndpointIncomingWebhook extends _i2.EndpointRef {
  EndpointIncomingWebhook(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'incomingWebhook';

  /// Список интеграций комнаты (вкладка «Интеграции»).
  _i3.Future<List<_i51.IncomingWebhook>> listWebhooks({required int roomId}) =>
      caller.callServerEndpoint<List<_i51.IncomingWebhook>>(
        'incomingWebhook',
        'listWebhooks',
        {'roomId': roomId},
      );

  /// Создать автопост-webhook: заводит бота-подпорку, добавляет в комнату,
  /// генерит токен. Возвращает webhook + публичный токен (показать один раз).
  _i3.Future<_i52.IncomingWebhookCreated> createWebhook({
    required int roomId,
    required String name,
  }) => caller.callServerEndpoint<_i52.IncomingWebhookCreated>(
    'incomingWebhook',
    'createWebhook',
    {
      'roomId': roomId,
      'name': name,
    },
  );

  /// Ротация токена: новый публичный токен, тот же бот-подпорка (имя/история
  /// постов сохраняются). Старый токен немедленно перестаёт резолвиться.
  _i3.Future<_i52.IncomingWebhookCreated> rotateToken({required int id}) =>
      caller.callServerEndpoint<_i52.IncomingWebhookCreated>(
        'incomingWebhook',
        'rotateToken',
        {'id': id},
      );

  /// Вкл/выкл webhook без удаления.
  _i3.Future<_i51.IncomingWebhook> setEnabled({
    required int id,
    required bool enabled,
  }) => caller.callServerEndpoint<_i51.IncomingWebhook>(
    'incomingWebhook',
    'setEnabled',
    {
      'id': id,
      'enabled': enabled,
    },
  );

  /// Удалить webhook (idempotent). Гасит бота-подпорку (kill-switch).
  _i3.Future<void> deleteWebhook({required int id}) =>
      caller.callServerEndpoint<void>(
        'incomingWebhook',
        'deleteWebhook',
        {'id': id},
      );

  /// Тестовый пост — платформа сама шлёт пример статус-карточки в комнату
  /// (кнопка «Тестовый пост» в UI, проверка рендера без внешнего процесса).
  _i3.Future<void> testPost({required int id}) =>
      caller.callServerEndpoint<void>(
        'incomingWebhook',
        'testPost',
        {'id': id},
      );
}

/// S2S only: вызывает сервер продукта по секрету tenant-а. Сессия
/// мессенджера здесь никогда не источник прав. Сервисы подключаются в
/// server.dart по env MANAGED_ROOMS_ENABLED; без него — RoomUnavailable.
/// {@category Endpoint}
class EndpointManagedRoom extends _i2.EndpointRef {
  EndpointManagedRoom(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'managedRoom';

  /// Product-server attestation. The caller receives only the binding needed
  /// to verify Forward provenance, never the event body or room membership.
  _i3.Future<_i53.SupportEventAttestation> attestSupportEvent({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required int roomId,
    required String messageEventId,
  }) => caller.callServerEndpoint<_i53.SupportEventAttestation>(
    'managedRoom',
    'attestSupportEvent',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'roomId': roomId,
      'messageEventId': messageEventId,
    },
    authenticated: false,
  );

  _i3.Future<_i54.ManagedRoomResult> replace({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String roomKind,
    required String stableKey,
    required String displayName,
    required int sourceRevision,
    required String idempotencyKey,
    required List<_i55.ManagedRoomMember> members,
    required bool revoked,
  }) => caller.callServerEndpoint<_i54.ManagedRoomResult>(
    'managedRoom',
    'replace',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'roomKind': roomKind,
      'stableKey': stableKey,
      'displayName': displayName,
      'sourceRevision': sourceRevision,
      'idempotencyKey': idempotencyKey,
      'members': members,
      'revoked': revoked,
    },
    authenticated: false,
  );

  /// Создать (или вернуть уже созданную) ветку обращения в managed-комнате
  /// пары. Повтор с тем же [idempotencyKey] и содержимым — те же ID; с
  /// другим содержимым или второй ключ для того же [feedbackId] — 409
  /// ([ManagedRequestConflictException]). `pending` — повторить запрос.
  _i3.Future<_i56.FeedbackThreadResult> ensureFeedbackThread({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String roomKind,
    required String stableKey,
    required String feedbackId,
    required String idempotencyKey,
    required String title,
    required String statusText,
    required List<_i57.FeedbackCardField> fields,
    String? linkUrl,
    String? linkLabel,
    required String body,
  }) => caller.callServerEndpoint<_i56.FeedbackThreadResult>(
    'managedRoom',
    'ensureFeedbackThread',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'roomKind': roomKind,
      'stableKey': stableKey,
      'feedbackId': feedbackId,
      'idempotencyKey': idempotencyKey,
      'title': title,
      'statusText': statusText,
      'fields': fields,
      'linkUrl': linkUrl,
      'linkLabel': linkLabel,
      'body': body,
    },
    authenticated: false,
  );

  /// Системное сообщение о смене статуса в ветку обращения. Идемпотентно
  /// по [transitionId]; реальный повторный переход — новый transitionId.
  _i3.Future<_i58.FeedbackStatusEventResult> appendFeedbackStatusEvent({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String roomKind,
    required String stableKey,
    required String feedbackId,
    required String transitionId,
    required String fromStatus,
    required String toStatus,
    String? text,
  }) => caller.callServerEndpoint<_i58.FeedbackStatusEventResult>(
    'managedRoom',
    'appendFeedbackStatusEvent',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'roomKind': roomKind,
      'stableKey': stableKey,
      'feedbackId': feedbackId,
      'transitionId': transitionId,
      'fromStatus': fromStatus,
      'toStatus': toStatus,
      'text': text,
    },
    authenticated: false,
  );

  /// **#5567**: выдать представителю организатора доступ к ОДНОМУ обращению
  /// (треду support-комнаты) без членства в комнате. Продукт уже проверил
  /// полномочия сотрудника. Повтор — та же выдача; тот же ключ с другим
  /// смыслом — 409; корень не является корнем треда комнаты — 400.
  /// [expiresAt] (необязательно) — срок выдачи на стороне Connect: после него
  /// чтение/ответ/вложения отказывают, повтор того же ключа — 409
  /// `grant_expired`; срок в прошлом — 400 `expiresAt`.
  _i3.Future<_i133.SupportThreadGrantReceipt> grantSupportThread({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required int roomId,
    required String threadRootEventId,
    required String appealId,
    required String granteeExternalUserId,
    required String granteeDisplayName,
    required String organizerExternalId,
    required String organizerName,
    required String idempotencyKey,
    DateTime? expiresAt,
  }) => caller.callServerEndpoint<_i133.SupportThreadGrantReceipt>(
    'managedRoom',
    'grantSupportThread',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'roomId': roomId,
      'threadRootEventId': threadRootEventId,
      'appealId': appealId,
      'granteeExternalUserId': granteeExternalUserId,
      'granteeDisplayName': granteeDisplayName,
      'organizerExternalId': organizerExternalId,
      'organizerName': organizerName,
      'idempotencyKey': idempotencyKey,
      'expiresAt': expiresAt,
    },
    authenticated: false,
  );

  /// **#5567**: отозвать доступ (роль снята, обращение закрыто). Повторный
  /// отзыв — false, не ошибка.
  ///
  /// Необязательные [idempotencyKeys] (+ привязка [roomId] /
  /// [threadRootEventId]) — ключи отзываемых выдач: Connect записывает их
  /// отозванными, и выдача с таким ключом, дошедшая позже отзыва, получает
  /// 409 `grant_revoked`. Без них — прежнее поведение.
  _i3.Future<bool> revokeSupportThread({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String appealId,
    required String granteeExternalUserId,
    List<String>? idempotencyKeys,
    int? roomId,
    String? threadRootEventId,
  }) => caller.callServerEndpoint<bool>(
    'managedRoom',
    'revokeSupportThread',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'appealId': appealId,
      'granteeExternalUserId': granteeExternalUserId,
      'idempotencyKeys': idempotencyKeys,
      'roomId': roomId,
      'threadRootEventId': threadRootEventId,
    },
    authenticated: false,
  );
}

/// Главный endpoint клиентского SDK. На TASK05 содержит только
/// [session]; в TASK13+ обрастает room/message/push методами.
/// {@category Endpoint}
class EndpointMessenger extends _i2.EndpointRef {
  EndpointMessenger(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'messenger';

  /// Создаёт серверную сессию по `MessengerAuthContext`.
  ///
  /// Шаги (см. TASK05):
  ///   1. Найти tenant по externalKey.
  ///   2. Опционально найти product.
  ///   3. Получить адаптер из [AuthAdapterRegistry].
  ///   4. Вычислить identityProviderKey.
  ///   5. Вызвать adapter.verify().
  ///   6. Получить или создать MessengerUser
  ///      (TASK06 заменит на `IdentityMappingService.getOrCreate`).
  ///   7. Сгенерировать sessionToken и вернуть [MessengerSession].
  ///
  /// Negative-сценарии — Serverpod-сериализуемые типизированные
  /// исключения ([TenantNotFoundException], [ProductNotFoundException],
  /// [AdapterNotConfiguredException], [InvalidTokenException]). Эти
  /// классы codegen-ятся и в server-, и в client-пакете, так что SDK
  /// разбирает их по типу, а не по строке `message`.
  ///
  /// **[unauthenticatedClientCall]**: первый вход — ещё нет
  /// `sessionToken`-а. Без этой аннотации `MutexRefresherClientAuthKeyProvider`
  /// на клиенте триггерит `refreshAuthKey` перед каждым запросом, что
  /// рекурсивно зовёт сюда же → deadlock. См. doc у
  /// `RefresherClientAuthKeyProvider` в `serverpod_client`.
  _i3.Future<_i59.MessengerSession> session(_i48.MessengerAuthContext ctx) =>
      caller.callServerEndpoint<_i59.MessengerSession>(
        'messenger',
        'session',
        {'ctx': ctx},
        authenticated: false,
      );

  /// Refresh сессии: принимает тот же `MessengerAuthContext`, что был
  /// отдан в `session()`, проверяет его адаптером, выдаёт **новый**
  /// `sessionToken` для того же `messengerUserId`. [previousToken] —
  /// токен, который клиент этим вызовом заменяет; он и отзывается.
  ///
  /// Семантика: повторный вход того же external user-а под идентичным
  /// контекстом → тот же `messengerUserId`. Это критично для invariant-а
  /// «один external user = одна messenger-личность» (см. TASK04, §6 ТЗ).
  ///
  /// **Почему отзываем ИМЕННО [previousToken], а не все токены юзера.**
  /// Раньше refresh отзывал все неотозванные токены `messengerUserId` —
  /// исходя из «один пользователь = одна сессия». Для мультидевайса это
  /// смертельно: телефон рефрешится → убивает токен десктопа → десктоп
  /// ловит 401 → рефрешится → убивает телефон → бесконечная петля. Замер
  /// прода 2026-07-16: у одного юзера **106 токенов за час**, медианное
  /// время жизни токена **30 секунд** вместо 24 часов; 95% всех RPC падали
  /// с `MessengerNotAuthenticatedException`. Побочно это ломало звонки
  /// (`getTurnCredentials` не проходил → клиент молча уходил на STUN-only
  /// без relay) и сохранение визитки.
  ///
  /// [previousToken] == null → **не отзываем ничего**. Это намеренно:
  /// уже выложенные клиенты параметр не шлют, и для них петля прекращается
  /// сразу после деплоя сервера, без обновления приложений. Старый токен у
  /// них просто доживёт до `expiresAt`.
  ///
  /// Гард `messengerUserId` обязателен: метод [unauthenticatedClientCall],
  /// поэтому без него любой мог бы отозвать ЧУЖОЙ токен, передав его сюда.
  /// С гардом отзыв возможен только в пределах юзера, которым вызывающий
  /// только что аутентифицировался.
  ///
  /// **[unauthenticatedClientCall]**: аналогично [session], нужно чтобы
  /// клиентский mutex-refresher не зацикливал refresh → authHeader → refresh.
  _i3.Future<_i59.MessengerSession> refresh(
    _i48.MessengerAuthContext ctx, {
    String? previousToken,
  }) => caller.callServerEndpoint<_i59.MessengerSession>(
    'messenger',
    'refresh',
    {
      'ctx': ctx,
      'previousToken': previousToken,
    },
    authenticated: false,
  );

  /// Отозвать sessionToken (logout). Идемпотентно — повторный вызов с уже
  /// отозванным токеном это no-op.
  ///
  /// `sessionToken` принимаем параметром (не из authenticated session),
  /// чтобы revoke работал даже когда серверная сессия уже не доверяет
  /// токену по какой-то причине (истёк / уже однажды revoke-нут / просто
  /// «dead session» на стороне SDK после crash-а).
  ///
  /// **Design choice (см. ревью c9c7856 #3):** revoke намеренно НЕ
  /// проверяет, что caller владелец токена. Угадать 32-байтный
  /// random-токен невозможно (2^256), а ограничение «только authenticated
  /// owner может revoke» сделало бы dead-session cleanup невозможным.
  /// Если токен утёк через лог — это отдельная проблема (TASK24
  /// hashing-at-rest); известный утёкший токен владелец отзывает этим же
  /// `revoke`, а при утечке неизвестного объёма («не знаю, что утекло»)
  /// — [revokeAllTokens], который убивает ВСЕ живые токены юзера разом.
  /// (`refresh` с 2026-07-16 отзывает ровно `previousToken` и для
  /// leak-mitigation больше не годится.)
  _i3.Future<void> revoke({required String sessionToken}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'revoke',
        {'sessionToken': sessionToken},
      );

  /// Incident response «токен утёк, убить всё»: отзывает ВСЕ неотозванные
  /// [MessengerSessionToken] текущего аутентифицированного юзера — на всех
  /// устройствах, ВКЛЮЧАЯ токен, которым сделан этот вызов. После вызова
  /// клиент обязан пройти `session()` заново; это осознанно.
  ///
  /// Появился взамен старой семантики `refresh` («отозвать все токены
  /// юзера»), которую 3c9d78e сузил до одного `previousToken` ради
  /// мультидевайса — иначе у владельца не осталось бы способа
  /// компенсировать утечку одним вызовом.
  ///
  /// В отличие от [revoke], метод НЕ [unauthenticatedClientCall]:
  /// `messengerUserId` берётся из аутентифицированной сессии
  /// ([requireMessengerUserId]), параметром не принимается — иначе любой
  /// мог бы разлогинить чужого юзера, зная только его id.
  _i3.Future<void> revokeAllTokens() => caller.callServerEndpoint<void>(
    'messenger',
    'revokeAllTokens',
    {},
  );

  /// Отправить сообщение в комнату от лица текущего authenticated юзера.
  ///
  /// `attachment` (TASK19) — опциональная media-ссылка из предшествующего
  /// `uploadAttachment`. Если задана, server переопределяет `msgtype`
  /// на `m.image`/`m.video`/`m.file` per `attachment.mimeType` и кладёт
  /// `info` block в Matrix content (mxc url, dimensions, size).
  _i3.Future<_i30.MessengerMessage> sendMessage({
    required int roomId,
    required String body,
    required String msgType,
    String? clientTxnId,
    String? threadId,
    String? replyToMatrixEventId,
    _i60.AttachmentRef? attachment,
    List<int>? mentionedMessengerUserIds,
    String? albumId,
    String? forwardedFromName,
    int? forwardedFromMessengerUserId,
    int? forwardedFromRoomId,
    String? forwardedFromEventId,
    int? sharedContactMessengerUserId,
    int? stickerId,
    List<int>? sharedContactListMessengerUserIds,
    String? sharedContactListLabel,
    String? supportAudienceEventId,
  }) => caller.callServerEndpoint<_i30.MessengerMessage>(
    'messenger',
    'sendMessage',
    {
      'roomId': roomId,
      'body': body,
      'msgType': msgType,
      'clientTxnId': clientTxnId,
      'threadId': threadId,
      'replyToMatrixEventId': replyToMatrixEventId,
      'attachment': attachment,
      'mentionedMessengerUserIds': mentionedMessengerUserIds,
      'albumId': albumId,
      'forwardedFromName': forwardedFromName,
      'forwardedFromMessengerUserId': forwardedFromMessengerUserId,
      'forwardedFromRoomId': forwardedFromRoomId,
      'forwardedFromEventId': forwardedFromEventId,
      'sharedContactMessengerUserId': sharedContactMessengerUserId,
      'stickerId': stickerId,
      'sharedContactListMessengerUserIds': sharedContactListMessengerUserIds,
      'sharedContactListLabel': sharedContactListLabel,
      'supportAudienceEventId': supportAudienceEventId,
    },
  );

  /// **TASK38**: создать задачу во внешнем таск-трекере из сообщения.
  /// Caller должен быть членом комнаты. Сервер резолвит per-tenant
  /// integration-конфиг, POST-ит сообщение (HMAC-подписано) на integration
  /// URL, пишет [TaskLink] и best-effort постит confirmation через
  /// `@nsg-system`. Нет enabled-конфига →
  /// [TaskIntegrationNotConfiguredException].
  _i3.Future<_i61.TaskLink> createTaskFromMessage({
    required int roomId,
    required String matrixEventId,
    required String body,
  }) => caller.callServerEndpoint<_i61.TaskLink>(
    'messenger',
    'createTaskFromMessage',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
      'body': body,
    },
  );

  /// **TASK85**: зарегистрировать УЖЕ созданный (ботом-агентом через `gh`)
  /// GitHub issue как задачу. НЕ создаёт issue и НЕ постит системное
  /// сообщение — якорем треда служит сообщение бота «завёл заявку #N»
  /// ([matrixEventId]). Пишет [TaskLink] + связывает `Ticket` с issue
  /// (`externalTaskUrl`) + ставит корень треда, оживляя значок (TASK83),
  /// статус в «Мои обращения» и тред (TASK82) для бот-флоу.
  ///
  /// Authz как у [createTaskFromMessage]: в support-комнате — оператор/бот
  /// (не заявитель). Идемпотентно: повтор (ретрай бота) не плодит связей.
  /// [kind]/[title] — черновик issue от бота (справочные, см. сервис).
  _i3.Future<_i61.TaskLink> linkExistingTask({
    required int roomId,
    required String matrixEventId,
    required String issueUrl,
    String? kind,
    String? title,
  }) => caller.callServerEndpoint<_i61.TaskLink>(
    'messenger',
    'linkExistingTask',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
      'issueUrl': issueUrl,
      'kind': kind,
      'title': title,
    },
  );

  /// **TASK89**: резолв задачи по корню треда. Бот получает `threadRootEventId`
  /// в webhook (payload реплики-в-треде, см. `buildMessageCreatedWebhookPayload`)
  /// и по нему узнаёт связанный тикет/issue — чтобы вести тред с контекстом
  /// именно этой заявки и зеркалить обмен в GitHub своим токеном (серверный
  /// мост выведен, см. `sendMessage`). Возвращает [Ticket] или `null` (тред не
  /// про задачу ЭТОЙ комнаты). Authz: caller обязан быть членом комнаты —
  /// anti-enumeration, чужие тред-корни не пробиваются (null, не исключение).
  _i3.Future<_i62.Ticket?> taskByThreadRoot({
    required int roomId,
    required String threadRootEventId,
  }) => caller.callServerEndpoint<_i62.Ticket?>(
    'messenger',
    'taskByThreadRoot',
    {
      'roomId': roomId,
      'threadRootEventId': threadRootEventId,
    },
  );

  /// **TASK38 UI-gating**: доступна ли task-интеграция для комнаты —
  /// показывать ли клиенту пункт «Создать задачу». Caller-член комнаты;
  /// `false` если нет enabled-конфига (а не исключение — это hot-path UI).
  _i3.Future<bool> isTaskIntegrationAvailable({required int roomId}) =>
      caller.callServerEndpoint<bool>(
        'messenger',
        'isTaskIntegrationAvailable',
        {'roomId': roomId},
      );

  /// **TASK37**: edit own message — Matrix `m.replace`. Authorization
  /// own-only (Q2): server compares `event.sender ==
  /// caller.matrixUserId`. Anti-enumeration через
  /// [MessageNotEditableException] (single shape для not-found AND
  /// not-owned).
  ///
  /// `newBody` empty/whitespace → `ArgumentError`. Edit deleted →
  /// [MessageDeletedException]. Msgtype preserved (Q2 invariant —
  /// `m.image` остаётся `m.image`, edit меняет только body/caption).
  _i3.Future<_i30.MessengerMessage> editMessage({
    required int roomId,
    required String matrixEventId,
    required String newBody,
    List<int>? mentionedMessengerUserIds,
  }) => caller.callServerEndpoint<_i30.MessengerMessage>(
    'messenger',
    'editMessage',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
      'newBody': newBody,
      'mentionedMessengerUserIds': mentionedMessengerUserIds,
    },
  );

  /// **TASK37**: delete own message — Matrix `m.room.redaction`.
  /// Idempotent: redact already-redacted → success. Authorization
  /// own-only (Q2). Cross-user delete (admin/moderation) — TASK29.
  _i3.Future<void> deleteMessage({
    required int roomId,
    required String matrixEventId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'deleteMessage',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
    },
  );

  /// **B9 typing indicator**: уведомить других участников комнаты что
  /// текущий пользователь печатает (`typing=true`) или перестал
  /// (`typing=false`).
  ///
  /// Matrix `m.typing` EDU авто-гасится через 30s если повторный
  /// `typing=true` не пришёл, поэтому клиент шлёт:
  ///   * первый keystroke → `sendTyping(true)`;
  ///   * каждые ~10-20s пока пользователь печатает (renew);
  ///   * после ~5s без новых keystrokes ИЛИ после `sendMessage` →
  ///     `sendTyping(false)` (explicit cancel, не ждём timeout).
  ///
  /// Errors не propagate — typing best-effort.
  _i3.Future<void> sendTyping({
    required int roomId,
    required bool typing,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'sendTyping',
    {
      'roomId': roomId,
      'typing': typing,
    },
  );

  /// **Emoji reactions**: поставить реакцию `key` (emoji) на сообщение
  /// `targetEventId`. Возвращает matrixEventId самого `m.reaction`
  /// event-а — SDK хранит его для toggle-off (`removeReaction`).
  _i3.Future<String> sendReaction({
    required int roomId,
    required String targetEventId,
    required String key,
  }) => caller.callServerEndpoint<String>(
    'messenger',
    'sendReaction',
    {
      'roomId': roomId,
      'targetEventId': targetEventId,
      'key': key,
    },
  );

  /// **Emoji reactions**: снять свою реакцию через redaction
  /// reaction-event-а `reactionEventId`. Idempotent.
  _i3.Future<void> removeReaction({
    required int roomId,
    required String reactionEventId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'removeReaction',
    {
      'roomId': roomId,
      'reactionEventId': reactionEventId,
    },
  );

  /// **TASK77 итер.1**: бот объявляет СВОИ slash-команды СВОИМ токеном —
  /// самообслуживание, аналог Telegram `setMyCommands`. Идемпотентно:
  /// полная замена списка (пустой список стирает реестр).
  ///
  /// **Авторизация — bot-идентичность, а не capability.** Метод правит
  /// собственную запись caller-а, поэтому гейт — «caller вообще бот»
  /// ([BotService.botFor] != null), и никакой отдельной capability не
  /// требуется: бот с `read_only` тоже вправе рассказать о себе. Отказ
  /// человеку — [MessengerNotAuthenticatedException] (зеркало
  /// `MyBotsEndpoint`, где боту отказывают в «Моих ботах» тем же
  /// исключением: «этот метод не для таких, как ты»). Дизейбленного бота
  /// (`enabled=false`) тоже пускаем — его команды всё равно не попадут в
  /// [listRoomBotCommands], а запретить ему привести реестр в порядок
  /// перед включением смысла нет.
  ///
  /// Валидация ([BotService.parseAndValidateCommands]) — до записи:
  /// мусорное имя/описание отклоняется [InvalidBotCommandsException]
  /// (serializable → `400` с `reason`+`detail`; раньше был `ArgumentError`,
  /// а он уходил наружу голым `500`), реестр не портится. Смена списка
  /// пишется в `BotAuditEvent` (`commands_set`).
  _i3.Future<List<_i63.BotCommand>> setMyCommands({
    required List<_i63.BotCommand> commands,
  }) => caller.callServerEndpoint<List<_i63.BotCommand>>(
    'messenger',
    'setMyCommands',
    {'commands': commands},
  );

  /// **issue #131**: бот спрашивает СВОИМ токеном, доходят ли до него
  /// события.
  ///
  /// Ради этого метод и появился: 11.08 канал поддержки молчал сутки, и
  /// снаружи это было неотличимо от исправности — процесс жил, порт слушал,
  /// туннель стоял. Единственный сломанный признак лежал в колонке БД,
  /// куда никто не смотрит.
  ///
  /// Гейт — bot-идентичность caller-а, как у [setMyCommands]: спрашивают о
  /// себе. Платформенных админ-кред для этого не нужно, и это главное —
  /// сторож живёт на рабочей машине, класть туда ключи от всей платформы
  /// нельзя.
  ///
  /// Отдаёт счётчики и вердикт, но ни url, ни секретов, ни идентификаторов
  /// подписок: «здоровье» не повод отдавать на клиентскую машину устройство
  /// чужой доставки. Область ответа — в самом ответе (`scope`), см.
  /// [ChannelHealthService.forBot].
  _i3.Future<_i64.BotChannelHealth> myChannelHealth() =>
      caller.callServerEndpoint<_i64.BotChannelHealth>(
        'messenger',
        'myChannelHealth',
        {},
      );

  /// **TASK77 итер.3**: бот описывает СЕБЯ своим токеном — симметрично
  /// [setMyCommands] (аналог Telegram `setMyDescription`). Это тот текст,
  /// который человек читает в каталоге ботов и в карточке бота, решая,
  /// пускать ли программу в свою группу; писать его должен автор программы
  /// из её же кода, а не владелец руками в UI.
  ///
  /// Гейт — bot-идентичность caller-а (правит собственную запись), никакой
  /// отдельной capability. Пустая строка стирает описание. Возвращает
  /// нормализованное значение (`null` = описания нет).
  _i3.Future<String?> setMyDescription({required String description}) =>
      caller.callServerEndpoint<String?>(
        'messenger',
        'setMyDescription',
        {'description': description},
      );

  /// **TASK77 итер.1**: команды всех ботов КОНКРЕТНОЙ комнаты — источник
  /// данных для «/»-typeahead в композере. Зовётся один раз при открытии
  /// чата, поэтому батчем и дёшево: два SELECT-а (memberships → bots), без
  /// обращения к Matrix.
  ///
  /// Гейт — членство caller-а в комнате, как у остальных room-scoped RPC.
  /// Не участник / нет комнаты → **пустой список**, а не исключение: это
  /// hot-path UI-подсказки (тот же выбор, что у
  /// [isTaskIntegrationAvailable]), и одинаковый ответ для «не участник» и
  /// «в комнате нет ботов с командами» заодно закрывает enumeration —
  /// перебором roomId нельзя выяснить ни существование комнаты, ни состав
  /// её ботов.
  ///
  /// Боты выключенные и без объявленных команд не возвращаются (см.
  /// [BotService.listRoomBotCommands]).
  _i3.Future<List<_i65.RoomBotCommands>> listRoomBotCommands({
    required int roomId,
  }) => caller.callServerEndpoint<List<_i65.RoomBotCommands>>(
    'messenger',
    'listRoomBotCommands',
    {'roomId': roomId},
  );

  /// **Issue #35**: закрепить сообщение [matrixEventId] в комнате. Idempotent.
  /// Возвращает новый полный список закреплённых matrixEventId (oldest-first)
  /// — SDK сразу обновляет плашку без отдельного `listPinnedMessages`.
  ///
  /// Права ([PinService] / [PinPolicy]): в direct-чате — любой участник; в
  /// группах/командах — только admin/owner. Иначе [InsufficientPowerException].
  /// Не-участник / несуществующая комната — [RoomUnavailableException].
  ///
  /// Realtime: после успешного PUT Matrix `/sync` доставит
  /// `m.room.pinned_events` остальным участникам —
  /// `MatrixSyncDispatcher._processPinnedEvents` эмитит
  /// `pinnedMessagesChanged` в их `userEventStream`.
  _i3.Future<List<String>> pinMessage({
    required int roomId,
    required String matrixEventId,
  }) => caller.callServerEndpoint<List<String>>(
    'messenger',
    'pinMessage',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
    },
  );

  /// **Issue #35**: снять закрепление сообщения [matrixEventId]. Idempotent.
  /// Возвращает новый список закреплённых id. Права — те же, что у [pinMessage].
  _i3.Future<List<String>> unpinMessage({
    required int roomId,
    required String matrixEventId,
  }) => caller.callServerEndpoint<List<String>>(
    'messenger',
    'unpinMessage',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
    },
  );

  /// **Issue #35**: список закреплённых сообщений комнаты как
  /// [MessengerMessage]-DTO (для плашки закреплённых). Доступно любому
  /// участнику. Порядок — oldest-first (как в `m.room.pinned_events`).
  /// Пустой список — если ничего не закреплено.
  _i3.Future<List<_i30.MessengerMessage>> listPinnedMessages({
    required int roomId,
  }) => caller.callServerEndpoint<List<_i30.MessengerMessage>>(
    'messenger',
    'listPinnedMessages',
    {'roomId': roomId},
  );

  /// **TASK46**: отправить `m.call.*` событие сигналинга в direct-комнату
  /// от лица текущего юзера (server-proxy — SDK не имеет Matrix-токена).
  ///
  /// Server собирает Matrix VoIP content (MSC2746) по [eventType]:
  ///   * `invite`       → `m.call.invite`       (SDP offer в [sdp] + lifetime)
  ///   * `answer`       → `m.call.answer`       (SDP answer в [sdp])
  ///   * `candidates`   → `m.call.candidates`   (trickle ICE в [candidates])
  ///   * `hangup`       → `m.call.hangup`       (причина в [hangupReason])
  ///   * `selectAnswer` → `m.call.select_answer`([selectedPartyId], glare)
  ///   * `reject`       → `m.call.reject`
  ///   * `negotiate`    → `m.call.negotiate`    (ICE restart / renegotiation:
  ///                       [sdp] + [sdpType]=`offer`/`answer` в `description`)
  ///
  /// [callId] группирует все события одного звонка (UUID от caller-а),
  /// [partyId] — идентификатор устройства-участника (multi-device).
  ///
  /// Второе устройство получает событие через `userEventStream`
  /// (dispatcher мапит Matrix `m.call.*` → `MessengerEvent(call*)`).
  ///
  /// Валидация: caller — участник direct 1:1 комнаты (иначе StateError /
  /// ArgumentError). Rate-limit: 30 call-событий/10с на юзера
  /// ([callEventRateLimiter]) — trickle ICE может быть частым, но не
  /// безлимитным. Превышение → [RateLimitExceededException].
  _i3.Future<void> sendCallEvent({
    required int roomId,
    required _i66.CallEventType eventType,
    required String callId,
    required String partyId,
    String? sdp,
    List<_i67.CallIceCandidate>? candidates,
    String? hangupReason,
    String? selectedPartyId,
    String? sdpType,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'sendCallEvent',
    {
      'roomId': roomId,
      'eventType': eventType,
      'callId': callId,
      'partyId': partyId,
      'sdp': sdp,
      'candidates': candidates,
      'hangupReason': hangupReason,
      'selectedPartyId': selectedPartyId,
      'sdpType': sdpType,
    },
  );

  /// **TASK46**: выдать эфемерные TURN/STUN креды для WebRTC ICE (см.
  /// TASK46 §2.1). Клиент кладёт результат в `RTCConfiguration.iceServers`
  /// перед созданием `RTCPeerConnection`, обновляет перед истечением
  /// `ttlSeconds`.
  ///
  /// Схема coturn `use-auth-secret`: username=`<expiry>:<userId>`,
  /// credential=base64(HMAC-SHA1(secret, username)). Требует авторизации.
  ///
  /// Если TURN не сконфигурирован (нет env `TURN_URLS` /
  /// `turnStaticAuthSecret`) — возвращает `urls:[]` (фича выключена, клиент
  /// использует только публичные STUN). Не бросает — feature-toggle, не
  /// ошибка конфигурации.
  _i3.Future<_i68.TurnCredentials> getTurnCredentials() =>
      caller.callServerEndpoint<_i68.TurnCredentials>(
        'messenger',
        'getTurnCredentials',
        {},
      );

  /// **TASK46 (звонки в фоне)**: дотянуть pending `callInvite` по [callId].
  ///
  /// Нужно клиенту, разбуженному push-ом на входящий звонок из УБИТОГО
  /// состояния: сервер уже consumed live `m.call.invite` (чтобы послать
  /// push) до того, как клиент успел подписаться на realtime-стрим, —
  /// поэтому invite (с SDP-offer) надо дотянуть отдельно. Клиент кормит
  /// результат в `CallController.ingestFetchedInvite` → звонок звонит и
  /// может быть принят.
  ///
  /// Источник — global-кэш `pendingcall:<me>:<callId>` (кладёт
  /// `MatrixSyncDispatcher._processCallEvent` на callInvite, TTL ~65с =
  /// invite-lifetime). Возвращает `null`, если звонок завершён/истёк.
  /// Скоуп по текущему пользователю — чужой SDP не отдаём.
  _i3.Future<_i69.MessengerEvent?> fetchCallInvite({required String callId}) =>
      caller.callServerEndpoint<_i69.MessengerEvent?>(
        'messenger',
        'fetchCallInvite',
        {'callId': callId},
      );

  /// **TASK46 (история звонков)**: список звонков текущего пользователя
  /// (он мог быть и звонящим, и принимающим), новейшие первыми. Клиент
  /// рисует их во вкладке «Звонки»: направление/пропущенный выводит
  /// per-viewer (viewer==caller → исходящий), имя собеседника резолвит
  /// по `roomId`. [limit] капается в диапазон 1..200.
  _i3.Future<List<_i70.CallHistoryEntry>> listCallHistory({
    required int limit,
  }) => caller.callServerEndpoint<List<_i70.CallHistoryEntry>>(
    'messenger',
    'listCallHistory',
    {'limit': limit},
  );

  /// **TASK51**: войти в конференцию комнаты (создав её, если активной
  /// нет). Возвращает актуальный состав — SDK строит pairwise 1:1-сессии
  /// (TASK46-сигналинг, свой callId на пару) с каждым участником из
  /// `members`; сам сигналинг остаётся `sendCallEvent` как есть.
  ///
  /// [partyId] — тот же per-device uuid, что в pairwise-сигналинге:
  /// по паре (messengerUserId, partyId) остальные адресуют сессии.
  ///
  /// **Контракт keepalive**: повторный join идемпотентен и продлевает
  /// `lastSeenAt`; SDK ОБЯЗАН перевызывать joinConference не реже, чем
  /// раз в половину TTL (default TTL 90с → интервал 30с рекомендован) —
  /// иначе участник будет зачищен как «призрак» (краш-семантика).
  ///
  /// Отказы: [RoomUnavailableException] (нет комнаты / не участник —
  /// единый вид, anti-enumeration), [ConferenceFullException] (серверный
  /// лимит mesh, §3A.5), [RateLimitExceededException].
  _i3.Future<_i71.ConferenceState> joinConference({
    required int roomId,
    required String partyId,
  }) => caller.callServerEndpoint<_i71.ConferenceState>(
    'messenger',
    'joinConference',
    {
      'roomId': roomId,
      'partyId': partyId,
    },
  );

  /// **TASK51**: штатный выход из конференции комнаты. Идемпотентно
  /// (не в конференции / конференции нет → no-op). Последний вышедший
  /// убивает конференцию. Остальным доезжает `conferenceUpdated` — они
  /// сносят pairwise-сессии с ушедшим (плюс он сам шлёт им hangup по
  /// парам, это дублирующая страховка).
  _i3.Future<void> leaveConference({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'leaveConference',
        {'roomId': roomId},
      );

  /// **TASK51**: актуальный состав активной конференции комнаты или
  /// `null`, если её нет. Поздний участник (и просто открывший комнату)
  /// получает состав одним запросом — для бейджа «идёт конференция,
  /// N человек» и решения войти. [RoomUnavailableException] — не участник.
  _i3.Future<_i71.ConferenceState?> getConference({required int roomId}) =>
      caller.callServerEndpoint<_i71.ConferenceState?>(
        'messenger',
        'getConference',
        {'roomId': roomId},
      );

  /// **TASK80 итерация 1**: захватить роль докладчика (демонстрация
  /// экрана) в конференции комнаты. Возвращает снапшот состава с
  /// заполненными `screenSharing*` — SDK по нему добавляет видео-трек
  /// во ВСЕ свои pairwise-сессии и переустанавливает их через
  /// `m.call.negotiate` (TASK46).
  ///
  /// **Арбитраж «один докладчик» — здесь, а не в SDK**: два
  /// одновременных нажатия «Показать экран» при клиентском арбитраже
  /// дали бы два параллельных потока (оба прочитали пустой ростер);
  /// unique-индекс `conference_screen_shares.conferenceId` режет гонку
  /// атомарно, loser получает [ScreenShareBusyException] с id текущего
  /// докладчика («сейчас показывает X»).
  ///
  /// Идемпотентно для своего показа (реконнект). [partyId] обязан
  /// совпадать с тем, которым caller состоит в конференции.
  _i3.Future<_i71.ConferenceState> startScreenShare({
    required int roomId,
    required String partyId,
  }) => caller.callServerEndpoint<_i71.ConferenceState>(
    'messenger',
    'startScreenShare',
    {
      'roomId': roomId,
      'partyId': partyId,
    },
  );

  /// **TASK80 итерация 1**: остановить СВОЙ показ экрана. Идемпотентно
  /// (показа нет / показывает другой — no-op). Остальным доезжает
  /// `conferenceUpdated` с пустым `conferenceScreenSharing*` — они
  /// возвращают UI в сетку участников.
  _i3.Future<void> stopScreenShare({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'stopScreenShare',
        {'roomId': roomId},
      );

  /// **Reactions history (phase 2)**: для списка message `eventIds`
  /// возвращает существующие реакции как `reactionChanged`-add
  /// `MessengerEvent`-ы (тот же shape что realtime). SDK скармливает их
  /// в aggregation-путь после `listMessages`, чтобы реакции были видны
  /// сразу при открытии чата. Пустой `eventIds` → пустой list.
  _i3.Future<List<_i69.MessengerEvent>> listReactions({
    required int roomId,
    required List<String> eventIds,
  }) => caller.callServerEndpoint<List<_i69.MessengerEvent>>(
    'messenger',
    'listReactions',
    {
      'roomId': roomId,
      'eventIds': eventIds,
    },
  );

  /// **Persistent read-receipts seed (B22)**: при открытии чата
  /// возвращает persisted read-pointer-ы всех участников комнаты (КРОМЕ
  /// self) как `readReceiptUpdated`-`MessengerEvent`-ы — тот же shape что
  /// realtime `m.receipt`. SDK скармливает их в `_applyReadReceipt`-путь,
  /// чтобы ✓✓ были видны сразу (раньше терялись до первого realtime
  /// receipt-а, т.к. `_peerLastReadAt` volatile). Локальный SELECT, БЕЗ
  /// обращения к Matrix.
  _i3.Future<List<_i69.MessengerEvent>> listReadReceipts({
    required int roomId,
  }) => caller.callServerEndpoint<List<_i69.MessengerEvent>>(
    'messenger',
    'listReadReceipts',
    {'roomId': roomId},
  );

  /// **TASK29**: kick — caller-admin удаляет target из комнаты. Target
  /// **может re-join** (через invite). Authorization: caller `role >=
  /// admin` (PL >= 50).
  ///
  /// Throws:
  ///   * [RoomUnavailableException] — room не существует / caller не
  ///     member / target не member / cross-tenant (anti-enumeration).
  ///   * [InsufficientPowerException] — caller-`role == 'member'`.
  _i3.Future<void> kickUser({
    required int roomId,
    required int targetMessengerUserId,
    String? reason,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'kickUser',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
      'reason': reason,
    },
  );

  /// **issue #90**: превью ссылок из сообщения — заголовок/описание/картинка.
  ///
  /// Ходит по ссылке СЕРВЕР, не клиент: иначе каждый участник чата своим IP
  /// стучался бы на чужой сайт по любой присланной ссылке, и ссылка-ловушка
  /// собирала бы адреса всех, кто открыл переписку. Результат кэшируется —
  /// один поход наружу за всех.
  ///
  /// Батч, потому что в одном сообщении ссылок бывает несколько, а экран
  /// открывается сразу со многими сообщениями. Ссылки без превью в ответ
  /// просто не попадают: клиент показывает такую ссылку обычным текстом.
  _i3.Future<List<_i72.LinkPreviewView>> getLinkPreviews({
    required List<String> urls,
  }) => caller.callServerEndpoint<List<_i72.LinkPreviewView>>(
    'messenger',
    'getLinkPreviews',
    {'urls': urls},
  );

  /// **issue #62**: админ/владелец группы скрывает состав от рядовых
  /// участников (или снова открывает). Само число участников остаётся видимым
  /// — прячется только список имён.
  _i3.Future<void> setParticipantsHidden({
    required int roomId,
    required bool hidden,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setParticipantsHidden',
    {
      'roomId': roomId,
      'hidden': hidden,
    },
  );

  /// **B15 rename room**: caller-admin переименовывает group-комнату.
  /// Direct chats — `ArgumentError` (name у direct = peer displayName,
  /// rename семантически странный). Validations:
  /// * trim non-empty;
  /// * length ≤ 100 chars;
  /// * caller PL ≥ 50 (admin).
  ///
  /// Realtime — другие участники получат `roomStateChanged{field='name'}`
  /// через `userEventStream`; local Room.name UPDATE-нется автоматически
  /// через sync flow.
  _i3.Future<void> renameRoom({
    required int roomId,
    required String newName,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'renameRoom',
    {
      'roomId': roomId,
      'newName': newName,
    },
  );

  /// **Atomic dissolveRoom**: owner распускает group-комнату — сервер
  /// kick-ает всех остальных участников и затем leave-ит сам, в одном
  /// RPC. Заменяет клиентский loop `kickUser`/`leaveRoom` из
  /// `GroupSettingsScreen._dissolveGroup` — устойчиво к network blip
  /// посередине: при partial failure возвращается
  /// `RoomDissolvePartialException(kicked, total, cause)`, и UI может
  /// retry тем же endpoint-ом (idempotent).
  ///
  /// Authorization: caller-`role == 'owner'`. `direct` chats отклоняются
  /// `ArgumentError` (для них семантически нужен `leaveRoom`).
  _i3.Future<void> dissolveRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'dissolveRoom',
        {'roomId': roomId},
      );

  /// **TASK29**: ban — caller-admin удаляет target И блокирует rejoin.
  /// Target не может invite-ся обратно до `unbanUser`. Authorization
  /// та же, что у [kickUser].
  _i3.Future<void> banUser({
    required int roomId,
    required int targetMessengerUserId,
    String? reason,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'banUser',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
      'reason': reason,
    },
  );

  /// **TASK29**: unban — снимает ban. Target снова может invite-ся.
  /// `RoomMembership` НЕ восстанавливается автоматически — для re-add
  /// нужен отдельный invite вызов.
  _i3.Future<void> unbanUser({
    required int roomId,
    required int targetMessengerUserId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'unbanUser',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
    },
  );

  /// **TASK29**: setRoomMemberRole — promote / demote target's role.
  /// Authorization: caller-`role == 'owner'` (PL >= 100).
  ///
  /// Last-owner demote rejected с
  /// [LastOwnerCannotDemoteException]. Mapping: member→PL=0, admin→50,
  /// owner→100. После update server обновляет local
  /// `RoomMembership.{role, powerLevel}` И PUT-ит обновлённый
  /// `m.room.power_levels` в Matrix; subsequent /sync echo для всех
  /// participants синхронизирует их local state через
  /// [MatrixSyncDispatcher._processPowerLevels].
  _i3.Future<void> setRoomMemberRole({
    required int roomId,
    required int targetMessengerUserId,
    required _i73.RoomMemberRole newRole,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setRoomMemberRole',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
      'newRole': newRole,
    },
  );

  /// **TASK29 Chunk 2**: список banned users в комнате — для admin
  /// `BannedUsersScreen` UI. Caller `role >= admin`. Federation banned
  /// users отфильтрованы (DTO requires non-null messengerUserId).
  _i3.Future<List<_i74.RoomParticipant>> listBannedUsers({
    required int roomId,
  }) => caller.callServerEndpoint<List<_i74.RoomParticipant>>(
    'messenger',
    'listBannedUsers',
    {'roomId': roomId},
  );

  /// **TASK19 Chunk 1**: загрузить media в Matrix через uploader's matrix
  /// token. Server-proxy mandatory (TASK07 invariant). Validates MIME
  /// whitelist + extension blacklist + size cap (50MB image/file,
  /// 100MB video, 200MB hard cap). Server-side dimension probing для
  /// image (image package, header-only fast).
  ///
  /// Возвращает [AttachmentRef] для последующего `sendMessage(attachment:)`.
  _i3.Future<_i60.AttachmentRef> uploadAttachment({
    required _i75.ByteData bytes,
    required String mimeType,
    required String originalFilename,
  }) => caller.callServerEndpoint<_i60.AttachmentRef>(
    'messenger',
    'uploadAttachment',
    {
      'bytes': bytes,
      'mimeType': mimeType,
      'originalFilename': originalFilename,
    },
  );

  /// **B16-extension: загрузка user-аватара**.
  ///
  /// Принимает image bytes (recommended ≤ 2MB, server-side cap внутри
  /// attachment-service) + MIME. Под капотом:
  ///   1. Validate MIME — image-only (image/png, image/jpeg, image/webp,
  ///      image/gif). HEIC/HEIF тоже ОК (Synapse сохранит без probe).
  ///   2. Upload через `attachmentService.upload(...)` — то же что для
  ///      обычных attachment-ов, но `originalFilename = "avatar.<ext>"`.
  ///   3. Save mxcUrl в `MessengerUser.avatarUrl`.
  ///   4. Best-effort `matrixBridgeService.setAvatar(...)` — обновляем
  ///      Matrix profile, чтобы и другие matrix-клиенты увидели аватар.
  ///      Ошибка bridge'а НЕ failит endpoint — DB уже сохранена, SDK
  ///      покажет новый аватар, matrix profile подтянется позже
  ///      retry-логикой или вручную.
  ///
  /// Возвращает обновлённый `MessengerUser.avatarUrl` (= mxcUrl).
  _i3.Future<String> uploadUserAvatar({
    required _i75.ByteData bytes,
    required String mimeType,
  }) => caller.callServerEndpoint<String>(
    'messenger',
    'uploadUserAvatar',
    {
      'bytes': bytes,
      'mimeType': mimeType,
    },
  );

  /// **B16-ext (group avatar)**: загрузка/смена аватара group/team/
  /// productRoom-комнаты. Принимает image bytes + MIME. Под капотом:
  ///   1. Validate MIME (image/*).
  ///   2. Upload через `attachmentService.upload(...)` (тот же flow что
  ///      для user-avatar и attachment-ов).
  ///   3. Делегирует в `roomAdminService.setRoomAvatar` — admin PL-guard,
  ///      `PUT /state/m.room.avatar`, UPDATE `Room.avatarUrl`.
  ///
  /// Direct chats reject-аются: для direct аватар = peer's
  /// `MessengerUser.avatarUrl` (нет per-room override).
  ///
  /// Возвращает mxcUrl.
  _i3.Future<String> setRoomAvatar({
    required int roomId,
    required _i75.ByteData bytes,
    required String mimeType,
  }) => caller.callServerEndpoint<String>(
    'messenger',
    'setRoomAvatar',
    {
      'roomId': roomId,
      'bytes': bytes,
      'mimeType': mimeType,
    },
  );

  /// **futbolista-tasks#4924**: кто пишет в support-комнату — для бота
  /// продукта, чтобы тот узнал собеседника.
  ///
  /// Только для бота, состоящего в support-комнате своего продукта; иначе
  /// [SupportSenderLookupDeniedException]. `null` — штатное «не знаем»:
  /// автор не заявитель, в комнате есть посторонний, связи нет или она
  /// неоднозначна. Ответ бот отправляет через [sendMessage] с
  /// `supportAudienceEventId` — тогда сервер повторит проверку аудитории в
  /// момент доставки. Условия — [SupportSenderIdentityService].
  _i3.Future<_i76.SupportSenderIdentity?> resolveSupportSenderIdentity({
    required int roomId,
    required String messageEventId,
  }) => caller.callServerEndpoint<_i76.SupportSenderIdentity?>(
    'messenger',
    'resolveSupportSenderIdentity',
    {
      'roomId': roomId,
      'messageEventId': messageEventId,
    },
  );

  /// **Поддержка с ботом**: бот передаёт support-чат человеку.
  ///
  /// Пока бот ведёт чат сам, операторам не растёт unread и не уходят пуши.
  /// После этого вызова чат подсвечивается у операторов (unread ≥ 1,
  /// пометка «ждёт человека» с [reason]) и запускается ожидание оператора.
  /// Сообщение заявителю бот отправляет обычным [sendMessage] — лучше после
  /// этого вызова, тогда оно придёт операторам с пушем. Повторный вызов
  /// обновляет причину. Отказ — [SupportOperatorRequestDeniedException].
  _i3.Future<void> requestSupportOperator({
    required int roomId,
    String? reason,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'requestSupportOperator',
    {
      'roomId': roomId,
      'reason': reason,
    },
  );

  /// **Поддержка с ботом**: вернуть чат боту — снять «ждёт человека».
  /// Вызывает бот комнаты или оператор команды поддержки продукта
  /// (кнопка «Вернуть боту»). Idempotent.
  _i3.Future<void> releaseSupportOperator({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'releaseSupportOperator',
        {'roomId': roomId},
      );

  /// **TASK19 Chunk 1**: скачать media через caller's matrix token
  /// (Matrix Authenticated Media — Synapse 1.100+ обязателен).
  /// Caller должен быть member хотя бы одной комнаты, где media
  /// post-нута; Matrix verify-ит автоматически.
  ///
  /// **TASK77 итер.2 (privacy mode)**: [roomId] + [messageEventId] —
  /// координаты сообщения-НОСИТЕЛЯ вложения. Для человека и для бота в
  /// `read_all` они не нужны (поведение не изменилось); бот в
  /// `read_addressed` обязан их передать — иначе по одному `mxcUrl` сервер
  /// не может доказать, что файл прилетел в адресованном боту сообщении, и
  /// отвечает [BotReadRestrictedException]. Оба значения бот берёт из
  /// события/истории, которые ему и так доставили.
  _i3.Future<_i77.AttachmentBytes> downloadAttachment({
    required String mxcUrl,
    int? roomId,
    String? messageEventId,
  }) => caller.callServerEndpoint<_i77.AttachmentBytes>(
    'messenger',
    'downloadAttachment',
    {
      'mxcUrl': mxcUrl,
      'roomId': roomId,
      'messageEventId': messageEventId,
    },
  );

  /// **TASK19 Chunk 2**: скачать thumbnail (scaled preview) media-файла.
  /// Synapse генерирует on-demand при первом запросе + кэширует. Default
  /// `width`/`height = 400` (`AttachmentService.kThumbnailMaxDim`),
  /// `method = scale` (preserves aspect). Authenticated Media через
  /// caller's matrix token. Используется SDK для chat bubble preview —
  /// fast load, low bandwidth по сравнению с full download.
  ///
  /// **TASK77 итер.2**: [roomId] + [messageEventId] — как в
  /// [downloadAttachment] (для бота с `read_addressed` обязательны).
  _i3.Future<_i77.AttachmentBytes> downloadAttachmentThumbnail({
    required String mxcUrl,
    int? width,
    int? height,
    int? roomId,
    String? messageEventId,
  }) => caller.callServerEndpoint<_i77.AttachmentBytes>(
    'messenger',
    'downloadAttachmentThumbnail',
    {
      'mxcUrl': mxcUrl,
      'width': width,
      'height': height,
      'roomId': roomId,
      'messageEventId': messageEventId,
    },
  );

  /// **TASK92**: временная ссылка, по которой клиент скачивает вложение из
  /// S3 напрямую — минуя и сервер, и Synapse.
  ///
  /// Применим только к вложениям со `storageKey` (загруженным после
  /// TASK92). Для остальных — прежние `downloadAttachment` /
  /// `downloadAttachmentThumbnail` байтами: они лежат в Synapse, и
  /// подписать на них ссылку не из чего.
  ///
  /// Проверок доступа две, и они про разное. [_requireAttachmentReadable]
  /// — это режим чтения бота (`read_addressed`, TASK77), тот же гейт, что
  /// у скачивания байтами. Членство же в комнате проверяет сам
  /// `resolveUrl`: раньше это делал Matrix, у S3-объектов Matrix-а нет.
  _i3.Future<_i78.AttachmentUrl> getAttachmentUrl({
    required String mxcUrl,
    required bool thumbnail,
    int? roomId,
    String? messageEventId,
  }) => caller.callServerEndpoint<_i78.AttachmentUrl>(
    'messenger',
    'getAttachmentUrl',
    {
      'mxcUrl': mxcUrl,
      'thumbnail': thumbnail,
      'roomId': roomId,
      'messageEventId': messageEventId,
    },
  );

  /// Получить страницу истории сообщений из комнаты.
  /// `viewerMessengerUserId` берётся из authenticated session.
  ///
  /// Backward-pagination через Matrix `dir=b`: первая страница
  /// (`fromToken == null`) — 50 наиболее свежих; следующие
  /// (`fromToken == prevPage.nextToken`) — OLDER страницы.
  /// `nextToken == null` означает «история закончилась».
  ///
  /// TASK15: возвращаем [MessengerMessageListPage] с tokens (на TASK09
  /// был просто `List` без pagination — закрыто с приходом SDK
  /// `MessagesController.loadMore`).
  _i3.Future<_i42.MessengerMessageListPage> listMessages({
    required int roomId,
    String? fromToken,
    required int limit,
  }) => caller.callServerEndpoint<_i42.MessengerMessageListPage>(
    'messenger',
    'listMessages',
    {
      'roomId': roomId,
      'fromToken': fromToken,
      'limit': limit,
    },
  );

  /// **TASK82**: страница ленты ТРЕДА задачи (ответы на якорь
  /// `threadRootEventId`). Пагинация — как у [listMessages] (`dir=b`,
  /// `fromToken` = `nextToken` предыдущей страницы, `nextToken == null` →
  /// тред дочитан); на последней странице в конце приходит сам якорь.
  ///
  /// Членство в комнате enforce-ится Matrix-токеном вызывающего (Matrix
  /// отклоняет не-членов 403) — тем же путём, что [listMessages].
  _i3.Future<_i42.MessengerMessageListPage> listThreadMessages({
    required int roomId,
    required String threadRootEventId,
    String? fromToken,
    required int limit,
  }) => caller.callServerEndpoint<_i42.MessengerMessageListPage>(
    'messenger',
    'listThreadMessages',
    {
      'roomId': roomId,
      'threadRootEventId': threadRootEventId,
      'fromToken': fromToken,
      'limit': limit,
    },
  );

  /// **B17 search**: keyword-поиск по сообщениям одной комнаты через
  /// Matrix `/search` endpoint. Возвращает up to `limit` matched
  /// сообщений отсортированных по `recent` (newest first).
  ///
  /// Membership enforce-ится caller's matrix token (Matrix-side reject
  /// non-members с 403). Empty/short query → пустой list (no DoS).
  _i3.Future<List<_i30.MessengerMessage>> searchMessages({
    required int roomId,
    required String query,
    required int limit,
  }) => caller.callServerEndpoint<List<_i30.MessengerMessage>>(
    'messenger',
    'searchMessages',
    {
      'roomId': roomId,
      'query': query,
      'limit': limit,
    },
  );

  /// **B17 phase 3**: кросс-room keyword-поиск по сообщениям ВСЕХ комнат
  /// viewer-а через серверный `message_index` (case-insensitive ILIKE,
  /// корректно для кириллицы). Каждый результат несёт свой
  /// `roomId`/`matrixRoomId` — клиент группирует/навигирует по комнате.
  /// Empty/short query → пусто.
  ///
  /// **Замена Synapse FTS** (см. [MatrixMessageService.searchAllMessagesIndexed]):
  /// Synapse postgres в C-locale case-fold-ит только ASCII, не кириллицу,
  /// поэтому старый Matrix `/search`-путь промахивался мимо сообщений с
  /// другим регистром. Старый [MatrixMessageService.searchAllMessages]
  /// оставлен в коде, но endpoint теперь идёт через индекс.
  _i3.Future<List<_i30.MessengerMessage>> searchAllMessages({
    required String query,
    required int limit,
  }) => caller.callServerEndpoint<List<_i30.MessengerMessage>>(
    'messenger',
    'searchAllMessages',
    {
      'query': query,
      'limit': limit,
    },
  );

  /// Пометить сообщения комнаты прочитанными до `matrixEventId`
  /// включительно (TASK18).
  ///
  /// Атомарный SQL UPDATE с monotonic guard: row обновляется только
  /// если `lastReadAt < now()` — старые markRead из другого device-а
  /// (с устаревшим horizon) не регрессируют его и не открывают окно
  /// для double-инкремента unreadCount следующим сообщением.
  ///
  /// Возвращает `true` если row реально обновился; `false` — older
  /// write rejected guard (другое устройство уже прочитало дальше).
  ///
  /// Идемпотентен по ХРАНИМОМУ состоянию: повторный вызов с тем же
  /// eventId оставляет тот же горизонт и `unreadCount = 0`. Но не по
  /// побочным эффектам — guard сравнивает время, а не событие, поэтому
  /// повторный вызов снова шлёт Matrix-квитанцию и `roomUnreadChanged`
  /// (обе операции безвредны при повторе). Единственный эффект, который
  /// повтор НЕ производит, — тихий read-sync-пуш: он привязан к
  /// фактическому сдвигу горизонта, см. [MarkReadService.markRead].
  _i3.Future<bool> markRead({
    required int roomId,
    required String matrixEventId,
    String? threadRootEventId,
  }) => caller.callServerEndpoint<bool>(
    'messenger',
    'markRead',
    {
      'roomId': roomId,
      'matrixEventId': matrixEventId,
      'threadRootEventId': threadRootEventId,
    },
  );

  /// Зарегистрировать (или обновить) push-токен текущего устройства
  /// (TASK20 Chunk 3). SDK зовёт на старте app + при token rotation
  /// FCM / APNs.
  ///
  /// **Idempotent**: upsert по unique `(pushToken, pushService)`. Повторный
  /// вызов с теми же `(token, service)` обновляет `lastSeenAt`,
  /// `appVersion`, `deviceModel`, etc.
  ///
  /// `productExternalKey` опциональный — для standalone Chatista
  /// можно null; для embedded SDK customer-app передаёт свой product.
  /// Resolves в `productId` через `Product.externalKey`.
  _i3.Future<_i79.DeviceRegistration> registerDevice({
    required _i49.DevicePlatform platform,
    required String pushToken,
    required _i80.PushService pushService,
    required String locale,
    required String appVersion,
    String? deviceModel,
    String? productExternalKey,
  }) => caller.callServerEndpoint<_i79.DeviceRegistration>(
    'messenger',
    'registerDevice',
    {
      'platform': platform,
      'pushToken': pushToken,
      'pushService': pushService,
      'locale': locale,
      'appVersion': appVersion,
      'deviceModel': deviceModel,
      'productExternalKey': productExternalKey,
    },
  );

  /// Удалить регистрацию push-токена (TASK20 Chunk 3). SDK зовёт при
  /// logout / `MessengerRuntime.dispose`. Возвращает `true` если row
  /// существовала и удалена; `false` — если token не найден
  /// (idempotent — multiple unregister calls безопасны).
  ///
  /// **Authorization**: для MVP не проверяем что вызывающий —
  /// owner устройства. На production можно добавить guard «delete
  /// only if `messengerUserId == authenticated`», но edge case:
  /// один и тот же FCM token redirected на другой messengerUserId
  /// (multi-account на одном device). Сейчас — простое delete.
  _i3.Future<bool> unregisterDevice({required String pushToken}) =>
      caller.callServerEndpoint<bool>(
        'messenger',
        'unregisterDevice',
        {'pushToken': pushToken},
      );

  /// Клиент принял сообщения и способен показать их человеку — пуш по
  /// ним не нужен.
  ///
  /// Подтверждает ТОЛЬКО активный клиент: свёрнутое окно, фоновая
  /// вкладка и заблокированный экран не подтверждают — иначе уведомление
  /// съедалось бы ровно тогда, когда оно и нужно.
  ///
  /// Подтверждений по одному сообщению может прийти несколько (у
  /// человека открыто несколько клиентов) — все, кроме первого, no-op.
  /// Пачкой, потому что клиент шлёт их дебаунсом: в живом чате события
  /// идут очередями, и RPC на каждое — лишний трафик.
  _i3.Future<void> confirmDelivery({required List<String> matrixEventIds}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'confirmDelivery',
        {'matrixEventIds': matrixEventIds},
      );

  _i3.Stream<_i69.MessengerEvent> userEventStream({
    List<String>? capabilities,
    List<String>? knownEventTypes,
  }) =>
      caller.callStreamingServerEndpoint<
        _i3.Stream<_i69.MessengerEvent>,
        _i69.MessengerEvent
      >(
        'messenger',
        'userEventStream',
        {
          'capabilities': capabilities,
          'knownEventTypes': knownEventTypes,
        },
        {},
      );

  /// Список комнат, в которых состоит текущий юзер. Только из локальной
  /// БД (sync-loop держит lastMessageAt/Body в актуальном состоянии).
  /// Параметры `state` / `search` / `includeArchived` заложены в
  /// сигнатуре, но фильтрация — TASK42 (UX); сейчас работают только
  /// `productId` + `cursor`.
  _i3.Future<List<_i11.RoomSummary>> listRooms({
    int? productId,
    _i81.RoomState? state,
    String? search,
    bool? includeArchived,
    required int limit,
    String? cursor,
  }) => caller.callServerEndpoint<List<_i11.RoomSummary>>(
    'messenger',
    'listRooms',
    {
      'productId': productId,
      'state': state,
      'search': search,
      'includeArchived': includeArchived,
      'limit': limit,
      'cursor': cursor,
    },
  );

  /// **issue #46** — страница комнат вместе с `nextCursor`.
  ///
  /// Отличие от [listRooms] ровно одно: клиент узнаёт, есть ли ещё
  /// комнаты. Без этого дойти дальше первой страницы было нельзя —
  /// курсор строился только внутри сервера, наружу не выходил, и список
  /// чатов молча обрезался на 50-й комнате вместе с папками и бейджами.
  ///
  /// SDK крутит этот метод в цикле до `nextCursor == null` (полный синк
  /// списка комнат), поэтому [listRooms] не тронут — по нему продолжают
  /// ходить клиенты в поле.
  _i3.Future<_i82.RoomListPage> listRoomsPage({
    int? productId,
    _i81.RoomState? state,
    String? search,
    bool? includeArchived,
    required int limit,
    String? cursor,
  }) => caller.callServerEndpoint<_i82.RoomListPage>(
    'messenger',
    'listRoomsPage',
    {
      'productId': productId,
      'state': state,
      'search': search,
      'includeArchived': includeArchived,
      'limit': limit,
      'cursor': cursor,
    },
  );

  /// Подробности конкретной комнаты + первые 30 участников + viewer-роль.
  /// Если caller не состоит в membership — `RoomUnavailableException`
  /// (anti-enumeration).
  _i3.Future<_i83.RoomDetails> getRoom({required int roomId}) =>
      caller.callServerEndpoint<_i83.RoomDetails>(
        'messenger',
        'getRoom',
        {'roomId': roomId},
      );

  /// Идемпотентно создать direct chat caller↔peer. Заменяет старый
  /// `getOrCreateDirect`. Cross-tenant / non-existent peer →
  /// `PeerUnavailableException` (anti-enumeration).
  _i3.Future<_i83.RoomDetails> createDirect({
    required int peerMessengerUserId,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'createDirect',
    {'peerMessengerUserId': peerMessengerUserId},
  );

  /// **Найти пользователя по email** — точное совпадение email +
  /// tenantExternalKey. Возвращает [RoomParticipant] (с role='member'
  /// — не имеет смысла для search context, но reuse DTO избегает
  /// новой spy.yaml).
  ///
  /// Используется UI для chat creation flow: тестер вводит email
  /// собеседника → server lookup → confirmation card с displayName +
  /// matrixUserId → createDirect(messengerUserId).
  ///
  /// **Errors**:
  ///   * Email отсутствует в EmailAccount → [PeerUnavailableException]
  ///     (anti-enumeration: одинаковая ошибка для unknown email AND
  ///     user-not-yet-messengered).
  ///   * EmailAccount существует но MessengerUser ещё не создан
  ///     (signedUp но не вызывал messenger.session()) → тоже
  ///     PeerUnavailableException.
  _i3.Future<_i74.RoomParticipant> findUserByEmail({
    required String email,
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<_i74.RoomParticipant>(
    'messenger',
    'findUserByEmail',
    {
      'email': email,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **Список «знакомых»** — все participants комнат, в которых я состою
  /// (direct + group), distinct по `messengerUserId`, без self и без
  /// ghost-users. Используется UI для default-списка в picker-ах
  /// (создание группы, добавление участника) ДО любого ввода в поиск.
  ///
  /// Сортировка: по `displayName ASC` (case-insensitive, кириллица
  /// поддерживается стандартным compare).
  ///
  /// Privacy: НЕ раскрывает справочник всех зарегистрированных
  /// пользователей tenant-а — только тех, с кем у меня уже есть хоть
  /// одна общая комната. Это естественный «адресбук»: чтобы оказаться
  /// в списке, надо быть приглашённым / поприглашать в личку.
  ///
  /// Возвращает пустой list если у caller нет ни одной комнаты или нет
  /// peer-ов в комнатах.
  _i3.Future<List<_i74.RoomParticipant>> listKnownContacts() =>
      caller.callServerEndpoint<List<_i74.RoomParticipant>>(
        'messenger',
        'listKnownContacts',
        {},
      );

  /// **Поиск пользователей** — по email (exact-match если в строке `@`)
  /// или по nickname/displayName (ILIKE substring). Используется UI для
  /// chat-create flow когда тестер не помнит точный email или хочет
  /// найти по имени.
  ///
  /// **Возвращает**: list of [RoomParticipant], отсортирован по
  /// (displayName) ASC, обрезан до [limit] (default 20).
  ///
  /// **Filters out**:
  ///   * Ghost users (null matrixAccessTokenEncrypted / @stub- ids).
  ///   * Cross-tenant users (always scoped к caller's tenant).
  ///   * Самого caller-а (нельзя себе DM написать через search).
  ///
  /// **Edge cases**:
  ///   * Empty query → пустой list (no DoS surface).
  ///   * Query короче 2 символов → пустой list (anti-fishing).
  _i3.Future<List<_i74.RoomParticipant>> searchUsers({
    required String query,
    required int limit,
    required String tenantExternalKey,
  }) => caller.callServerEndpoint<List<_i74.RoomParticipant>>(
    'messenger',
    'searchUsers',
    {
      'query': query,
      'limit': limit,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **Пригласить пользователя в существующую комнату**. Caller должен
  /// быть member комнаты (server проверяет через RoomService). Target
  /// получает Matrix invite + auto-join.
  ///
  /// Идемпотентно: если target уже в комнате — no-op.
  ///
  /// **Errors**:
  ///   * Room не существует / caller не member → [RoomUnavailableException].
  ///   * Target не существует / cross-tenant → [PeerUnavailableException].
  _i3.Future<void> inviteToRoom({
    required int roomId,
    required int targetMessengerUserId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'inviteToRoom',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
    },
  );

  /// Создать group-комнату. Caller получает role `owner`; members
  /// silently dedup-ятся, caller silently удаляется из списка если
  /// был добавлен. Cross-tenant / non-existent member →
  /// `PeerUnavailableException`.
  _i3.Future<_i83.RoomDetails> createGroup({
    required String name,
    required List<int> memberMessengerUserIds,
    int? productId,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'createGroup',
    {
      'name': name,
      'memberMessengerUserIds': memberMessengerUserIds,
      'productId': productId,
    },
  );

  /// Идемпотентно создать / найти комнату для продуктовой сущности
  /// `(productExternalKey, entityType, entityId)`. При cache hit caller
  /// auto-join-ится в membership, если ещё не там.
  _i3.Future<_i83.RoomDetails> getOrCreateProductRoom({
    required String productExternalKey,
    required String entityType,
    required String entityId,
    required _i84.RoomType roomType,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'getOrCreateProductRoom',
    {
      'productExternalKey': productExternalKey,
      'entityType': entityType,
      'entityId': entityId,
      'roomType': roomType,
    },
  );

  /// Поддержка по `contextId`. На MVP — частный случай productRoom
  /// с `entityType='support_ticket'` без pre-defined operator-а
  /// (TASK29 / customer config добавит).
  _i3.Future<_i83.RoomDetails> openSupportChat({
    required String productExternalKey,
    required String contextId,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'openSupportChat',
    {
      'productExternalKey': productExternalKey,
      'contextId': contextId,
    },
  );

  /// **TASK57 фаза 1**: «Мои обращения» — список тикетов текущего пользователя
  /// со статусами (open/closed) и ссылкой на GitHub issue (если заведён).
  _i3.Future<List<_i85.TicketView>> listMyTickets() =>
      caller.callServerEndpoint<List<_i85.TicketView>>(
        'messenger',
        'listMyTickets',
        {},
      );

  /// **TASK84 итерация 1**: «Задачи» — задачи из ВСЕХ моих активных комнат
  /// (роль «участник» = член комнаты). [filter]: `all` (все) | `initiator`
  /// (заведённые мной). Отдельный вход от [listMyTickets] («Мои обращения» —
  /// роль заявитель, только `createdBy == я`); оба живут в профиле рядом.
  ///
  /// **TASK88**: [roomId] опционально сужает список до одной комнаты (тап по
  /// иконке задач в шапке чата). Фильтр — в рамках membership-скоупа: не член
  /// → пустой список (anti-enumeration).
  _i3.Future<List<_i85.TicketView>> listMyTasks({
    required String filter,
    int? roomId,
  }) => caller.callServerEndpoint<List<_i85.TicketView>>(
    'messenger',
    'listMyTasks',
    {
      'filter': filter,
      'roomId': roomId,
    },
  );

  /// **TASK91 (issue #65)**: объявления, которые надо показать при входе —
  /// живые, подходящие продукту и ещё не виденные этим человеком.
  ///
  /// [productExternalKey] — из какого приложения зашли. Не задан → только
  /// общие объявления тенанта. Неизвестный ключ → тоже только общие: врать
  /// про несуществующий продукт нечем, а падать на опечатке в конфиге
  /// приложения значило бы уронить вход.
  ///
  /// Пустой список — норма и самый частый ответ.
  _i3.Future<List<_i86.AnnouncementView>> listAnnouncements({
    String? productExternalKey,
  }) => caller.callServerEndpoint<List<_i86.AnnouncementView>>(
    'messenger',
    'listAnnouncements',
    {'productExternalKey': productExternalKey},
  );

  /// **TASK91**: «прочитано» — больше это объявление человеку не показываем.
  /// Идемпотентно: повторный вызов не ошибка (двойной тап, ретрай на сети).
  _i3.Future<void> markAnnouncementSeen({required int announcementId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'markAnnouncementSeen',
        {'announcementId': announcementId},
      );

  /// **TASK90**: задачи КОМНАТЫ — то, что открывается тапом по иконке в
  /// шапке. Считает ровно то же множество, что и бейдж [roomTaskStats]:
  /// связи `TaskLink`, дедуп по URL issue.
  ///
  /// Отдельный вход от [listMyTasks] намеренно. Тот отдаёт `TicketView` —
  /// ОБРАЩЕНИЯ, а у support-комнаты обращение одно (`UNIQUE roomId` в
  /// `tickets`), и сужение его по `roomId` всегда давало одну строку при
  /// любом числе задач: «в шапке 10, внутри одна». Разные сущности — разные
  /// входы, а не общий с флажком.
  ///
  /// Authz как у [roomTaskStats]: не член комнаты → пустой список (не
  /// подтверждаем существование комнаты по подобранному id).
  _i3.Future<List<_i87.RoomTaskView>> listRoomTasks({required int roomId}) =>
      caller.callServerEndpoint<List<_i87.RoomTaskView>>(
        'messenger',
        'listRoomTasks',
        {'roomId': roomId},
      );

  /// **TASK88**: сводка по задачам комнаты для иконки в шапке чата
  /// (`active`/`total`). Дёшево — зовётся при открытии чата (best-effort).
  /// Authz: не член комнаты → `(0, 0)` (иконка просто не покажется, без
  /// утечки существования комнаты по подобранному id).
  _i3.Future<_i88.RoomTaskStats> roomTaskStats({required int roomId}) =>
      caller.callServerEndpoint<_i88.RoomTaskStats>(
        'messenger',
        'roomTaskStats',
        {'roomId': roomId},
      );

  /// **TASK55 итер.1**: heartbeat активности (SDK шлёт с троттлом ≥60с
  /// в foreground). Обновляет `lastActiveAt` вызывающего.
  _i3.Future<void> presenceHeartbeat() => caller.callServerEndpoint<void>(
    'messenger',
    'presenceHeartbeat',
    {},
  );

  /// **TASK55 итер.1**: batch last-seen (≤50 id). Отдаёт только по
  /// пользователям с общей комнатой (тот же tenant); боты/чужие id тихо
  /// отбрасываются. `lastActiveAt` огрублён до минуты. НЕ путать с
  /// [getPresence] (foreground-кэш для UI «онлайн сейчас», single-id).
  _i3.Future<List<_i89.PresenceInfo>> getLastSeen({
    required List<int> userIds,
  }) => caller.callServerEndpoint<List<_i89.PresenceInfo>>(
    'messenger',
    'getLastSeen',
    {'userIds': userIds},
  );

  /// **TASK55 итер.2b**: подписаться на presence целей (≤50; идемпотентно,
  /// TTL ~5 мин — SDK повторяет при открытом чате). Возвращает актуальный
  /// снапшот. События придут в userEventStream при объявленной capability
  /// `presence`.
  _i3.Future<List<_i89.PresenceInfo>> subscribePresence({
    required List<int> userIds,
  }) => caller.callServerEndpoint<List<_i89.PresenceInfo>>(
    'messenger',
    'subscribePresence',
    {'userIds': userIds},
  );

  /// **TASK62**: список папок текущего пользователя (с roomIds).
  _i3.Future<List<_i90.ChatFolderView>> listChatFolders() =>
      caller.callServerEndpoint<List<_i90.ChatFolderView>>(
        'messenger',
        'listChatFolders',
        {},
      );

  /// **TASK62**: создать папку (имя 1..64, уникально per user, ≤50 папок).
  _i3.Future<_i90.ChatFolderView> createChatFolder({required String name}) =>
      caller.callServerEndpoint<_i90.ChatFolderView>(
        'messenger',
        'createChatFolder',
        {'name': name},
      );

  /// **TASK62**: переименовать свою папку.
  _i3.Future<_i90.ChatFolderView> renameChatFolder({
    required int folderId,
    required String name,
  }) => caller.callServerEndpoint<_i90.ChatFolderView>(
    'messenger',
    'renameChatFolder',
    {
      'folderId': folderId,
      'name': name,
    },
  );

  /// **TASK62**: удалить свою папку (комнаты не затрагиваются).
  _i3.Future<void> deleteChatFolder({required int folderId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'deleteChatFolder',
        {'folderId': folderId},
      );

  /// **TASK62**: добавить комнату в папку (идемпотентно; только свои
  /// папка и комната).
  _i3.Future<void> addRoomToChatFolder({
    required int folderId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'addRoomToChatFolder',
    {
      'folderId': folderId,
      'roomId': roomId,
    },
  );

  /// **TASK62**: убрать комнату из папки (идемпотентно).
  _i3.Future<void> removeRoomFromChatFolder({
    required int folderId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'removeRoomFromChatFolder',
    {
      'folderId': folderId,
      'roomId': roomId,
    },
  );

  /// **TASK68**: дефолтный чат «Избранное» из коробки. Идемпотентно —
  /// первый вызов создаёт self-комнату, последующие возвращают её же
  /// (самый ранний self-чат владельца). Клиент дёргает при входе в раздел
  /// «Избранное», чтобы там всегда было куда написать.
  ///
  /// Self-чат — обычная Matrix-комната с единственным участником, поэтому
  /// синхронизация между устройствами идёт штатным `/sync` (см. TASK68 §4).
  _i3.Future<_i83.RoomDetails> getOrCreateSelfRoom() =>
      caller.callServerEndpoint<_i83.RoomDetails>(
        'messenger',
        'getOrCreateSelfRoom',
        {},
      );

  /// **TASK68**: создать новый именованный раздел «Избранного»
  /// («программирование», «файлообмен», «заметки»).
  ///
  /// Throws [StateError] с кодом в тексте: `saved_chat_name_invalid`
  /// (пустое / длиннее [SavedChatPolicy.maxNameLength]), `saved_chat_limit`
  /// (потолок [SavedChatPolicy.maxSavedChatsPerUser] разделов),
  /// `saved_chat_name_taken` (такой раздел уже есть).
  _i3.Future<_i83.RoomDetails> createSavedChat({required String name}) =>
      caller.callServerEndpoint<_i83.RoomDetails>(
        'messenger',
        'createSavedChat',
        {'name': name},
      );

  /// **TASK68**: все self-чаты текущего пользователя — теми же
  /// [RoomSummary], что и общий список чатов (одинаковые строки в UI).
  /// Пустой список, если пользователь ещё не заходил в «Избранное».
  _i3.Future<List<_i11.RoomSummary>> listSavedChats() =>
      caller.callServerEndpoint<List<_i11.RoomSummary>>(
        'messenger',
        'listSavedChats',
        {},
      );

  /// **TASK68**: задать TTL автоочистки раздела. `ttlSeconds == null`
  /// (или `<= 0`) — выключить. Свип [SavedCleanupFutureCall] сносит
  /// сообщения старше TTL, **не трогая закреплённые**.
  ///
  /// Throws [RoomUnavailableException] (не участник / нет комнаты) или
  /// [StateError] с кодом `saved_chat_ttl_unsupported` (комната не
  /// «Избранное») / `saved_chat_ttl_invalid` (TTL вне допустимых границ).
  _i3.Future<_i83.RoomDetails> setRoomAutoCleanupTtl({
    required int roomId,
    int? ttlSeconds,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'setRoomAutoCleanupTtl',
    {
      'roomId': roomId,
      'ttlSeconds': ttlSeconds,
    },
  );

  /// **TASK52**: отношение текущего пользователя к другому (для UI:
  /// кнопки контакта/блокировки, интро-карточка).
  _i3.Future<_i91.ContactRelation> getContactRelation({
    required int otherMessengerUserId,
  }) => caller.callServerEndpoint<_i91.ContactRelation>(
    'messenger',
    'getContactRelation',
    {'otherMessengerUserId': otherMessengerUserId},
  );

  /// **TASK52**: добавить пользователя в контакты вручную (направленная
  /// связь me→contact). Даёт contact-у пройти мой гейт «кто может
  /// писать» (симметричный trust).
  _i3.Future<void> addContact({required int contactMessengerUserId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'addContact',
        {'contactMessengerUserId': contactMessengerUserId},
      );

  /// **TASK52**: убрать из контактов (снять мою связь). Существующий
  /// direct не закрывается.
  _i3.Future<void> removeContact({required int contactMessengerUserId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'removeContact',
        {'contactMessengerUserId': contactMessengerUserId},
      );

  /// Команды, в которых я состою: свои и оргкоманды тенанта.
  _i3.Future<List<_i24.TeamView>> listMyTeams() =>
      caller.callServerEndpoint<List<_i24.TeamView>>(
        'messenger',
        'listMyTeams',
        {},
      );

  /// Завести свою команду. Тёзки разрешены: «Проект» у меня и «Проект» у
  /// коллеги — разные списки разных людей.
  _i3.Future<_i24.TeamView> createMyTeam({
    required String name,
    String? description,
  }) => caller.callServerEndpoint<_i24.TeamView>(
    'messenger',
    'createMyTeam',
    {
      'name': name,
      'description': description,
    },
  );

  /// Распустить свою команду. Переписку не трогает: пропадает знакомство,
  /// а комнаты, сообщения и история остаются.
  _i3.Future<void> deleteMyTeam({required int teamId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'deleteMyTeam',
        {'teamId': teamId},
      );

  /// Состав команды, в которой я состою. Чужую по номеру не прочитать.
  _i3.Future<List<_i25.TeamMemberView>> listMyTeamMembers({
    required int teamId,
  }) => caller.callServerEndpoint<List<_i25.TeamMemberView>>(
    'messenger',
    'listMyTeamMembers',
    {'teamId': teamId},
  );

  /// Добавить человека в свою команду.
  ///
  /// Отказ `TeamPeerUnknownException` — не сбой, а правило: незнакомого в
  /// свою команду не положить, иначе ограничение поиска по email
  /// обходится в один клик.
  _i3.Future<void> addMyTeamMember({
    required int teamId,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'addMyTeamMember',
    {
      'teamId': teamId,
      'messengerUserId': messengerUserId,
    },
  );

  /// Убрать человека из своей команды.
  _i3.Future<void> removeMyTeamMember({
    required int teamId,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'removeMyTeamMember',
    {
      'teamId': teamId,
      'messengerUserId': messengerUserId,
    },
  );

  /// Выйти из команды.
  ///
  /// Разрешения владельца не требует: согласия при добавлении не
  /// спрашивают, значит и на выход его требовать нечестно.
  _i3.Future<void> leaveMyTeam({required int teamId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'leaveMyTeam',
        {'teamId': teamId},
      );

  /// **TASK52 (§3B.8a)**: заблокировать пользователя.
  _i3.Future<void> blockUser({required int targetMessengerUserId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'blockUser',
        {'targetMessengerUserId': targetMessengerUserId},
      );

  /// **TASK52 (§3B.8a)**: разблокировать.
  _i3.Future<void> unblockUser({required int targetMessengerUserId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'unblockUser',
        {'targetMessengerUserId': targetMessengerUserId},
      );

  /// **TASK52 (§8)**: отправить заявку «показать визитку» пользователю с
  /// whoCanMessageMe='contacts'. Идемпотентна; молчаливо «успешна» при
  /// блокировке/несуществующем (anti-enumeration). Cooldown/дневной
  /// лимит → RateLimitExceededException.
  _i3.Future<void> sendContactRequest({
    required int toMessengerUserId,
    String? note,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'sendContactRequest',
    {
      'toMessengerUserId': toMessengerUserId,
      'note': note,
    },
  );

  /// **TASK52**: мои входящие заявки (pending) с полями отправителей.
  _i3.Future<List<_i92.ContactRequestView>> listIncomingContactRequests() =>
      caller.callServerEndpoint<List<_i92.ContactRequestView>>(
        'messenger',
        'listIncomingContactRequests',
        {},
      );

  /// **TASK52**: принять заявку → взаимный ContactLink + direct-чат.
  /// Возврат — RoomDetails созданной комнаты. Заявка не найдена/не моя/
  /// не pending → PeerUnavailable (anti-enumeration).
  _i3.Future<_i83.RoomDetails> acceptContactRequest({required int requestId}) =>
      caller.callServerEndpoint<_i83.RoomDetails>(
        'messenger',
        'acceptContactRequest',
        {'requestId': requestId},
      );

  /// **TASK52**: отклонить заявку (запускает cooldown; отправителя не
  /// уведомляем).
  _i3.Future<void> declineContactRequest({required int requestId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'declineContactRequest',
        {'requestId': requestId},
      );

  /// **TASK52 итер.2**: выдать эфемерный trust-токен (QR / «Рядом» /
  /// инвайт-ссылка). Единый механизм — потребитель различается только
  /// [kind]. Токен встраивается в QR/ссылку/BLE; встречный гасит его
  /// через [redeemTrustToken] → взаимный контакт.
  _i3.Future<_i93.TrustTokenIssued> issueTrustToken({
    required _i94.TrustTokenKind kind,
  }) => caller.callServerEndpoint<_i93.TrustTokenIssued>(
    'messenger',
    'issueTrustToken',
    {'kind': kind},
  );

  /// **TASK52 итер.2**: погасить trust-токен → взаимный ContactLink.
  /// Возврат — с кем теперь на связи (id + публичные поля, для открытия
  /// direct-чата/интро-карточки), либо null на любой невалидный исход
  /// (нет токена / истёк / исчерпан / свой / чужой tenant — неотличимо,
  /// anti-enumeration).
  _i3.Future<_i95.TrustRedeemResult?> redeemTrustToken({
    required String token,
  }) => caller.callServerEndpoint<_i95.TrustRedeemResult?>(
    'messenger',
    'redeemTrustToken',
    {'token': token},
  );

  /// **TASK52 итер.2**: отозвать мои инвайт-ссылки (старые перестают
  /// работать; следующий issueTrustToken(invite) выдаст новую).
  _i3.Future<void> revokeInviteTokens() => caller.callServerEndpoint<void>(
    'messenger',
    'revokeInviteTokens',
    {},
  );

  /// **TASK52 итер.2**: подтвердить близость с peer («Рядом»). Требует
  /// ВЗАИМНОГО тапа в окне 60с — BLE недоверенное. matched=true →
  /// взаимный контакт (можно открыть чат); matched=false → ждём ответный
  /// тап peer-а.
  _i3.Future<_i96.NearbyConfirmResult> confirmNearby({
    required int peerMessengerUserId,
  }) => caller.callServerEndpoint<_i96.NearbyConfirmResult>(
    'messenger',
    'confirmNearby',
    {'peerMessengerUserId': peerMessengerUserId},
  );

  /// **TASK52**: визитка пользователя глазами вызывающего — contacts-only
  /// поля вырезаны, если нет trust-связи (итер.1 — общая комната).
  /// null = визитки нет; несуществующий id / чужой tenant — тоже null
  /// (anti-enumeration). Rate-limit 120/мин на вызывающего.
  _i3.Future<_i97.ContactCardInfo?> getContactCard({
    required int messengerUserId,
  }) => caller.callServerEndpoint<_i97.ContactCardInfo?>(
    'messenger',
    'getContactCard',
    {'messengerUserId': messengerUserId},
  );

  /// **TASK52**: своя визитка целиком (включая contactsOnlyFields) —
  /// для редактора. null = ещё не создана.
  _i3.Future<_i98.ContactCard?> getMyContactCard() =>
      caller.callServerEndpoint<_i98.ContactCard?>(
        'messenger',
        'getMyContactCard',
        {},
      );

  /// **TASK52**: сохранить свою визитку (upsert). id/messengerUserId
  /// из [card] игнорируются — владелец всегда caller.
  _i3.Future<_i98.ContactCard> setMyContactCard({
    required _i98.ContactCard card,
  }) => caller.callServerEndpoint<_i98.ContactCard>(
    'messenger',
    'setMyContactCard',
    {'card': card},
  );

  /// **TASK52**: удалить свою визитку. Идемпотентно.
  _i3.Future<void> deleteMyContactCard() => caller.callServerEndpoint<void>(
    'messenger',
    'deleteMyContactCard',
    {},
  );

  /// **TASK63**: профиль контакта глазами текущего пользователя —
  /// публичные поля + приватные alias/заметка/метки viewer-а.
  _i3.Future<_i99.ContactProfileView> getContactProfile({
    required int contactMessengerUserId,
  }) => caller.callServerEndpoint<_i99.ContactProfileView>(
    'messenger',
    'getContactProfile',
    {'contactMessengerUserId': contactMessengerUserId},
  );

  /// **TASK63**: задать «своё имя» и/или заметку. null = не менять,
  /// пустая строка = очистить.
  _i3.Future<_i99.ContactProfileView> setContactMeta({
    required int contactMessengerUserId,
    String? customName,
    String? note,
  }) => caller.callServerEndpoint<_i99.ContactProfileView>(
    'messenger',
    'setContactMeta',
    {
      'contactMessengerUserId': contactMessengerUserId,
      'customName': customName,
      'note': note,
    },
  );

  /// **TASK63**: метки текущего пользователя.
  _i3.Future<List<_i100.ContactLabel>> listContactLabels() =>
      caller.callServerEndpoint<List<_i100.ContactLabel>>(
        'messenger',
        'listContactLabels',
        {},
      );

  /// **TASK63 итер.3**: все назначения меток текущего пользователя
  /// (для точек/счётчиков/клиентского фильтра на экране «Люди»).
  _i3.Future<List<_i101.ContactLabelAssignment>>
  listContactLabelAssignments() =>
      caller.callServerEndpoint<List<_i101.ContactLabelAssignment>>(
        'messenger',
        'listContactLabelAssignments',
        {},
      );

  /// **TASK63**: создать метку (имя 1..32, уникально per user, ≤100).
  _i3.Future<_i100.ContactLabel> createContactLabel({
    required String name,
    String? colorHex,
  }) => caller.callServerEndpoint<_i100.ContactLabel>(
    'messenger',
    'createContactLabel',
    {
      'name': name,
      'colorHex': colorHex,
    },
  );

  /// **TASK63**: переименовать/перекрасить метку.
  _i3.Future<_i100.ContactLabel> renameContactLabel({
    required int labelId,
    required String name,
    String? colorHex,
  }) => caller.callServerEndpoint<_i100.ContactLabel>(
    'messenger',
    'renameContactLabel',
    {
      'labelId': labelId,
      'name': name,
      'colorHex': colorHex,
    },
  );

  /// **TASK63**: удалить метку (снимется со всех контактов).
  _i3.Future<void> deleteContactLabel({required int labelId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'deleteContactLabel',
        {'labelId': labelId},
      );

  /// **TASK63**: повесить/снять метку с контакта (идемпотентно).
  _i3.Future<void> setContactLabelAssigned({
    required int labelId,
    required int contactMessengerUserId,
    required bool assigned,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setContactLabelAssigned',
    {
      'labelId': labelId,
      'contactMessengerUserId': contactMessengerUserId,
      'assigned': assigned,
    },
  );

  /// **TASK63**: контакты с меткой (директория; имена уже с alias-ами).
  _i3.Future<List<_i74.RoomParticipant>> listContactsByLabel({
    required int labelId,
  }) => caller.callServerEndpoint<List<_i74.RoomParticipant>>(
    'messenger',
    'listContactsByLabel',
    {'labelId': labelId},
  );

  /// **TASK45 фаза 1**: объектовая комната продукта. Идемпотентна по
  /// `(product, 'object', objectId)`. Имя комнаты = [name] (имя объекта,
  /// задаётся хостом-продуктом) — консистентно в `rooms.name` и Matrix
  /// `m.room.name`. Участники — [memberMessengerUserIds] (ответственный +
  /// куратор, резолвит titan) + бот продукта. Команда NSG НЕ добавляется
  /// (только по эскалации, фаза 2). Caller — создатель (owner).
  ///
  /// Обычно вызывается server-to-server из titan (сессия caller-а), но
  /// сигнатура — обычный аутентифицированный messenger-RPC.
  _i3.Future<_i83.RoomDetails> getOrCreateObjectRoom({
    required String productExternalKey,
    required String objectId,
    required String name,
    required List<int> memberMessengerUserIds,
  }) => caller.callServerEndpoint<_i83.RoomDetails>(
    'messenger',
    'getOrCreateObjectRoom',
    {
      'productExternalKey': productExternalKey,
      'objectId': objectId,
      'name': name,
      'memberMessengerUserIds': memberMessengerUserIds,
    },
  );

  /// **TASK43**: состав операторской команды продукта. Доступно только
  /// участникам команды (людям И боту продукта — бот ходит по своему
  /// bot-токену, который резолвится в его messengerUserId): используется
  /// SDK-экраном «Команда поддержки» (гейт по не-исключению) и RPC бота
  /// (список operator-MUID).
  ///
  /// Не-участник → [NotSupportTeamMemberException] (anti-enumeration: не
  /// раскрываем ни существование команды, ни её состав).
  /// [tenantExternalKey] — тенант продукта. Обязателен, когда смотрят
  /// ЧУЖОЙ тенант (платформенная админка): ключ продукта уникален только
  /// внутри тенанта, и без него сервер отдавал состав команды другого
  /// тенанта с тем же ключом (наблюдалось на проде).
  _i3.Future<_i102.SupportTeamView> getSupportTeam({
    required String productExternalKey,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'getSupportTeam',
    {
      'productExternalKey': productExternalKey,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK76**: создать команду поддержки продукта self-service —
  /// СОЗДАТЕЛЬ становится владельцем (`owner`) и дальше управляет составом,
  /// назначает других админов и подключает бота (модель «создатель канала =
  /// админ», как у бот-интеграций комнат). Для наших продуктов команды
  /// создаёт env-сид при старте — этот RPC для сторонних проектов.
  ///
  /// Throws: [ProductNotFoundForCallerException] (нет продукта в tenant-е
  /// caller-а), [NotSupportTeamMemberException] (команда уже есть и caller
  /// не в ней — anti-enumeration). Идемпотентно для участника существующей
  /// команды (вернёт её view).
  _i3.Future<_i102.SupportTeamView> createSupportTeam({
    required String productExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'createSupportTeam',
    {'productExternalKey': productExternalKey},
  );

  /// **TASK76**: сменить роль участника команды (`owner` ↔ `member`) —
  /// только владелец. «Назначение других администраторов»: повышенный
  /// участник тоже управляет составом. Понизить последнего владельца
  /// нельзя ([LastOwnerCannotDemoteException]). Возвращает обновлённый view.
  _i3.Future<_i102.SupportTeamView> setSupportTeamMemberRole({
    required String productExternalKey,
    required int targetMessengerUserId,
    required _i103.SupportTeamRole role,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'setSupportTeamMemberRole',
    {
      'productExternalKey': productExternalKey,
      'targetMessengerUserId': targetMessengerUserId,
      'role': role,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK43**: добавить оператора в команду по email — только владелец
  /// команды (`owner`). Возвращает обновлённый [SupportTeamView].
  ///
  /// Throws: [NotSupportTeamMemberException] (команды нет / caller не в
  /// ней), [NotSupportTeamOwnerException] (caller не owner),
  /// [PeerUnavailableException] (email не резолвится — оператор ещё не
  /// входил / нет аккаунта).
  _i3.Future<_i102.SupportTeamView> addSupportTeamMember({
    required String productExternalKey,
    required String email,
    int? tier,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'addSupportTeamMember',
    {
      'productExternalKey': productExternalKey,
      'email': email,
      'tier': tier,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **Добавить оператора ВЫБОРОМ из списка людей** — вместо ввода email.
  ///
  /// Email остаётся для внешних систем и для тех, кого в мессенджере ещё
  /// нет; внутри выбирать человека естественнее из списка, а не набирать
  /// строку, в которой можно опечататься.
  ///
  /// Throws как [addSupportTeamMember]; [PeerUnavailableException] — если
  /// пользователя с таким id нет.
  _i3.Future<_i102.SupportTeamView> addSupportTeamMemberById({
    required String productExternalKey,
    required int messengerUserId,
    int? tier,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'addSupportTeamMemberById',
    {
      'productExternalKey': productExternalKey,
      'messengerUserId': messengerUserId,
      'tier': tier,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK48**: сменить тир (уровень) участника команды — только owner.
  /// `tier` 1 = фронт-линия, 2 = эскалация. Затрагивает БУДУЩИЕ support-
  /// комнаты и эскалацию; уже открытые не трогаются. Возвращает обновлённый
  /// view. Throws как [addSupportTeamMember] (owner-gated).
  _i3.Future<_i102.SupportTeamView> setSupportTeamMemberTier({
    required String productExternalKey,
    required int targetMessengerUserId,
    required int tier,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'setSupportTeamMemberTier',
    {
      'productExternalKey': productExternalKey,
      'targetMessengerUserId': targetMessengerUserId,
      'tier': tier,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK48 iter2**: порог авто-эскалации команды в минутах — только
  /// owner. Читается sweep-джобом (`SupportEscalationSweepFutureCall`).
  /// Клампится сервером в [1, 10080]. Возвращает обновлённый view.
  _i3.Future<_i102.SupportTeamView> setSupportTeamTimeout({
    required String productExternalKey,
    required int minutes,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'setSupportTeamTimeout',
    {
      'productExternalKey': productExternalKey,
      'minutes': minutes,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK43**: убрать оператора из команды по messengerUserId — только
  /// владелец. Нельзя убрать последнего owner-а
  /// ([LastOwnerCannotDemoteException]). Возвращает обновлённый view.
  _i3.Future<_i102.SupportTeamView> removeSupportTeamMember({
    required String productExternalKey,
    required int targetMessengerUserId,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<_i102.SupportTeamView>(
    'messenger',
    'removeSupportTeamMember',
    {
      'productExternalKey': productExternalKey,
      'targetMessengerUserId': targetMessengerUserId,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK73**: выйти из команды поддержки самому («Покинуть команду»).
  /// В отличие от [removeSupportTeamMember] владельцем быть не нужно: уйти
  /// может каждый, кого позвали, — членство в команде это обязанность
  /// отвечать клиентам, а не привилегия, и удерживать в ней человека
  /// платформа не должна.
  ///
  /// Возвращает `void`, а не обновлённый view: caller после выхода уже не
  /// участник, и [getSupportTeam] ему тот же view законно не отдаст.
  ///
  /// Throws: [NotSupportTeamMemberException] (команды нет / caller не в
  /// ней), [LastOwnerCannotDemoteException] — последний владелец уйти не
  /// может, иначе команда осталась бы неуправляемой; сперва назначьте
  /// другого администратора ([setSupportTeamMemberRole]).
  _i3.Future<void> leaveSupportTeam({
    required String productExternalKey,
    String? tenantExternalKey,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'leaveSupportTeam',
    {
      'productExternalKey': productExternalKey,
      'tenantExternalKey': tenantExternalKey,
    },
  );

  /// **TASK45 фаза 1 п.5**: каталог ВСЕХ объектовых комнат продукта
  /// (entityType='object'), включая те, где caller ещё НЕ участник —
  /// команда NSG видит объектовые чаты «по запросу», не входя в них по
  /// умолчанию (см. §3.10). Gated: caller — член [SupportTeam] продукта,
  /// иначе [NotSupportTeamMemberException] (anti-enumeration).
  ///
  /// Каждая запись несёт флаг [ProductObjectRoom.viewerIsMember] («я уже
  /// вошёл?») — UI по нему решает: открыть сразу или сперва
  /// [joinProductRoom].
  _i3.Future<List<_i104.ProductObjectRoom>> listProductObjectRooms({
    required String productExternalKey,
  }) => caller.callServerEndpoint<List<_i104.ProductObjectRoom>>(
    'messenger',
    'listProductObjectRooms',
    {'productExternalKey': productExternalKey},
  );

  /// **TASK45 фаза 1 п.5**: войти в объектовую комнату продукта (член
  /// команды добавляет себя в membership + Matrix join). Идемпотентно.
  /// history_visibility=shared → вошедший видит ВСЮ прошлую переписку.
  /// Возвращает [RoomDetails] (как getRoom).
  ///
  /// Gated: caller — член команды продукта комнаты, [roomId] — объектовая
  /// комната. Иначе [NotSupportTeamMemberException] / [RoomUnavailableException].
  _i3.Future<_i83.RoomDetails> joinProductRoom({required int roomId}) =>
      caller.callServerEndpoint<_i83.RoomDetails>(
        'messenger',
        'joinProductRoom',
        {'roomId': roomId},
      );

  /// **TASK45 фаза 1 п.5**: выйти из объектовой комнаты продукта (член
  /// команды покидает чат, когда вопрос решён). Делегирует в
  /// [RoomService.leaveRoom] (TASK42). История сохраняется — повторный
  /// вход снова покажет всю переписку.
  _i3.Future<void> leaveProductRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'leaveProductRoom',
        {'roomId': roomId},
      );

  /// **TASK45 фаза 2**: подключить команду поддержки NSG к объектовому
  /// чату (кнопка «Обратиться к разработчикам», видна ВСЕМ участникам
  /// объектового чата). Добавляет ВСЕХ членов команды продукта в комнату
  /// (идемпотентно — уже вошедших пропускает) + системное сообщение
  /// «🛠 Подключена команда поддержки NSG» + push каждому НОВО добавленному.
  ///
  /// Доступен ЛЮБОМУ участнику комнаты. Throws:
  ///   * [RoomUnavailableException] — комната не существует / caller не
  ///     участник (anti-enumeration);
  ///   * [NotObjectRoomException] — комната не объектовая.
  _i3.Future<_i105.EscalationResult> escalateToSupportTeam({
    required int roomId,
  }) => caller.callServerEndpoint<_i105.EscalationResult>(
    'messenger',
    'escalateToSupportTeam',
    {'roomId': roomId},
  );

  /// **TASK48**: эскалировать SUPPORT-чат на следующий тир (кнопка
  /// «Позвать старшего», видна оператору-члену при
  /// `RoomDetails.canEscalateSupport`). Добавляет людей следующего непустого
  /// тира + системное сообщение + push. Конкурентно-безопасно. «Мягкие»
  /// отказы (выше никого / гонка) → no-op [EscalationResult]. Throws
  /// [RoomUnavailableException], если caller не участник комнаты.
  _i3.Future<_i105.EscalationResult> escalateSupportRoom({
    required int roomId,
  }) => caller.callServerEndpoint<_i105.EscalationResult>(
    'messenger',
    'escalateSupportRoom',
    {'roomId': roomId},
  );

  /// Заглушить комнату до момента `mutedUntil` (либо `now +
  /// muteForSeconds`). Один из двух параметров обязателен; оба
  /// одновременно — error.
  ///
  /// Для «mute навсегда» передайте `mutedUntil: RoomService
  /// .kMuteForever` (`DateTime.utc(9999, 1, 1)`).
  ///
  /// Для unmute — sugar [unmuteRoom] (или прямой вызов с обоими
  /// параметрами `null`).
  _i3.Future<void> muteRoom({
    required int roomId,
    DateTime? mutedUntil,
    int? muteForSeconds,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'muteRoom',
    {
      'roomId': roomId,
      'mutedUntil': mutedUntil,
      'muteForSeconds': muteForSeconds,
    },
  );

  /// **Персональное имя комнаты (2026-07-13)**: видит только вызывающий
  /// (membership per-viewer). Пустая строка = сброс. trim ≤64. Высший
  /// приоритет имени в списке чатов/заголовке.
  _i3.Future<void> setRoomCustomName({
    required int roomId,
    required String customName,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setRoomCustomName',
    {
      'roomId': roomId,
      'customName': customName,
    },
  );

  /// **Write-ban (2026-07-13)**: запретить/разрешить участнику писать в
  /// комнату (остаётся читателем). [untilSeconds] = длительность от
  /// «сейчас»; null при [banned]=true — навсегда. [banned]=false —
  /// снять. Caller — admin/owner (guards в RoomAdminService).
  _i3.Future<void> setWriteBan({
    required int roomId,
    required int targetMessengerUserId,
    required bool banned,
    int? untilSeconds,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setWriteBan',
    {
      'roomId': roomId,
      'targetMessengerUserId': targetMessengerUserId,
      'banned': banned,
      'untilSeconds': untilSeconds,
    },
  );

  /// Sugar над [muteRoom] с `mutedUntil: null`.
  _i3.Future<void> unmuteRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'unmuteRoom',
        {'roomId': roomId},
      );

  /// **issue #253**: закрепить чат наверху своего списка (per-user).
  /// Idempotent. Больше [RoomService.maxPinnedRooms] —
  /// [PinnedRoomsLimitException].
  _i3.Future<void> pinRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'pinRoom',
        {'roomId': roomId},
      );

  /// **issue #253**: открепить чат. Idempotent.
  _i3.Future<void> unpinRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'unpinRoom',
        {'roomId': roomId},
      );

  /// Архивировать комнату для viewer-а (per-user state). Idempotent.
  _i3.Future<void> archiveRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'archiveRoom',
        {'roomId': roomId},
      );

  /// Restore из archive. Idempotent.
  _i3.Future<void> unarchiveRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'unarchiveRoom',
        {'roomId': roomId},
      );

  /// **TASK75 §3**: «закрыть» support-чат у текущего оператора — скрыть до
  /// следующего сообщения заявителя (per-user, `dismissedUntilMessage`).
  /// Тикет/комната не закрываются; авто-возврат — на сообщение заявителя
  /// (`RoomService.resetSupportDismissForRequesterMessage`). Idempotent.
  _i3.Future<void> dismissRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'dismissRoom',
        {'roomId': roomId},
      );

  /// Покинуть комнату. Для direct chat — после leave + новый
  /// `createDirect(peer)` создаст fresh Matrix room (Telegram-style;
  /// см. `RoomService.leaveRoom` doc).
  ///
  /// Other participants получают `MessengerEventType.membershipLeft`
  /// через свой `userEventStream` (Matrix sync пропагирует
  /// `m.room.member` event). Cross-device: alice's other devices
  /// тоже получают.
  _i3.Future<void> leaveRoom({required int roomId}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'leaveRoom',
        {'roomId': roomId},
      );

  /// Список products в которых у viewer есть >=1 RoomMembership.
  /// Используется в SDK ProductFilter dropdown (standalone mode).
  /// Не фильтруется по `archived` — dropdown включает все products
  /// независимо от текущего archive-tab.
  _i3.Future<List<_i106.Product>> getAvailableProducts() =>
      caller.callServerEndpoint<List<_i106.Product>>(
        'messenger',
        'getAvailableProducts',
        {},
      );

  /// Записать presence-состояние ТЕКУЩЕГО пользователя в Redis-кэш с
  /// TTL. SDK вызывает при открытии ChatScreen, при сворачивании app-а,
  /// и каждые ~25 сек как heartbeat. Используется
  /// `PushRoutingService` (TASK20) для foreground suppression.
  _i3.Future<void> setPresence({
    int? currentRoomId,
    required bool foreground,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setPresence',
    {
      'currentRoomId': currentRoomId,
      'foreground': foreground,
    },
  );

  /// Прочитать presence-состояние любого пользователя в том же tenant-е,
  /// что и caller (читать чужой presence — нормальный сценарий: UI
  /// «онлайн ли собеседник»). Возвращает `null`:
  ///   * если TTL истёк (клиент офлайн);
  ///   * если запись не существует (юзер никогда не пинговался);
  ///   * **если target-юзер в другом tenant-е** — silent null,
  ///     не отличимый от offline. Это anti-enumeration: иначе атакующий
  ///     по разнице ответа `null` (нет) vs typed-exception (есть, но
  ///     в другом tenant) скрейпил бы id-пространство. См. ревью
  ///     7d545ff п.2.
  _i3.Future<_i107.PresenceState?> getPresence({
    required int messengerUserId,
  }) => caller.callServerEndpoint<_i107.PresenceState?>(
    'messenger',
    'getPresence',
    {'messengerUserId': messengerUserId},
  );

  /// **TASK20-Phase2 Chunk 4**: получить notification preferences
  /// текущего user-а. Используется SDK [NsgMessengerSettings] для
  /// initial load + после `setNotificationSettings` round-trip.
  /// Default-ы из `MessengerUser` schema (`showMessagePreview=true`).
  _i3.Future<_i108.NotificationSettings> getNotificationSettings() =>
      caller.callServerEndpoint<_i108.NotificationSettings>(
        'messenger',
        'getNotificationSettings',
        {},
      );

  /// **TASK61 «Проверить пуш»**: ставит тестовый пуш ТЕКУЩЕМУ пользователю
  /// на все его устройства с задержкой (10с — чтобы успеть свернуть/закрыть
  /// приложение и проверить доставку в обоих состояниях). Возвращает
  /// [PushTestResult] сразу: сколько устройств и через каких провайдеров
  /// (`fcm`/`rustore`/...) придёт пуш — клиент это показывает пользователю.
  ///
  /// Сам пуш доставляет [PushTestFutureCall] (обходит фильтры
  /// `PushRoutingService`: тест шлём себе же, mute/foreground подавлять не
  /// нужно). Если у пользователя нет push-устройств (нет токена / desktop /
  /// web) — `deviceCount == 0`, FutureCall не планируется.
  _i3.Future<_i109.PushTestResult> testPush() =>
      caller.callServerEndpoint<_i109.PushTestResult>(
        'messenger',
        'testPush',
        {},
      );

  /// **TASK20-Phase2 Chunk 4**: обновить notification preferences.
  /// `showMessagePreview` — required (snapshot semantics).
  /// **B11**: `sendReadReceipts` nullable — `null` от старого клиента =
  /// «не менять» (оставляем текущее значение колонки).
  /// **Settings**: `discoverable` nullable — те же семантики (приватность
  /// «можно ли найти в поиске»).
  _i3.Future<void> setNotificationSettings({
    required bool showMessagePreview,
    bool? sendReadReceipts,
    bool? discoverable,
    String? whoCanMessageMe,
    bool? showCardsOnCall,
    bool? presenceHidden,
  }) => caller.callServerEndpoint<void>(
    'messenger',
    'setNotificationSettings',
    {
      'showMessagePreview': showMessagePreview,
      'sendReadReceipts': sendReadReceipts,
      'discoverable': discoverable,
      'whoCanMessageMe': whoCanMessageMe,
      'showCardsOnCall': showCardsOnCall,
      'presenceHidden': presenceHidden,
    },
  );

  /// **TASK64**: все языковые версии своего профиля (для редактора).
  _i3.Future<List<_i110.ProfileTranslation>> listMyProfileTranslations() =>
      caller.callServerEndpoint<List<_i110.ProfileTranslation>>(
        'messenger',
        'listMyProfileTranslations',
        {},
      );

  /// **TASK64**: локаль базового профиля (`null` — не указана). Редактор
  /// подписывает ею чип «По умолчанию·<локаль>»; отдельным RPC, а не
  /// полем сессии, потому что `setDefaultProfileLocale` её меняет прямо
  /// в редакторе — снимок сессии протух бы сразу.
  _i3.Future<String?> myProfileLocale() => caller.callServerEndpoint<String?>(
    'messenger',
    'myProfileLocale',
    {},
  );

  /// **TASK64**: удалить языковую версию профиля целиком (long-press по
  /// чипу → «Удалить перевод»). Идемпотентно.
  _i3.Future<void> deleteProfileTranslation({required String locale}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'deleteProfileTranslation',
        {'locale': locale},
      );

  /// **TASK64**: записать языковую версию профиля. null = не менять,
  /// пустая строка = очистить; полностью пустая версия удаляется
  /// (возврат null).
  _i3.Future<_i110.ProfileTranslation?> setProfileTranslation({
    required String locale,
    String? displayName,
    String? about,
    String? jobTitle,
    String? company,
  }) => caller.callServerEndpoint<_i110.ProfileTranslation?>(
    'messenger',
    'setProfileTranslation',
    {
      'locale': locale,
      'displayName': displayName,
      'about': about,
      'jobTitle': jobTitle,
      'company': company,
    },
  );

  /// **TASK64**: пометить язык профилем по умолчанию — перевод
  /// копируется в базовые поля (их видят legacy-пути), прежняя база
  /// сохраняется переводом старой локали. Best-effort синк имени в
  /// Matrix-профиль.
  _i3.Future<void> setDefaultProfileLocale({required String locale}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'setDefaultProfileLocale',
        {'locale': locale},
      );

  /// **TASK64**: локаль интерфейса смотрящего — SDK сообщает на старте;
  /// по ней сервер выбирает языковые версии чужих профилей.
  _i3.Future<void> setUiLocale({required String locale}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'setUiLocale',
        {'locale': locale},
      );

  /// **issue #127**: выбранный человеком язык интерфейса. Источник правды —
  /// сервер: выбор едет за человеком на новое устройство, а не остаётся на
  /// том, где его сделали.
  ///
  /// `null` — выбора нет (новый аккаунт, старый клиент): приложение берёт
  /// системную локаль. Это НЕ то же самое, что `ru`: «системный» — тоже
  /// выбор, и подменять его конкретным языком нельзя.
  _i3.Future<String?> myUiLocale() => caller.callServerEndpoint<String?>(
    'messenger',
    'myUiLocale',
    {},
  );

  /// **Settings (Профиль и Настройки)**: сменить отображаемое имя.
  /// Обновляет `MessengerUser.displayName` (то, что видно в чатах) +
  /// best-effort синк в Matrix-профиль + зеркалит в `EmailAccount.
  /// displayName` (для multi-account roster и будущих логинов). Валидация
  /// 1..50 символов после trim.
  _i3.Future<void> setDisplayName({required String displayName}) =>
      caller.callServerEndpoint<void>(
        'messenger',
        'setDisplayName',
        {'displayName': displayName},
      );

  /// **Временный maintenance-endpoint**: backfill серверного
  /// `message_index` из существующей Matrix-истории всех active-комнат.
  /// Главный агент вызывает это ОДИН раз после деплоя, чтобы поиск нашёл
  /// уже отправленные (до включения индексации) сообщения.
  ///
  /// Возвращает map `matrixRoomId → indexed count` (`-1` = ошибка для
  /// этой комнаты, `0` = нет member-а с Matrix-токеном / пусто).
  ///
  /// **Guard**: caller должен (а) быть аутентифицирован messenger-токеном
  /// И (б) его email — в allowlist-е `SEARCH_INDEX_ADMIN_EMAILS`
  /// (comma-separated env). Если env пуст — endpoint disabled (бросает
  /// [MessengerNotAuthenticatedException]), чтобы случайно не открыть
  /// дорогую операцию всем. Защита намеренно простая — это temporary
  /// maintenance, не постоянная админка.
  _i3.Future<Map<String, int>> adminBackfillSearchIndex() =>
      caller.callServerEndpoint<Map<String, int>>(
        'messenger',
        'adminBackfillSearchIndex',
        {},
      );
}

/// **Issue #49 (открытая платформа ботов)**: self-service «Мои боты» для
/// ОБЫЧНОГО пользователя — в отличие от [BotAdminEndpoint]
/// (BOT_ADMIN_EMAILS, все боты tenant-а) здесь нет админ-гейта, а скоуп —
/// только СВОИ боты, по совпадению email caller-а с `bots.ownerEmail`.
///
/// Авторизация каждого метода:
///   1. messenger-токен ([requireMessengerUserId]);
///   2. email caller-а через [AdminEmailGate.emailOf] (IdentityMapping →
///      EmailAccount; у бота/ghost-а email-а нет → отказ: бот не может
///      владеть ботами);
///   3. для методов с botId — `bot.ownerEmail == email` (case-insensitive).
///      Чужой/несуществующий botId → ОДИН И ТОТ ЖЕ
///      [BotNotFoundException] (anti-enumeration: перебором id нельзя
///      выяснить, какие боты существуют).
///
/// Создание ограничено [BotService.maxBotsPerOwner] (превышение —
/// типизированный [BotLimitExceededException] с человекочитаемым лимитом);
/// админ-путь лимита не имеет. `accessToken` наружу отдаётся только в
/// ответах [create]/[rotateToken] — как в админке.
/// {@category Endpoint}
class EndpointMyBots extends _i2.EndpointRef {
  EndpointMyBots(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'myBots';

  /// Свои боты. `accessToken` зануляется — credential виден один раз, в
  /// ответе [create]/[rotateToken] (то же правило, что в админке: иначе
  /// токены уезжали бы на клиента при каждом открытии списка).
  _i3.Future<List<_i8.Bot>> list() => caller.callServerEndpoint<List<_i8.Bot>>(
    'myBots',
    'list',
    {},
  );

  /// Создать своего бота. `ownerEmail` НЕ параметр — всегда email caller-а
  /// (иначе можно было бы вешать ботов на чужой лимит и отдавать чужому
  /// владельцу управление). Tenant — tenant caller-а, product-привязки нет.
  ///
  /// [capabilities] — CSV грантов (`send_messages,manage_room`);
  /// [discoverable] — виден ли бот в поиске (дефолт false: публичность —
  /// осознанный выбор).
  ///
  /// **TASK77 итер.2**: [readMode] — `read_addressed` (дефолт) либо
  /// `read_all`. Дефолт приватный: бот, которого владелец позовёт в чужую
  /// группу, по умолчанию видит только обращения к себе.
  ///
  /// Возвращаемый [Bot] несёт `accessToken` — показать владельцу ОДИН раз.
  _i3.Future<_i8.Bot> create({
    required String name,
    required String capabilities,
    required bool discoverable,
    required String readMode,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'myBots',
    'create',
    {
      'name': name,
      'capabilities': capabilities,
      'discoverable': discoverable,
      'readMode': readMode,
    },
  );

  /// **TASK77 итер.2**: режим чтения своего бота — `read_addressed`
  /// (только обращения) либо `read_all` (вся переписка комнат бота).
  /// Смена пишется в аудит.
  ///
  /// **TASK77 итер.3**: ответ несёт
  /// [BotReadModeResult.unboundSubscriptionCount] — сколько webhook-подписок
  /// БЕЗ `botId` покрывают комнаты бота. При `read_addressed` это ровно те
  /// каналы, где privacy mode не сработает; владелец должен узнать об этом
  /// в момент переключения, а не постфактум.
  _i3.Future<_i9.BotReadModeResult> setReadMode({
    required int botId,
    required String readMode,
  }) => caller.callServerEndpoint<_i9.BotReadModeResult>(
    'myBots',
    'setReadMode',
    {
      'botId': botId,
      'readMode': readMode,
    },
  );

  /// **TASK77 итер.3**: описание своего бота — то, что человек читает в
  /// каталоге и в карточке ПЕРЕД тем, как пустить программу в свою группу.
  /// Пустая строка стирает описание. Пишется в аудит.
  _i3.Future<_i8.Bot> setDescription({
    required int botId,
    required String description,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'myBots',
    'setDescription',
    {
      'botId': botId,
      'description': description,
    },
  );

  /// Ротация credential-а своего бота: новый `accessToken`, прежние
  /// отозваны немедленно. Ответ несёт новый токен — показать ОДИН раз.
  _i3.Future<_i8.Bot> rotateToken({required int botId}) =>
      caller.callServerEndpoint<_i8.Bot>(
        'myBots',
        'rotateToken',
        {'botId': botId},
      );

  /// Kill-switch своего бота.
  _i3.Future<_i8.Bot> setEnabled({
    required int botId,
    required bool enabled,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'myBots',
    'setEnabled',
    {
      'botId': botId,
      'enabled': enabled,
    },
  );

  /// Видимость своего бота в поиске (`searchUsers`). Выключено — бота
  /// нельзя найти и позвать в чужую комнату; уже созданные membership-ы
  /// не трогаются (отзыв — [removeFromRoom]).
  _i3.Future<_i8.Bot> setDiscoverable({
    required int botId,
    required bool discoverable,
  }) => caller.callServerEndpoint<_i8.Bot>(
    'myBots',
    'setDiscoverable',
    {
      'botId': botId,
      'discoverable': discoverable,
    },
  );

  /// Комнаты своего бота — владелец видит, куда бота позвали (добавление
  /// discoverable-бота свободно, контроль постфактум: этот список +
  /// [removeFromRoom]).
  _i3.Future<List<_i11.RoomSummary>> listRooms({required int botId}) =>
      caller.callServerEndpoint<List<_i11.RoomSummary>>(
        'myBots',
        'listRooms',
        {'botId': botId},
      );

  /// Отозвать своего бота из комнаты [roomId]: Matrix-leave от имени бота
  /// + удаление membership + аудит. Идемпотентно.
  _i3.Future<void> removeFromRoom({
    required int botId,
    required int roomId,
  }) => caller.callServerEndpoint<void>(
    'myBots',
    'removeFromRoom',
    {
      'botId': botId,
      'roomId': roomId,
    },
  );

  /// Журнал своего бота, свежие сверху: создание, ротации, вкл/выкл,
  /// видимость, добавления/отзывы из комнат, `capability_denied`. Тот же
  /// формат, что в админке ([BotAdminEndpoint.listAuditEvents]), — SDK
  /// переиспользует один UI аудита.
  _i3.Future<List<_i10.BotAuditEvent>> listAuditEvents({
    required int botId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i10.BotAuditEvent>>(
    'myBots',
    'listAuditEvents',
    {
      'botId': botId,
      'limit': limit,
    },
  );
}

/// **TASK91 (issue #65) + TASK72**: объявления, которые заводит СЕРВЕР
/// ПРОДУКТА, а не оператор платформы.
///
/// **Зачем понадобилось.** Объявление (`AnnouncementAdminEndpoint`) до сих
/// пор заводил только человек из списка админских почт. Для предупреждения о
/// работах на нашей стороне этого хватало: работы планируем мы. Но продукт
/// хочет рассказывать СВОИМ пользователям о СВОИХ новостях — вышла функция,
/// появилась услуга, — и в этом сценарии оператор платформы лишний: он не
/// знает ни поводов, ни расписания продукта, а держать канал «напишите нам,
/// мы заведём» означает, что объявление выйдет через неделю после релиза.
///
/// **Пара с рассылкой уведомлений.** Механика у продукта из двух ходов:
/// `productNotification/send` даёт охват («откройте приложение»), объявление
/// показывает содержательный текст и кнопку при входе. Поэтому и ключ тот
/// же, и вход устроен так же — см. [ProductApiAuth].
///
/// **ВАЖНО про сопровождающий push.** Уровень срочности у такого
/// уведомления — `active` (или поле не задано). Канал Android выводится из
/// срочности, и `timeSensitive`/`critical` уводят push в канал ТРЕВОГ
/// `nsg_alarms` (TASK_TITAN_PRODUCT_PUSH01 §4.1). Реклама, приехавшая в
/// канал тревог, кончается тем, что человек выключает канал — и вместе с
/// рекламой перестаёт получать охранные тревоги. Здесь этого не проверить:
/// срочность задаётся в другой ручке. Поэтому сказано вслух и здесь, и в
/// документации.
///
/// **Границы, отличающие этот вход от админского:**
///
///   * адресация внутри продукта — по желанию: [create] принимает список
///     `externalUserIds` (те же идентификаторы, что у
///     `productNotification/send`), пустой или отсутствующий означает «всем
///     пользователям продукта». Тенант и продукт при этом остаются жёсткой
///     границей: адресный список сужает аудиторию ВНУТРИ своего продукта и
///     не может её расширить;
///   * объявление заводится ТОЛЬКО для пары «свой тенант + свой продукт».
///     `productId = null` («всем приложениям тенанта») продукту недоступен
///     в принципе: [productExternalKey] обязателен, и пустым его не сделать.
///     Иначе один продукт разослал бы объявление пользователям чужого
///     приложения в том же тенанте — а тенант у Титана общий на несколько
///     приложений;
///   * видит и снимает продукт только СВОИ объявления
///     ([AnnouncementService.isOwnedByProduct]). Объявления тенанта не
///     показываются ему даже в списке: иначе одно приложение сможет снять
///     предупреждение о работах у всех остальных;
///   * удаления нет вовсе — только выключатель. Отметки о просмотре и след
///     в аудите обязаны пережить отзыв объявления;
///   * правки текста нет намеренно. Объявление, которое часть людей уже
///     прочитала, «переписать» невозможно: получились бы две правды, и мы
///     бы не знали, кто какую видел. Снять и завести новое — единственный
///     честный путь, и он же ровно то, что описано в документации.
///
/// **Чего эта граница НЕ делает, и это надо назвать вслух.** Секрет —
/// тенанта, а не продукта (унаследовано от выдачи connect-токенов и от
/// рассылки push: второго секрета нет). Значит, тот, у кого есть секрет
/// тенанта, может назвать в [create] любой продукт СВОЕГО тенанта — сервер
/// не знает, какое из приложений тенанта его позвало, и узнать не может.
/// Ручка ограничивает АДРЕСАЦИЮ (`productId` пустым не бывает, чужой тенант
/// недостижим), а не различает вызывающих внутри тенанта. Разделение
/// секретов по продуктам — отдельная работа, общая для всех продуктовых
/// ручек, а не для этой одной.
/// {@category Endpoint}
class EndpointProductAnnouncement extends _i2.EndpointRef {
  EndpointProductAnnouncement(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'productAnnouncement';

  /// **Завести объявление своему продукту.**
  ///
  /// [kind] `text` — показать текст и закрыть; `route` — предложить открыть
  /// экран приложения ([route] + [payloadJson]); `link` — предложить открыть
  /// ВНЕШНИЙ адрес ([url]). Маршрут сервер не разбирает и не проверяет: он в
  /// терминах продукта, и знать чужие пути серверу не положено. У [url],
  /// наоборот, проверяется схема — его открывает сам SDK, и `javascript:` в
  /// этом поле уводит человека не туда (см. [AnnouncementService.isOpenableUrl]).
  ///
  /// [body] — markdown (тот же subset, что в пузырях чата).
  ///
  /// **[externalUserIds] — кому.** Пусто или не задано — каждому
  /// пользователю продукта, как было до появления адресации. Список — только
  /// названным людям; идентификаторы те же, что у
  /// `productNotification/send`, поэтому обе половины одной кампании
  /// адресуются одним и тем же списком.
  ///
  /// Ради этого адресация и понадобилась: до неё посмотреть свою рассылку на
  /// собственном телефоне было нечем — объявление той же кампании видели все,
  /// кто откроет приложение, и рекламу приходилось выкатывать вслепую сразу
  /// на всех.
  ///
  /// Тех, кого мы пока не знаем, ответ называет поимённо
  /// ([ProductAnnouncementView.unknownRecipients]) — и это не отказ:
  /// объявление ждёт, и человек, поставивший приложение позже, увидит его
  /// при первом входе.
  ///
  /// **Повтор безопасен.** Дословно такой же вызов, пока прежнее объявление
  /// живо, возвращает ЕГО, а не заводит второе: клиентский таймаут при
  /// успешной вставке у нас иначе показал бы людям одно и то же дважды
  /// (см. [AnnouncementService.findLiveDuplicate]).
  ///
  /// Отказы:
  ///   * [InvalidTokenException] `reason='send_denied'` — не тот секрет, не
  ///     тот тенант. Причина одна на все случаи (anti-enumeration);
  ///   * [ProductNotFoundException] — секрет верный, продукта с таким
  ///     ключом в тенанте нет;
  ///   * [InvalidNotificationException] `reason` — кривой вход:
  ///     `unknown_kind`, `empty_content`, `text_too_long`, `route_required`,
  ///     `url_required`, `url_invalid`, `too_many_recipients`,
  ///     `blank_recipient`, `invalid_period`, `already_expired`,
  ///     `too_many_active`;
  ///   * [RateLimitExceededException] `operation='product_announcement_create'`
  ///     — чаще 10 заведений в час.
  _i3.Future<_i111.ProductAnnouncementView> create({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required String title,
    required String body,
    String? kind,
    String? route,
    String? payloadJson,
    String? url,
    List<String>? externalUserIds,
    String? severity,
    DateTime? startsAt,
    DateTime? expiresAt,
  }) => caller.callServerEndpoint<_i111.ProductAnnouncementView>(
    'productAnnouncement',
    'create',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'title': title,
      'body': body,
      'kind': kind,
      'route': route,
      'payloadJson': payloadJson,
      'url': url,
      'externalUserIds': externalUserIds,
      'severity': severity,
      'startsAt': startsAt,
      'expiresAt': expiresAt,
    },
    authenticated: false,
  );

  /// **Свои объявления — все, включая снятые и протухшие.**
  ///
  /// Нужна не для отчётности, а чтобы было чем отзывать: `id` продукт
  /// получает при заведении, но сервер продукта, потерявший свою запись
  /// (перезапуск, чужая машина, заведено вручную curl-ом), иначе останется
  /// без единственного ключа к [setEnabled]. Она же показывает, сколько
  /// объявлений живо — до того, как заведение упрётся в потолок.
  ///
  /// **Объявлений тенанта здесь нет.** Их заводит оператор платформы для
  /// всех приложений тенанта; показывать их одному продукту значит
  /// рассказывать ему, что происходит у соседей по тенанту.
  _i3.Future<List<_i111.ProductAnnouncementView>> list({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
  }) => caller.callServerEndpoint<List<_i111.ProductAnnouncementView>>(
    'productAnnouncement',
    'list',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
    },
    authenticated: false,
  );

  /// **Снять своё объявление с показа или вернуть его.**
  ///
  /// Обязательная половина: без неё ошибочную рассылку нечем отозвать —
  /// объявление висело бы до `expiresAt`, а если срок не задан, то вечно, и
  /// единственным выходом было бы письмо оператору платформы.
  ///
  /// Выключение, а не удаление: отметки о просмотре целы, и при повторном
  /// включении никто не увидит объявление дважды.
  ///
  /// **Чужое объявление неотличимо от несуществующего** — оба дают
  /// [InvalidNotificationException] `reason='not_found'`. Иначе подбором id
  /// выясняется, что есть у соседей по тенанту, а заодно объявление тенанта
  /// (`productId = null`) выдало бы себя ответом «есть, но не твоё».
  _i3.Future<_i111.ProductAnnouncementView> setEnabled({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required int id,
    required bool enabled,
  }) => caller.callServerEndpoint<_i111.ProductAnnouncementView>(
    'productAnnouncement',
    'setEnabled',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'id': id,
      'enabled': enabled,
    },
    authenticated: false,
  );
}

/// **TASK72**: S2S-endpoint приёма продуктовых уведомлений. Продукт-
/// сервер (за NAT, без публичного TLS) делает один вызов [send] —
/// nsg_connect резолвит устройства адресатов по своему реестру токенов и
/// доставляет через свою push-инфру.
///
/// Авторизация — per-tenant serviceSecret (тот же TASK78-секрет, которым
/// продукт авторизует выдачу connect-токенов; sha256-хэш в
/// `Tenant.connectServiceSecretHash`, сравнение constant-time + grace
/// ротации). Секрет — в ТЕЛЕ запроса (Serverpod RPC = POST), в query и в
/// логи не попадает. [unauthenticatedClientCall]: вызывающий — продукт-
/// сервер, messenger-сессии у него нет (образец [ConnectTokenEndpoint]).
///
/// **collapseKey/priority/ttl** (TASK72) пробрасываются в FCM: `PushPayload`
/// их несёт, `FcmPushAdapter` кладёт `android.collapse_key/priority/ttl` +
/// APNs `apns-collapse-id/apns-priority`. У чат/звонковых пушей поля `null` —
/// поведение не меняется. Live-события (счёт матча) так не копятся и не
/// доезжают протухшими.
/// {@category Endpoint}
class EndpointProductNotification extends _i2.EndpointRef {
  EndpointProductNotification(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'productNotification';

  /// Разослать одно продуктовое уведомление списку адресатов (batch).
  ///
  /// Отказы: [InvalidTokenException] `reason='send_denied'` на любую
  /// проблему авторизации (anti-enumeration, причина — в server-логе);
  /// [ProductNotFoundException] — только после успешной проверки секрета;
  /// [RateLimitExceededException] — флуд/серия неверных секретов;
  /// [InvalidNotificationException] `reason=<validation>` — кривой вход
  /// (пустой список, пустой контент, слишком длинно). Валидация — до
  /// любых обращений в БД, продукту отдаём внятную причину (не секрет).
  _i3.Future<_i112.ProductNotificationSendResult> send({
    required String tenantExternalKey,
    required String productExternalKey,
    required String serviceSecret,
    required List<String> externalUserIds,
    required String title,
    required String body,
    required String idempotencyKey,
    Map<String, String>? data,
    String? collapseKey,
    String? priority,
    int? ttlSeconds,
    String? interruptionLevel,
  }) => caller.callServerEndpoint<_i112.ProductNotificationSendResult>(
    'productNotification',
    'send',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'serviceSecret': serviceSecret,
      'externalUserIds': externalUserIds,
      'title': title,
      'body': body,
      'idempotencyKey': idempotencyKey,
      'data': data,
      'collapseKey': collapseKey,
      'priority': priority,
      'ttlSeconds': ttlSeconds,
      'interruptionLevel': interruptionLevel,
    },
    authenticated: false,
  );
}

/// **TASK60 (Connect Pulse)**: управление мониторингом — папки, мониторы,
/// правила алертов, инциденты (ack), realtime-стрим статусов.
///
/// **TASK79 — роль-модель.** До неё гейтом был один env-allowlist на весь
/// тенант: доступ выдавался командой платформы через рестарт контейнера, и
/// был бинарным — либо всё дерево с правом удалять чужое, либо ничего.
/// Теперь как в комнатах: создал объект → ты его `owner` → сам решаешь, кто
/// его видит. Роли `owner` / `admin` / `viewer`, наследование вниз по
/// папкам, `PULSE_ADMIN_EMAILS` остаётся супер-админом платформы.
///
/// **Anti-enumeration**: любой отказ — один и тот же
/// [MessengerNotAuthenticatedException], в том числе для несуществующих
/// объектов. Снаружи «нет доступа» и «не существует» неразличимы, иначе по
/// коду ошибки перебирались бы id чужих мониторов.
/// {@category Endpoint}
class EndpointPulse extends _i2.EndpointRef {
  EndpointPulse(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pulse';

  /// Живые события дашборда: переходы статусов, инциденты.
  /// Дашборд перечитывает узел из `event.monitor` без refetch дерева.
  ///
  /// **TASK79 п.4 — фильтрация по доступу.** Канал остаётся один на тенант
  /// (шина дешевле, чем канал на монитор), но события чужих мониторов
  /// отсекаются ДО сокета: прятать их в UI означало бы отдавать их всем,
  /// кто откроет devtools.
  ///
  /// **issue #142: снимок ПЕРЕЧИТЫВАЕТСЯ, а не живёт до переподключения.**
  /// Раньше он брался один раз при подписке, и расчёт был на переподписку
  /// («UI и так переоткрывает стрим при refetch дерева»). Расчёт не
  /// оправдался: refetch никто не запускал — о смене прав клиенту не
  /// сообщали вовсе. Хуже того, снимок устаревал в ОБЕ стороны, и это уже
  /// не косметика: после ОТЗЫВА прав человек продолжал получать события по
  /// чужим мониторам, пока держал соединение, а живут эти стримы минутами.
  _i3.Stream<_i113.PulseEvent> statusStream() =>
      caller.callStreamingServerEndpoint<
        _i3.Stream<_i113.PulseEvent>,
        _i113.PulseEvent
      >(
        'pulse',
        'statusStream',
        {},
        {},
      );

  /// Дерево папок глазами каллера: только доступные.
  ///
  /// Плюс папки-ПРЕДКИ доступных объектов, даже если членства на них нет.
  /// Без них монитор, которым с тобой поделились, лежал бы в невидимой
  /// папке и просто не отрисовался бы в дереве (клиент кладёт монитор под
  /// `folderId`, которого нет в списке). Такая папка приходит без роли в
  /// `listMyAccess` → UI рисует её как путь, без кнопок управления.
  _i3.Future<List<_i114.PulseFolder>> listFolders() =>
      caller.callServerEndpoint<List<_i114.PulseFolder>>(
        'pulse',
        'listFolders',
        {},
      );

  /// Создать папку. Доступно любому пользователю тенанта (как завести
  /// комнату); создатель становится `owner`.
  _i3.Future<_i114.PulseFolder> createFolder({
    required String name,
    int? parentId,
  }) => caller.callServerEndpoint<_i114.PulseFolder>(
    'pulse',
    'createFolder',
    {
      'name': name,
      'parentId': parentId,
    },
  );

  _i3.Future<_i114.PulseFolder> renameFolder({
    required int id,
    required String name,
  }) => caller.callServerEndpoint<_i114.PulseFolder>(
    'pulse',
    'renameFolder',
    {
      'id': id,
      'name': name,
    },
  );

  /// Удаление только пустой папки (без подпапок/мониторов) — иначе
  /// ArgumentError. Осознанное MVP-упрощение вместо каскада/репарентинга.
  /// Требует `owner`: удалить сам объект может только владелец.
  _i3.Future<void> deleteFolder({required int id}) =>
      caller.callServerEndpoint<void>(
        'pulse',
        'deleteFolder',
        {'id': id},
      );

  _i3.Future<List<_i115.PulseMonitor>> listMonitors() =>
      caller.callServerEndpoint<List<_i115.PulseMonitor>>(
        'pulse',
        'listMonitors',
        {},
      );

  /// Создать монитор → beat-токен + готовый URL (показать один раз).
  /// Доступно любому пользователю тенанта; создатель становится `owner`.
  _i3.Future<_i116.PulseMonitorCreated> createMonitor({
    required String name,
    int? folderId,
    required int periodSeconds,
    required int graceSeconds,
  }) => caller.callServerEndpoint<_i116.PulseMonitorCreated>(
    'pulse',
    'createMonitor',
    {
      'name': name,
      'folderId': folderId,
      'periodSeconds': periodSeconds,
      'graceSeconds': graceSeconds,
    },
  );

  /// Ротация beat-токена (тот же монитор; старый токен мёртв немедленно).
  ///
  /// **TASK79 п.7 — только `admin+`.** Сам токен после создания нечитаем в
  /// принципе (в БД только hash), поэтому гейтить надо именно пересоздание
  /// и одноразовый показ нового значения: `viewer` не должен уметь
  /// оборвать сигнал чужого прод-сервиса. Ротация пишется в журнал.
  _i3.Future<_i116.PulseMonitorCreated> rotateToken({required int id}) =>
      caller.callServerEndpoint<_i116.PulseMonitorCreated>(
        'pulse',
        'rotateToken',
        {'id': id},
      );

  /// Пауза (обслуживание/деплой): beat → 403, свипер/алерты пропускают.
  _i3.Future<_i115.PulseMonitor> setPaused({
    required int id,
    required bool paused,
  }) => caller.callServerEndpoint<_i115.PulseMonitor>(
    'pulse',
    'setPaused',
    {
      'id': id,
      'paused': paused,
    },
  );

  /// **issue #187**: изменить имя, период и допуск после создания.
  ///
  /// Жалоба пользователя через поддержку: «после создания монитора нет
  /// возможности внести изменение… хотя бы изменить период». Раньше всё это
  /// задавалось один раз, и поменять период можно было только заведя монитор
  /// заново — с новым токеном, который пришлось бы заново раздать
  /// отправителям.
  ///
  /// **Права — `admin+`**, как у паузы: период и допуск меняют, КОГДА
  /// сработает тревога, а не ЧТО наблюдается. Цель пробы и перенос в другую
  /// папку — право `owner`.
  ///
  /// **Только то, что заводил человек** — [PulseMonitorKind.isUserEditable].
  ///
  /// **Пересчитывать ничего не нужно.** Дедлайн нигде не хранится: свипер
  /// считает его на лету из `lastBeatAt + период + допуск`, проба так же
  /// решает, пора ли проверять. Новые значения действуют со следующего
  /// прохода. Сузили окно — монитор может сразу уйти в late/down, если по
  /// новым меркам уже опаздывает. Расширили — красный монитор сам НЕ
  /// позеленеет: свипер применяет только late/down, а выздоровление
  /// приносит только настоящий сигнал.
  ///
  /// Не переданный параметр не меняется.
  _i3.Future<_i115.PulseMonitor> updateMonitor({
    required int id,
    String? name,
    int? periodSeconds,
    int? graceSeconds,
  }) => caller.callServerEndpoint<_i115.PulseMonitor>(
    'pulse',
    'updateMonitor',
    {
      'id': id,
      'name': name,
      'periodSeconds': periodSeconds,
      'graceSeconds': graceSeconds,
    },
  );

  /// Перенести монитор в другую папку (или в корень при `folderId == null`).
  ///
  /// **Права двойные, и это не перестраховка.** Нужен `owner` на самом
  /// мониторе и `admin` на папке-получателе. Перенос меняет круг видящих:
  /// роль на папке наследуется вниз, значит переехавший монитор становится
  /// виден её участникам. Проверяй мы только монитор — любой его владелец
  /// подкладывал бы свои объекты в чужое дерево (тот же запрет, что при
  /// создании). Проверяй только папку — можно было бы утащить чужой монитор
  /// к себе.
  ///
  /// Перенос в корень требует лишь прав на монитор: в корне наследовать
  /// неоткуда, круг видящих не меняется.
  _i3.Future<_i115.PulseMonitor> moveMonitor({
    required int id,
    int? folderId,
  }) => caller.callServerEndpoint<_i115.PulseMonitor>(
    'pulse',
    'moveMonitor',
    {
      'id': id,
      'folderId': folderId,
    },
  );

  /// Удалить монитор. Требует `owner` — как и удаление папки.
  ///
  /// Идемпотентность сохранена только для тех, кто ИМЕЕТ право удалять:
  /// «уже удалён» отвечает тихо, «не твой» — общим отказом.
  _i3.Future<void> deleteMonitor({required int id}) =>
      caller.callServerEndpoint<void>(
        'pulse',
        'deleteMonitor',
        {'id': id},
      );

  /// Правила, чей scope каллер вправе читать. Чужие правила не отдаём:
  /// в них видно `roomId` и MUID-ы ответственных.
  _i3.Future<List<_i117.PulseAlertRule>> listRules() =>
      caller.callServerEndpoint<List<_i117.PulseAlertRule>>(
        'pulse',
        'listRules',
        {},
      );

  /// Создать правило: ровно один scope (папка ИЛИ монитор). Заводит/находит
  /// тенантного Pulse-бота и добавляет его в комнату-цель.
  ///
  /// **TASK79 п.6 — три проверки, которых не было.** В закрытой env-модели
  /// на них можно было закрыть глаза (создателей правил было двое), в
  /// открытой каждая — дыра:
  ///   1. **членство создателя в комнате-получателе** — иначе карточки
  ///      летят в ЛЮБУЮ комнату тенанта от имени бота мониторинга
  ///      (спам / социальная инженерия);
  ///   2. **`admin+` на scope** — иначе посторонний заводит правило на
  ///      чужой монитор и получает поток его статусов к себе в комнату,
  ///      то есть обходит ролевую модель чтения целиком;
  ///   3. **цели эскалации ⊆ участники комнаты** — иначе `level1UserIds`
  ///      это произвольный CSV, которым можно будить любого пользователя
  ///      тенанта; заодно это оракул на членство в чужой комнате, поэтому
  ///      отказ здесь — общий [MessengerNotAuthenticatedException], а не
  ///      говорящий ArgumentError.
  _i3.Future<_i117.PulseAlertRule> createRule({
    int? scopeFolderId,
    int? scopeMonitorId,
    required int roomId,
    required String minSeverity,
    int? escalateAfterMinutes,
    String? level1UserIds,
    int? escalate2AfterMinutes,
    String? level2UserIds,
  }) => caller.callServerEndpoint<_i117.PulseAlertRule>(
    'pulse',
    'createRule',
    {
      'scopeFolderId': scopeFolderId,
      'scopeMonitorId': scopeMonitorId,
      'roomId': roomId,
      'minSeverity': minSeverity,
      'escalateAfterMinutes': escalateAfterMinutes,
      'level1UserIds': level1UserIds,
      'escalate2AfterMinutes': escalate2AfterMinutes,
      'level2UserIds': level2UserIds,
    },
  );

  /// Удалить правило: `admin+` на его scope (тот же уровень, что и создание).
  _i3.Future<void> deleteRule({required int id}) =>
      caller.callServerEndpoint<void>(
        'pulse',
        'deleteRule',
        {'id': id},
      );

  _i3.Future<List<_i118.PulseIncident>> listIncidents({
    required int monitorId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i118.PulseIncident>>(
    'pulse',
    'listIncidents',
    {
      'monitorId': monitorId,
      'limit': limit,
    },
  );

  /// «Взять в работу» — останавливает эскалацию.
  ///
  /// Требует `admin+`: ack — это обязательство «я разбираюсь», а роль
  /// наблюдателя обязательств не берёт. Дай её `viewer`-у — и инцидент
  /// можно закрыть мимо дежурного, который об этом даже не узнает.
  _i3.Future<_i118.PulseIncident> ackIncident({required int incidentId}) =>
      caller.callServerEndpoint<_i118.PulseIncident>(
        'pulse',
        'ackIncident',
        {'incidentId': incidentId},
      );

  /// Эффективные роли каллера на всех доступных ему объектах. По этому
  /// списку SDK прячет кнопки: у `viewer`-а нет «Пересоздать токен», у
  /// не-`owner`-а нет «Удалить» и раздела участников.
  _i3.Future<List<_i119.PulseAccessEntry>> listMyAccess() =>
      caller.callServerEndpoint<List<_i119.PulseAccessEntry>>(
        'pulse',
        'listMyAccess',
        {},
      );

  /// Состав участников объекта: прямые членства + унаследованные от
  /// папок-предков (последние помечены `inherited` и в UI read-only —
  /// убирать участника надо там, где его добавили).
  ///
  /// Видно с `viewer` — как список участников комнаты виден любому её
  /// участнику: знать, с кем ты делишь доступ, важнее, чем скрывать это.
  _i3.Future<List<_i120.PulseMemberView>> listMembers({
    int? folderId,
    int? monitorId,
  }) => caller.callServerEndpoint<List<_i120.PulseMemberView>>(
    'pulse',
    'listMembers',
    {
      'folderId': folderId,
      'monitorId': monitorId,
    },
  );

  /// Добавить участника или сменить его роль (upsert). Требует `owner`:
  /// раздача доступа — это и есть владение.
  _i3.Future<void> setMember({
    int? folderId,
    int? monitorId,
    required int messengerUserId,
    required String role,
  }) => caller.callServerEndpoint<void>(
    'pulse',
    'setMember',
    {
      'folderId': folderId,
      'monitorId': monitorId,
      'messengerUserId': messengerUserId,
      'role': role,
    },
  );

  /// Отозвать доступ. Требует `owner`. Последнего владельца убрать нельзя —
  /// объект остался бы никому не принадлежащим и неуправляемым.
  _i3.Future<void> removeMember({
    int? folderId,
    int? monitorId,
    required int messengerUserId,
  }) => caller.callServerEndpoint<void>(
    'pulse',
    'removeMember',
    {
      'folderId': folderId,
      'monitorId': monitorId,
      'messengerUserId': messengerUserId,
    },
  );

  /// Журнал доступа объекта (**п.8**): кто кого добавил/убрал/сменил роль,
  /// кто ротировал токен. Виден `owner`-у — тому, кто за состав отвечает.
  _i3.Future<List<_i121.PulseAccessAuditEvent>> listAccessAudit({
    int? folderId,
    int? monitorId,
    required int limit,
  }) => caller.callServerEndpoint<List<_i121.PulseAccessAuditEvent>>(
    'pulse',
    'listAccessAudit',
    {
      'folderId': folderId,
      'monitorId': monitorId,
      'limit': limit,
    },
  );

  /// Завести монитор-пробу: сервер сам ходит на `host:port` и проверяет
  /// сертификат.
  ///
  /// **Токена у такого монитора нет вовсе** — в отличие от heartbeat. Пока
  /// он существует, кто-нибудь однажды пошлёт им beat и зазеленит монитор в
  /// обход проверки сертификата, то есть замаскирует ровно тот отказ, ради
  /// которого проба и заводится. Отсутствие секрета надёжнее секрета,
  /// который мы обещали не принимать (beat-роут отвергает такие мониторы
  /// вторым рубежом, см. `PulseService.beatGate`).
  ///
  /// Цель здесь НЕ проверяется по allowlist: список меняется отдельно и
  /// супер-админом, а монитор на ещё не разрешённую цель — законное
  /// промежуточное состояние. Первая же проверка отдаст `notAllowlisted`
  /// внятным текстом на самом мониторе.
  _i3.Future<_i122.PulseTlsProbe> createTlsProbeMonitor({
    required String name,
    required String connectHost,
    required int port,
    required String serverName,
    int? folderId,
    required int periodSeconds,
    required int graceSeconds,
    required int timeoutSeconds,
    required String validationMode,
    String? expectedThumbprint,
    String? expectedSubject,
    String? certificateSetKey,
    required int warnBeforeDays,
    required int errorBeforeDays,
    required int failureThreshold,
    required int recoveryThreshold,
  }) => caller.callServerEndpoint<_i122.PulseTlsProbe>(
    'pulse',
    'createTlsProbeMonitor',
    {
      'name': name,
      'connectHost': connectHost,
      'port': port,
      'serverName': serverName,
      'folderId': folderId,
      'periodSeconds': periodSeconds,
      'graceSeconds': graceSeconds,
      'timeoutSeconds': timeoutSeconds,
      'validationMode': validationMode,
      'expectedThumbprint': expectedThumbprint,
      'expectedSubject': expectedSubject,
      'certificateSetKey': certificateSetKey,
      'warnBeforeDays': warnBeforeDays,
      'errorBeforeDays': errorBeforeDays,
      'failureThreshold': failureThreshold,
      'recoveryThreshold': recoveryThreshold,
    },
  );

  /// Пробы всех видимых мониторов — одним запросом, для СПИСКА.
  ///
  /// Без него список подписывает пробу heartbeat-текстом «сигналов ещё не
  /// было»: beat-а у неё нет и не будет, и исправный монитор читается как
  /// неработающий. Ходить за каждой пробой отдельно нельзя — это N+1 на
  /// отрисовку дерева.
  _i3.Future<List<_i122.PulseTlsProbe>> listTlsProbes() =>
      caller.callServerEndpoint<List<_i122.PulseTlsProbe>>(
        'pulse',
        'listTlsProbes',
        {},
      );

  /// Цель и последние наблюдения пробы — для карточки сертификата.
  /// `null` — монитор не проба.
  _i3.Future<_i122.PulseTlsProbe?> getTlsProbe({required int monitorId}) =>
      caller.callServerEndpoint<_i122.PulseTlsProbe?>(
        'pulse',
        'getTlsProbe',
        {'monitorId': monitorId},
      );

  /// Проверить прямо сейчас. Требует `admin`: это исходящее обращение с
  /// нашего сервера, а не чтение.
  _i3.Future<_i122.PulseTlsProbe> runProbeNow({required int monitorId}) =>
      caller.callServerEndpoint<_i122.PulseTlsProbe>(
        'pulse',
        'runProbeNow',
        {'monitorId': monitorId},
      );

  /// Изменить ЦЕЛЬ пробы: адрес, порт, имя в SNI.
  ///
  /// **Зачем понадобилось** (issue #108, приёмка 11.08.2026). Endpoint
  /// переезжает — сегодня остаётся удалить монитор и завести заново, потеряв
  /// вместе с ним историю инцидентов, состав участников и рубежи
  /// напоминаний. Проверить переход `error → recovered` тоже было нечем:
  /// рабочий endpoint ломать нельзя, а изменить наблюдаемое у пробы —
  /// невозможно.
  ///
  /// **Наблюдения сбрасываются, история остаётся.** Сертификат, отпечаток,
  /// сроки и счётчики подряд идущих удач/неудач принадлежали ПРЕЖНЕЙ цели;
  /// оставить их — значит выдать новой цели статус, которого она не
  /// заслуживала (и, например, промолчать про истекающий сертификат, потому
  /// что рубеж уже «пройден» по старому). Инциденты, участники и сам монитор
  /// не трогаются — ради этого метод и существует.
  ///
  /// **Сразу же проверяем.** Иначе монитор с суточным периодом остался бы
  /// красным от прежней цели до завтра, и человек решил бы, что правка не
  /// сработала.
  ///
  /// Права — `owner`, как у переноса между папками: сменить цель наблюдения
  /// не легче, чем сменить круг видящих.
  _i3.Future<_i122.PulseTlsProbe> updateTlsProbeTarget({
    required int monitorId,
    String? connectHost,
    int? port,
    String? serverName,
  }) => caller.callServerEndpoint<_i122.PulseTlsProbe>(
    'pulse',
    'updateTlsProbeTarget',
    {
      'monitorId': monitorId,
      'connectHost': connectHost,
      'port': port,
      'serverName': serverName,
    },
  );

  /// Состояние напоминаний монитора: набор рубежей, известный срок,
  /// последний пройденный рубеж. `null` — наблюдений ещё не было.
  _i3.Future<_i123.PulseExpiryReminder?> getExpiryReminder({
    required int monitorId,
  }) => caller.callServerEndpoint<_i123.PulseExpiryReminder?>(
    'pulse',
    'getExpiryReminder',
    {'monitorId': monitorId},
  );

  /// Пороги монитора: `имя значения → границы`.
  _i3.Future<List<_i124.PulseValueThreshold>> listValueThresholds({
    required int monitorId,
  }) => caller.callServerEndpoint<List<_i124.PulseValueThreshold>>(
    'pulse',
    'listValueThresholds',
    {'monitorId': monitorId},
  );

  /// Задать (или обновить) порог по значению.
  ///
  /// **Все четыре границы необязательны, но хоть одна нужна.** Порог без
  /// единой границы — это правило, которое никогда не сработает: заводить
  /// его молча значит показать человеку «порог настроен» там, где не
  /// настроено ничего.
  ///
  /// Разумность границ проверяем: `errorBelow` не может быть выше
  /// `warnBelow` (иначе авария наступала бы раньше предупреждения и монитор
  /// перескакивал бы через жёлтое), симметрично для верхней стороны.
  _i3.Future<_i124.PulseValueThreshold> setValueThreshold({
    required int monitorId,
    required String name,
    double? warnBelow,
    double? errorBelow,
    double? warnAbove,
    double? errorAbove,
  }) => caller.callServerEndpoint<_i124.PulseValueThreshold>(
    'pulse',
    'setValueThreshold',
    {
      'monitorId': monitorId,
      'name': name,
      'warnBelow': warnBelow,
      'errorBelow': errorBelow,
      'warnAbove': warnAbove,
      'errorAbove': errorAbove,
    },
  );

  /// Убрать порог. Число продолжит приходить и показываться — молчать
  /// начнёт только правило.
  _i3.Future<void> removeValueThreshold({
    required int monitorId,
    required String name,
  }) => caller.callServerEndpoint<void>(
    'pulse',
    'removeValueThreshold',
    {
      'monitorId': monitorId,
      'name': name,
    },
  );

  /// Набор рубежей монитора: `30,14,7,1` (ACME) или `90,60,30,14,7,1`
  /// (коммерческие). Пустая строка — не напоминать.
  ///
  /// Смена набора сбрасывает пройденный рубеж: 30 из `30,14,7,1` и 30 из
  /// `90,60,30` — разные места на шкале, и переносить состояние между ними
  /// значит либо промолчать там, где ждут сигнала, либо повторить уже
  /// сказанное.
  _i3.Future<_i123.PulseExpiryReminder> setExpiryThresholds({
    required int monitorId,
    required String thresholdDays,
  }) => caller.callServerEndpoint<_i123.PulseExpiryReminder>(
    'pulse',
    'setExpiryThresholds',
    {
      'monitorId': monitorId,
      'thresholdDays': thresholdDays,
    },
  );

  /// Действующий список разрешённых целей.
  _i3.Future<List<_i125.PulseProbeAllowlistEntry>> listProbeAllowlist() =>
      caller.callServerEndpoint<List<_i125.PulseProbeAllowlistEntry>>(
        'pulse',
        'listProbeAllowlist',
        {},
      );

  /// Разрешить пробам ходить на `address[/prefix]:port`.
  ///
  /// [note] — зачем строка заведена. Не украшение: через полгода решать,
  /// можно ли её убрать, будет человек, которого сейчас здесь нет.
  _i3.Future<_i125.PulseProbeAllowlistEntry> addProbeAllowlistEntry({
    required String address,
    int? prefixLength,
    required int port,
    String? note,
  }) => caller.callServerEndpoint<_i125.PulseProbeAllowlistEntry>(
    'pulse',
    'addProbeAllowlistEntry',
    {
      'address': address,
      'prefixLength': prefixLength,
      'port': port,
      'note': note,
    },
  );

  /// Убрать строку из списка. Идемпотентно.
  _i3.Future<void> removeProbeAllowlistEntry({required int id}) =>
      caller.callServerEndpoint<void>(
        'pulse',
        'removeProbeAllowlistEntry',
        {'id': id},
      );
}

/// **#5567**: представитель организатора работает с ОДНИМ обращением, к
/// которому продукт выдал доступ (`managedRoom.grantSupportThread`).
///
/// Участником Matrix-комнаты он не становится: чтение, ответ и вложения идут
/// через служебного бота комнаты, а доступ проверяется по выдаче. Любой отказ
/// (нет выдачи, отозвана, чужое обращение, событие из другого треда) —
/// [RoomUnavailableException], неотличимый от «обращения нет».
/// {@category Endpoint}
class EndpointScopedAppeal extends _i2.EndpointRef {
  EndpointScopedAppeal(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'scopedAppeal';

  /// Тред обращения: корень первым, ответы по времени. `truncated` — тред
  /// длиннее предела одного чтения, самые старые ответы не вошли (корень есть
  /// всегда).
  _i3.Future<_i132.ScopedAppealThread> read({required String appealId}) =>
      caller.callServerEndpoint<_i132.ScopedAppealThread>(
        'scopedAppeal',
        'read',
        {'appealId': appealId},
      );

  /// Ответ в исходный тред с видимым авторством. Повтор с тем же
  /// [clientRequestId] возвращает то же событие.
  _i3.Future<String> reply({
    required String appealId,
    required String text,
    required String clientRequestId,
  }) => caller.callServerEndpoint<String>(
    'scopedAppeal',
    'reply',
    {
      'appealId': appealId,
      'text': text,
      'clientRequestId': clientRequestId,
    },
  );

  /// Вложение сообщения из треда обращения.
  _i3.Future<_i77.AttachmentBytes> downloadAttachment({
    required String appealId,
    required String eventId,
  }) => caller.callServerEndpoint<_i77.AttachmentBytes>(
    'scopedAppeal',
    'downloadAttachment',
    {
      'appealId': appealId,
      'eventId': eventId,
    },
  );
}

/// **Пользовательские стикеры** (issue #151, заявка #12 из поддержки).
///
/// Первый шаг узкий и осознанно: наборы ЛИЧНЫЕ, без расшаривания. Всё, что
/// про чужие наборы в общей комнате, — модерация, права, счётчики —
/// начинается ровно там, где появляется «поделиться», и делается отдельно.
///
/// **Картинки идут общим путём вложений** (`AttachmentService`): S3, если он
/// настроен, иначе Matrix media. Своего хранилища у стикеров нет и не надо —
/// это та же картинка, только маленькая и с именем. Даром достаются раздача,
/// кэш клиента и уже написанная защита от подмены MIME.
///
/// **Пределы — в `sticker_policy.dart`**, чистыми функциями: их проверяют
/// тестом на границах, а не подбором через живой сервер.
/// {@category Endpoint}
class EndpointSticker extends _i2.EndpointRef {
  EndpointSticker(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sticker';

  /// Мои наборы вместе с содержимым — один вызов на открытие пикера.
  _i3.Future<List<_i126.StickerPackView>> listMyPacks() =>
      caller.callServerEndpoint<List<_i126.StickerPackView>>(
        'sticker',
        'listMyPacks',
        {},
      );

  /// Завести набор.
  _i3.Future<_i127.StickerPack> createPack({required String name}) =>
      caller.callServerEndpoint<_i127.StickerPack>(
        'sticker',
        'createPack',
        {'name': name},
      );

  /// Переименовать набор.
  _i3.Future<_i127.StickerPack> renamePack({
    required int packId,
    required String name,
  }) => caller.callServerEndpoint<_i127.StickerPack>(
    'sticker',
    'renamePack',
    {
      'packId': packId,
      'name': name,
    },
  );

  /// Удалить набор вместе со стикерами.
  ///
  /// Сами картинки в хранилище не трогаем: на них может ссылаться уже
  /// отправленное сообщение, и удалить их значило бы дырявить чужую
  /// переписку задним числом.
  _i3.Future<void> deletePack({required int packId}) =>
      caller.callServerEndpoint<void>(
        'sticker',
        'deletePack',
        {'packId': packId},
      );

  /// Добавить стикер: картинка уходит общим путём вложений, в набор
  /// ложится ссылка.
  _i3.Future<_i128.Sticker> addSticker({
    required int packId,
    required _i75.ByteData bytes,
    required String mimeType,
    required String alias,
  }) => caller.callServerEndpoint<_i128.Sticker>(
    'sticker',
    'addSticker',
    {
      'packId': packId,
      'bytes': bytes,
      'mimeType': mimeType,
      'alias': alias,
    },
  );

  /// Убрать стикер из набора.
  _i3.Future<void> removeSticker({required int stickerId}) =>
      caller.callServerEndpoint<void>(
        'sticker',
        'removeSticker',
        {'stickerId': stickerId},
      );
}

/// **TASK38**: admin-only управление per-tenant конфигом интеграции с
/// таск-трекером (`create task from message`). КАЖДЫЙ метод gate-ится через
/// [requireMessengerUserId] + email caller-а в allowlist-е env
/// `TASK_ADMIN_EMAILS` (CSV). Unauthorized → [MessengerNotAuthenticatedException]
/// (anti-enumeration). Зеркалит `AdminWebhookEndpoint._gate`.
///
/// Резолв tenant/product — по externalKey (`nsg` / `chatista`). URL
/// валидируется [WebhookUrlValidator] (SSRF-гард) на upsert.
/// {@category Endpoint}
class EndpointTaskAdmin extends _i2.EndpointRef {
  EndpointTaskAdmin(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'taskAdmin';

  /// Upsert конфига интеграции по (tenantId, productId). [adapterType] —
  /// `generic_webhook` (TASK38, дефолт) или `github` (**TASK57**). Валидация
  /// `url` зависит от типа: webhook — SSRF-гард (`WebhookUrlValidator`);
  /// github — формат `owner/repo`. Секрет генерится если не задан (для github
  /// не используется — токен берётся из env `GITHUB_TOKEN`).
  _i3.Future<_i129.TaskManagerConfig> setTaskManagerConfig({
    required String tenantExternalKey,
    String? productExternalKey,
    required String url,
    String? adapterType,
    String? secret,
    required bool enabled,
  }) => caller.callServerEndpoint<_i129.TaskManagerConfig>(
    'taskAdmin',
    'setTaskManagerConfig',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
      'url': url,
      'adapterType': adapterType,
      'secret': secret,
      'enabled': enabled,
    },
  );

  /// Возвращает конфиг для (tenantId, productId) или `null`.
  _i3.Future<_i129.TaskManagerConfig?> getTaskManagerConfig({
    required String tenantExternalKey,
    String? productExternalKey,
  }) => caller.callServerEndpoint<_i129.TaskManagerConfig?>(
    'taskAdmin',
    'getTaskManagerConfig',
    {
      'tenantExternalKey': tenantExternalKey,
      'productExternalKey': productExternalKey,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i2.EndpointRef {
  EndpointGreeting(_i2.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i3.Future<_i130.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i130.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _i1.Caller(client);
    serverpod_auth_core = _i4.Caller(client);
  }

  late final _i1.Caller serverpod_auth_idp;

  late final _i4.Caller serverpod_auth_core;
}

class Client extends _i2.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    @Deprecated(
      'Use authKeyProvider instead. This will be removed in future releases.',
    )
    super.authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i2.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_i2.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
         host,
         _i131.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
       ) {
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    adminWebhook = EndpointAdminWebhook(this);
    announcementAdmin = EndpointAnnouncementAdmin(this);
    botAdmin = EndpointBotAdmin(this);
    botCatalog = EndpointBotCatalog(this);
    botIntegration = EndpointBotIntegration(this);
    connectIdentityLink = EndpointConnectIdentityLink(this);
    connectTenantAdmin = EndpointConnectTenantAdmin(this);
    connectToken = EndpointConnectToken(this);
    crm = EndpointCrm(this);
    deliveryRegistry = EndpointDeliveryRegistry(this);
    emailAuth = EndpointEmailAuth(this);
    incomingWebhook = EndpointIncomingWebhook(this);
    managedRoom = EndpointManagedRoom(this);
    messenger = EndpointMessenger(this);
    myBots = EndpointMyBots(this);
    productAnnouncement = EndpointProductAnnouncement(this);
    productNotification = EndpointProductNotification(this);
    pulse = EndpointPulse(this);
    scopedAppeal = EndpointScopedAppeal(this);
    sticker = EndpointSticker(this);
    taskAdmin = EndpointTaskAdmin(this);
    greeting = EndpointGreeting(this);
    modules = Modules(this);
  }

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointAdminWebhook adminWebhook;

  late final EndpointAnnouncementAdmin announcementAdmin;

  late final EndpointBotAdmin botAdmin;

  late final EndpointBotCatalog botCatalog;

  late final EndpointBotIntegration botIntegration;

  late final EndpointConnectIdentityLink connectIdentityLink;

  late final EndpointConnectTenantAdmin connectTenantAdmin;

  late final EndpointConnectToken connectToken;

  late final EndpointCrm crm;

  late final EndpointDeliveryRegistry deliveryRegistry;

  late final EndpointEmailAuth emailAuth;

  late final EndpointIncomingWebhook incomingWebhook;

  late final EndpointManagedRoom managedRoom;

  late final EndpointMessenger messenger;

  late final EndpointMyBots myBots;

  late final EndpointProductAnnouncement productAnnouncement;

  late final EndpointProductNotification productNotification;

  late final EndpointPulse pulse;

  late final EndpointScopedAppeal scopedAppeal;

  late final EndpointSticker sticker;

  late final EndpointTaskAdmin taskAdmin;

  late final EndpointGreeting greeting;

  late final Modules modules;

  @override
  Map<String, _i2.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'adminWebhook': adminWebhook,
    'announcementAdmin': announcementAdmin,
    'botAdmin': botAdmin,
    'botCatalog': botCatalog,
    'botIntegration': botIntegration,
    'connectIdentityLink': connectIdentityLink,
    'connectTenantAdmin': connectTenantAdmin,
    'connectToken': connectToken,
    'crm': crm,
    'deliveryRegistry': deliveryRegistry,
    'emailAuth': emailAuth,
    'incomingWebhook': incomingWebhook,
    'managedRoom': managedRoom,
    'messenger': messenger,
    'myBots': myBots,
    'productAnnouncement': productAnnouncement,
    'productNotification': productNotification,
    'pulse': pulse,
    'scopedAppeal': scopedAppeal,
    'sticker': sticker,
    'taskAdmin': taskAdmin,
    'greeting': greeting,
  };

  @override
  Map<String, _i2.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
