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
import 'dart:async' as _ida;
import 'package:campuson_client/src/protocol/campus.dart' as _ivd04a6c;
import 'package:campuson_client/src/protocol/campus_match.dart' as _iyph6xsk;
import 'package:campuson_client/src/protocol/campus_membership.dart'
    as _ibkc84wh;
import 'package:campuson_client/src/protocol/campus_notification.dart'
    as _ihwr3a8r;
import 'package:campuson_client/src/protocol/campus_request.dart' as _iwkk93uq;
import 'package:campuson_client/src/protocol/dtos/conversation_summary.dart'
    as _i51x1oo2;
import 'package:campuson_client/src/protocol/dtos/dashboard_summary.dart'
    as _id84kkg1;
import 'package:campuson_client/src/protocol/dtos/lost_found_match_result.dart'
    as _i02ke4nt;
import 'package:campuson_client/src/protocol/dtos/match_with_details.dart'
    as _i5bjx8zb;
import 'package:campuson_client/src/protocol/dtos/offer_with_owner.dart'
    as _iczylnsd;
import 'package:campuson_client/src/protocol/dtos/parsed_request.dart'
    as _ie33tm2h;
import 'package:campuson_client/src/protocol/dtos/public_student.dart'
    as _igaxoyny;
import 'package:campuson_client/src/protocol/dtos/realtime_event.dart'
    as _ia6ojogb;
import 'package:campuson_client/src/protocol/dtos/request_with_creator.dart'
    as _iec9jogu;
import 'package:campuson_client/src/protocol/enums/item_condition.dart'
    as _i6v3lr9h;
import 'package:campuson_client/src/protocol/enums/lost_found_status.dart'
    as _ist6z6va;
import 'package:campuson_client/src/protocol/enums/lost_found_type.dart'
    as _itvlwxa9;
import 'package:campuson_client/src/protocol/enums/offer_status.dart'
    as _iuyd8kmj;
import 'package:campuson_client/src/protocol/enums/offer_type.dart'
    as _isaq4rio;
import 'package:campuson_client/src/protocol/enums/request_category.dart'
    as _itvjrbij;
import 'package:campuson_client/src/protocol/enums/request_intent.dart'
    as _i6pdjd0f;
import 'package:campuson_client/src/protocol/enums/urgency_level.dart'
    as _iyoyqtyz;
import 'package:campuson_client/src/protocol/greetings/greeting.dart'
    as _isys3k5e;
import 'package:campuson_client/src/protocol/lost_found_post.dart' as _isernp2h;
import 'package:campuson_client/src/protocol/marketplace_offer.dart'
    as _isbwitlp;
import 'package:campuson_client/src/protocol/message.dart' as _ib6e65yv;
import 'package:campuson_client/src/protocol/student_profile.dart' as _i94cknjo;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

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
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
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
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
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
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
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
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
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
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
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
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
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
  _ida.Future<void> finishPasswordReset({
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
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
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
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointCampus extends _isc.EndpointRef {
  EndpointCampus(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'campus';

  /// Lists all available campuses (needed during onboarding before membership).
  _ida.Future<List<_ivd04a6c.Campus>> listCampuses() =>
      caller.callServerEndpoint<List<_ivd04a6c.Campus>>(
        'campus',
        'listCampuses',
        {},
      );

  /// Joins a campus after verifying the student's academic email domain.
  _ida.Future<_ibkc84wh.CampusMembership> joinCampus({
    required int campusId,
    required String institutionalEmail,
    required String name,
    required String department,
    required int year,
  }) => caller.callServerEndpoint<_ibkc84wh.CampusMembership>(
    'campus',
    'joinCampus',
    {
      'campusId': campusId,
      'institutionalEmail': institutionalEmail,
      'name': name,
      'department': department,
      'year': year,
    },
  );

  /// Returns the verified student's current campus and profile, or null if not onboarded.
  _ida.Future<_i94cknjo.StudentProfile?> getMyOnboardingStatus() =>
      caller.callServerEndpoint<_i94cknjo.StudentProfile?>(
        'campus',
        'getMyOnboardingStatus',
        {},
      );
}

/// {@category Endpoint}
class EndpointLostFound extends _isc.EndpointRef {
  EndpointLostFound(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'lostFound';

  _ida.Future<_isernp2h.LostFoundPost> createPost({
    required _itvlwxa9.LostFoundType type,
    required String title,
    required String description,
    required String location,
    DateTime? occurredAt,
    String? imageUrl,
  }) => caller.callServerEndpoint<_isernp2h.LostFoundPost>(
    'lostFound',
    'createPost',
    {
      'type': type,
      'title': title,
      'description': description,
      'location': location,
      'occurredAt': occurredAt,
      'imageUrl': imageUrl,
    },
  );

  _ida.Future<List<_isernp2h.LostFoundPost>> listPosts({
    _itvlwxa9.LostFoundType? type,
    String? searchQuery,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_isernp2h.LostFoundPost>>(
    'lostFound',
    'listPosts',
    {
      'type': type,
      'searchQuery': searchQuery,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_isernp2h.LostFoundPost> updateStatus({
    required int postId,
    required _ist6z6va.LostFoundStatus status,
  }) => caller.callServerEndpoint<_isernp2h.LostFoundPost>(
    'lostFound',
    'updateStatus',
    {
      'postId': postId,
      'status': status,
    },
  );

  _ida.Future<List<_i02ke4nt.LostFoundMatchResult>> findMatches(int postId) =>
      caller.callServerEndpoint<List<_i02ke4nt.LostFoundMatchResult>>(
        'lostFound',
        'findMatches',
        {'postId': postId},
      );
}

/// {@category Endpoint}
class EndpointMarketplace extends _isc.EndpointRef {
  EndpointMarketplace(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'marketplace';

  _ida.Future<_iczylnsd.OfferWithOwner> createOffer({
    required String title,
    required String description,
    required _itvjrbij.RequestCategory category,
    required _isaq4rio.OfferType offerType,
    double? price,
    required _i6v3lr9h.ItemCondition condition,
    required String location,
    List<String>? keywords,
    DateTime? availableFrom,
    DateTime? availableUntil,
    String? imageUrl,
  }) => caller.callServerEndpoint<_iczylnsd.OfferWithOwner>(
    'marketplace',
    'createOffer',
    {
      'title': title,
      'description': description,
      'category': category,
      'offerType': offerType,
      'price': price,
      'condition': condition,
      'location': location,
      'keywords': keywords,
      'availableFrom': availableFrom,
      'availableUntil': availableUntil,
      'imageUrl': imageUrl,
    },
  );

  _ida.Future<_isbwitlp.MarketplaceOffer> updateOffer({
    required int offerId,
    required String title,
    required String description,
    required _itvjrbij.RequestCategory category,
    required _isaq4rio.OfferType offerType,
    double? price,
    required _i6v3lr9h.ItemCondition condition,
    required String location,
    _iuyd8kmj.OfferStatus? status,
    String? imageUrl,
  }) => caller.callServerEndpoint<_isbwitlp.MarketplaceOffer>(
    'marketplace',
    'updateOffer',
    {
      'offerId': offerId,
      'title': title,
      'description': description,
      'category': category,
      'offerType': offerType,
      'price': price,
      'condition': condition,
      'location': location,
      'status': status,
      'imageUrl': imageUrl,
    },
  );

  _ida.Future<_isbwitlp.MarketplaceOffer> markUnavailable(
    int offerId, {
    required bool archive,
  }) => caller.callServerEndpoint<_isbwitlp.MarketplaceOffer>(
    'marketplace',
    'markUnavailable',
    {
      'offerId': offerId,
      'archive': archive,
    },
  );

  _ida.Future<List<_iczylnsd.OfferWithOwner>> listOffers({
    _itvjrbij.RequestCategory? category,
    _isaq4rio.OfferType? offerType,
    String? searchQuery,
    double? maxPrice,
    required bool availableOnly,
    required bool onlyMine,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_iczylnsd.OfferWithOwner>>(
    'marketplace',
    'listOffers',
    {
      'category': category,
      'offerType': offerType,
      'searchQuery': searchQuery,
      'maxPrice': maxPrice,
      'availableOnly': availableOnly,
      'onlyMine': onlyMine,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_iczylnsd.OfferWithOwner> getOfferDetails(int offerId) =>
      caller.callServerEndpoint<_iczylnsd.OfferWithOwner>(
        'marketplace',
        'getOfferDetails',
        {'offerId': offerId},
      );
}

/// {@category Endpoint}
class EndpointMatching extends _isc.EndpointRef {
  EndpointMatching(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'matching';

  /// Returns ranked Smart Matches for a given request in the caller's campus.
  _ida.Future<List<_i5bjx8zb.MatchWithDetails>> getMatchesForRequest(
    int requestId,
  ) => caller.callServerEndpoint<List<_i5bjx8zb.MatchWithDetails>>(
    'matching',
    'getMatchesForRequest',
    {'requestId': requestId},
  );

  /// Returns Smart Matches where the caller owns the matching offer.
  _ida.Future<List<_i5bjx8zb.MatchWithDetails>> getMyIncomingMatches() =>
      caller.callServerEndpoint<List<_i5bjx8zb.MatchWithDetails>>(
        'matching',
        'getMyIncomingMatches',
        {},
      );

  /// Atomically accepts a match, reserves the offer, updates request status,
  /// creates/opens a conversation, and notifies the requester.
  _ida.Future<_i5bjx8zb.MatchWithDetails> acceptMatch(int matchId) =>
      caller.callServerEndpoint<_i5bjx8zb.MatchWithDetails>(
        'matching',
        'acceptMatch',
        {'matchId': matchId},
      );

  _ida.Future<_iyph6xsk.CampusMatch> declineMatch(int matchId) =>
      caller.callServerEndpoint<_iyph6xsk.CampusMatch>(
        'matching',
        'declineMatch',
        {'matchId': matchId},
      );
}

/// {@category Endpoint}
class EndpointMessaging extends _isc.EndpointRef {
  EndpointMessaging(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'messaging';

  /// Opens or creates a 1:1 conversation with another verified student in the same campus.
  _ida.Future<_i51x1oo2.ConversationSummary> openConversation({
    required int otherStudentId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
  }) => caller.callServerEndpoint<_i51x1oo2.ConversationSummary>(
    'messaging',
    'openConversation',
    {
      'otherStudentId': otherStudentId,
      'contextType': contextType,
      'contextEntityId': contextEntityId,
      'contextTitle': contextTitle,
    },
  );

  /// Lists conversations for the authenticated student.
  _ida.Future<List<_i51x1oo2.ConversationSummary>> listConversations() =>
      caller.callServerEndpoint<List<_i51x1oo2.ConversationSummary>>(
        'messaging',
        'listConversations',
        {},
      );

  /// Paginated message history; strictly verifies participant membership.
  _ida.Future<List<_ib6e65yv.Message>> getMessages(
    int conversationId, {
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ib6e65yv.Message>>(
    'messaging',
    'getMessages',
    {
      'conversationId': conversationId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Sends a persistent message and broadcasts it in real time.
  _ida.Future<_ib6e65yv.Message> sendMessage({
    required int conversationId,
    required String text,
  }) => caller.callServerEndpoint<_ib6e65yv.Message>(
    'messaging',
    'sendMessage',
    {
      'conversationId': conversationId,
      'text': text,
    },
  );

  _ida.Future<void> markConversationRead(int conversationId) =>
      caller.callServerEndpoint<void>(
        'messaging',
        'markConversationRead',
        {'conversationId': conversationId},
      );

  /// Real-time Serverpod stream of incoming messages for a conversation.
  _ida.Stream<_ib6e65yv.Message> subscribeConversation(int conversationId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ib6e65yv.Message>,
        _ib6e65yv.Message
      >(
        'messaging',
        'subscribeConversation',
        {'conversationId': conversationId},
        {},
      );
}

/// {@category Endpoint}
class EndpointNotification extends _isc.EndpointRef {
  EndpointNotification(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'notification';

  _ida.Future<List<_ihwr3a8r.CampusNotification>> listNotifications({
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_ihwr3a8r.CampusNotification>>(
    'notification',
    'listNotifications',
    {
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<int> getUnreadCount() => caller.callServerEndpoint<int>(
    'notification',
    'getUnreadCount',
    {},
  );

  _ida.Future<void> markAsRead(int notificationId) =>
      caller.callServerEndpoint<void>(
        'notification',
        'markAsRead',
        {'notificationId': notificationId},
      );

  _ida.Future<void> markAllAsRead() => caller.callServerEndpoint<void>(
    'notification',
    'markAllAsRead',
    {},
  );
}

/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_i94cknjo.StudentProfile> getMyProfile() =>
      caller.callServerEndpoint<_i94cknjo.StudentProfile>(
        'profile',
        'getMyProfile',
        {},
      );

  _ida.Future<_i94cknjo.StudentProfile> updateMyProfile({
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
  }) => caller.callServerEndpoint<_i94cknjo.StudentProfile>(
    'profile',
    'updateMyProfile',
    {
      'name': name,
      'department': department,
      'year': year,
      'bio': bio,
      'avatarUrl': avatarUrl,
    },
  );

  /// Returns a verified student's public profile ONLY if in the same campus.
  _ida.Future<_igaxoyny.PublicStudent> getPublicProfile(int studentId) =>
      caller.callServerEndpoint<_igaxoyny.PublicStudent>(
        'profile',
        'getPublicProfile',
        {'studentId': studentId},
      );

  /// Searchable campus directory scoped strictly to the caller's campus.
  _ida.Future<List<_igaxoyny.PublicStudent>> getCampusDirectory({
    String? searchQuery,
    String? department,
    int? year,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_igaxoyny.PublicStudent>>(
    'profile',
    'getCampusDirectory',
    {
      'searchQuery': searchQuery,
      'department': department,
      'year': year,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns the home dashboard payload with real campus-scoped data.
  _ida.Future<_id84kkg1.DashboardSummary> getDashboard() =>
      caller.callServerEndpoint<_id84kkg1.DashboardSummary>(
        'profile',
        'getDashboard',
        {},
      );
}

/// {@category Endpoint}
class EndpointRealtime extends _isc.EndpointRef {
  EndpointRealtime(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'realtime';

  /// Streams campus-wide live events (new requests, status updates, listings).
  _ida.Stream<_ia6ojogb.RealtimeEvent> subscribeCampusEvents() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ia6ojogb.RealtimeEvent>,
        _ia6ojogb.RealtimeEvent
      >(
        'realtime',
        'subscribeCampusEvents',
        {},
        {},
      );

  /// Streams user-specific live events (match alerts, acceptances, messages).
  _ida.Stream<_ia6ojogb.RealtimeEvent> subscribeUserEvents() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_ia6ojogb.RealtimeEvent>,
        _ia6ojogb.RealtimeEvent
      >(
        'realtime',
        'subscribeUserEvents',
        {},
        {},
      );
}

/// {@category Endpoint}
class EndpointRequest extends _isc.EndpointRef {
  EndpointRequest(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'request';

  /// Parses natural-language input into structured fields for review.
  _ida.Future<_ie33tm2h.ParsedRequest> parseNaturalLanguage(String rawText) =>
      caller.callServerEndpoint<_ie33tm2h.ParsedRequest>(
        'request',
        'parseNaturalLanguage',
        {'rawText': rawText},
      );

  /// Publishes a Flash Request, schedules expiration, and triggers Smart Matching.
  _ida.Future<_iec9jogu.RequestWithCreator> createRequest({
    required String title,
    required String description,
    required _itvjrbij.RequestCategory category,
    required _i6pdjd0f.RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required _iyoyqtyz.UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    String? imageUrl,
  }) => caller.callServerEndpoint<_iec9jogu.RequestWithCreator>(
    'request',
    'createRequest',
    {
      'title': title,
      'description': description,
      'category': category,
      'intent': intent,
      'itemKeywords': itemKeywords,
      'location': location,
      'urgency': urgency,
      'requiredBy': requiredBy,
      'returnBy': returnBy,
      'imageUrl': imageUrl,
    },
  );

  /// Lists campus-scoped Flash Requests, automatically expiring overdue ones.
  _ida.Future<List<_iec9jogu.RequestWithCreator>> listRequests({
    _itvjrbij.RequestCategory? category,
    _i6pdjd0f.RequestIntent? intent,
    String? searchQuery,
    required bool includeInactive,
    required bool onlyMine,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_iec9jogu.RequestWithCreator>>(
    'request',
    'listRequests',
    {
      'category': category,
      'intent': intent,
      'searchQuery': searchQuery,
      'includeInactive': includeInactive,
      'onlyMine': onlyMine,
      'limit': limit,
      'offset': offset,
    },
  );

  _ida.Future<_iec9jogu.RequestWithCreator> getRequestDetails(int requestId) =>
      caller.callServerEndpoint<_iec9jogu.RequestWithCreator>(
        'request',
        'getRequestDetails',
        {'requestId': requestId},
      );

  _ida.Future<_iwkk93uq.CampusRequest> cancelRequest(int requestId) =>
      caller.callServerEndpoint<_iwkk93uq.CampusRequest>(
        'request',
        'cancelRequest',
        {'requestId': requestId},
      );

  /// Marks an in-progress or matched request as fulfilled inside a transaction.
  _ida.Future<_iwkk93uq.CampusRequest> fulfillRequest(int requestId) =>
      caller.callServerEndpoint<_iwkk93uq.CampusRequest>(
        'request',
        'fulfillRequest',
        {'requestId': requestId},
      );
}

/// {@category Endpoint}
class EndpointSeed extends _isc.EndpointRef {
  EndpointSeed(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'seed';

  /// Development/demo-only endpoint to seed realistic campus data if empty.
  _ida.Future<Map<String, int>> seedDemoData() =>
      caller.callServerEndpoint<Map<String, int>>(
        'seed',
        'seedDemoData',
        {},
      );
}

/// {@category Endpoint}
class EndpointStorage extends _isc.EndpointRef {
  EndpointStorage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'storage';

  /// Creates a signed upload description scoped to the authenticated student.
  _ida.Future<String?> getUploadDescription({
    required String folder,
    required String fileName,
    required int contentLength,
  }) => caller.callServerEndpoint<String?>(
    'storage',
    'getUploadDescription',
    {
      'folder': folder,
      'fileName': fileName,
      'contentLength': contentLength,
    },
  );

  _ida.Future<bool> verifyUpload(String path) =>
      caller.callServerEndpoint<bool>(
        'storage',
        'verifyUpload',
        {'path': path},
      );

  _ida.Future<String?> getPublicUrl(String path) =>
      caller.callServerEndpoint<String?>(
        'storage',
        'getPublicUrl',
        {'path': path},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_isys3k5e.Greeting> hello(String name) =>
      caller.callServerEndpoint<_isys3k5e.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointCampus campus = EndpointCampus(this);

  late final EndpointLostFound lostFound = EndpointLostFound(this);

  late final EndpointMarketplace marketplace = EndpointMarketplace(this);

  late final EndpointMatching matching = EndpointMatching(this);

  late final EndpointMessaging messaging = EndpointMessaging(this);

  late final EndpointNotification notification = EndpointNotification(this);

  late final EndpointProfile profile = EndpointProfile(this);

  late final EndpointRealtime realtime = EndpointRealtime(this);

  late final EndpointRequest request = EndpointRequest(this);

  late final EndpointSeed seed = EndpointSeed(this);

  late final EndpointStorage storage = EndpointStorage(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'campus': campus,
    'lostFound': lostFound,
    'marketplace': marketplace,
    'matching': matching,
    'messaging': messaging,
    'notification': notification,
    'profile': profile,
    'realtime': realtime,
    'request': request,
    'seed': seed,
    'storage': storage,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
