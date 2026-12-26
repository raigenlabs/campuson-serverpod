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
import 'package:campuson_server/src/generated/enums/item_condition.dart'
    as _i8onf4n3;
import 'package:campuson_server/src/generated/enums/lost_found_status.dart'
    as _igg5g8w9;
import 'package:campuson_server/src/generated/enums/lost_found_type.dart'
    as _inf0hdov;
import 'package:campuson_server/src/generated/enums/offer_status.dart'
    as _i4e640xm;
import 'package:campuson_server/src/generated/enums/offer_type.dart'
    as _ijjs0ayd;
import 'package:campuson_server/src/generated/enums/request_category.dart'
    as _ivdnzkus;
import 'package:campuson_server/src/generated/enums/request_intent.dart'
    as _i8aaiqdc;
import 'package:campuson_server/src/generated/enums/urgency_level.dart'
    as _immmp7q8;
import 'package:campuson_server/src/generated/future_calls.dart' as _ihg7x08h;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/campus_endpoint.dart' as _i70hkba8;
import '../endpoints/lost_found_endpoint.dart' as _igz81fzw;
import '../endpoints/marketplace_endpoint.dart' as _iun65cim;
import '../endpoints/matching_endpoint.dart' as _ixatf4tg;
import '../endpoints/messaging_endpoint.dart' as _i4lc335n;
import '../endpoints/notification_endpoint.dart' as _ihb11yhk;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/realtime_endpoint.dart' as _i1wcgdkt;
import '../endpoints/request_endpoint.dart' as _i0kt2fim;
import '../endpoints/seed_endpoint.dart' as _i8h1zywb;
import '../endpoints/storage_endpoint.dart' as _ithym10a;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'campus': _i70hkba8.CampusEndpoint()
        ..initialize(
          server,
          'campus',
          null,
        ),
      'lostFound': _igz81fzw.LostFoundEndpoint()
        ..initialize(
          server,
          'lostFound',
          null,
        ),
      'marketplace': _iun65cim.MarketplaceEndpoint()
        ..initialize(
          server,
          'marketplace',
          null,
        ),
      'matching': _ixatf4tg.MatchingEndpoint()
        ..initialize(
          server,
          'matching',
          null,
        ),
      'messaging': _i4lc335n.MessagingEndpoint()
        ..initialize(
          server,
          'messaging',
          null,
        ),
      'notification': _ihb11yhk.NotificationEndpoint()
        ..initialize(
          server,
          'notification',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'realtime': _i1wcgdkt.RealtimeEndpoint()
        ..initialize(
          server,
          'realtime',
          null,
        ),
      'request': _i0kt2fim.RequestEndpoint()
        ..initialize(
          server,
          'request',
          null,
        ),
      'seed': _i8h1zywb.SeedEndpoint()
        ..initialize(
          server,
          'seed',
          null,
        ),
      'storage': _ithym10a.StorageEndpoint()
        ..initialize(
          server,
          'storage',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['campus'] = _is.EndpointConnector(
      name: 'campus',
      endpoint: endpoints['campus']!,
      methodConnectors: {
        'listCampuses': _is.MethodConnector(
          name: 'listCampuses',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['campus'] as _i70hkba8.CampusEndpoint)
                  .listCampuses(session),
        ),
        'joinCampus': _is.MethodConnector(
          name: 'joinCampus',
          params: {
            'campusId': _is.ParameterDescription(
              name: 'campusId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'institutionalEmail': _is.ParameterDescription(
              name: 'institutionalEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['campus'] as _i70hkba8.CampusEndpoint).joinCampus(
                    session,
                    campusId: params['campusId'],
                    institutionalEmail: params['institutionalEmail'],
                    name: params['name'],
                    department: params['department'],
                    year: params['year'],
                  ),
        ),
        'getMyOnboardingStatus': _is.MethodConnector(
          name: 'getMyOnboardingStatus',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['campus'] as _i70hkba8.CampusEndpoint)
                  .getMyOnboardingStatus(session),
        ),
      },
    );
    connectors['lostFound'] = _is.EndpointConnector(
      name: 'lostFound',
      endpoint: endpoints['lostFound']!,
      methodConnectors: {
        'createPost': _is.MethodConnector(
          name: 'createPost',
          params: {
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_inf0hdov.LostFoundType>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'occurredAt': _is.ParameterDescription(
              name: 'occurredAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'imageUrl': _is.ParameterDescription(
              name: 'imageUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lostFound'] as _igz81fzw.LostFoundEndpoint)
                  .createPost(
                    session,
                    type: params['type'],
                    title: params['title'],
                    description: params['description'],
                    location: params['location'],
                    occurredAt: params['occurredAt'],
                    imageUrl: params['imageUrl'],
                  ),
        ),
        'listPosts': _is.MethodConnector(
          name: 'listPosts',
          params: {
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<_inf0hdov.LostFoundType?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lostFound'] as _igz81fzw.LostFoundEndpoint)
                  .listPosts(
                    session,
                    type: params['type'],
                    searchQuery: params['searchQuery'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'updateStatus': _is.MethodConnector(
          name: 'updateStatus',
          params: {
            'postId': _is.ParameterDescription(
              name: 'postId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_igg5g8w9.LostFoundStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lostFound'] as _igz81fzw.LostFoundEndpoint)
                  .updateStatus(
                    session,
                    postId: params['postId'],
                    status: params['status'],
                  ),
        ),
        'findMatches': _is.MethodConnector(
          name: 'findMatches',
          params: {
            'postId': _is.ParameterDescription(
              name: 'postId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['lostFound'] as _igz81fzw.LostFoundEndpoint)
                  .findMatches(
                    session,
                    params['postId'],
                  ),
        ),
      },
    );
    connectors['marketplace'] = _is.EndpointConnector(
      name: 'marketplace',
      endpoint: endpoints['marketplace']!,
      methodConnectors: {
        'createOffer': _is.MethodConnector(
          name: 'createOffer',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ivdnzkus.RequestCategory>(),
              nullable: false,
            ),
            'offerType': _is.ParameterDescription(
              name: 'offerType',
              type: _is.getType<_ijjs0ayd.OfferType>(),
              nullable: false,
            ),
            'price': _is.ParameterDescription(
              name: 'price',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'condition': _is.ParameterDescription(
              name: 'condition',
              type: _is.getType<_i8onf4n3.ItemCondition>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'keywords': _is.ParameterDescription(
              name: 'keywords',
              type: _is.getType<List<String>?>(),
              nullable: true,
            ),
            'availableFrom': _is.ParameterDescription(
              name: 'availableFrom',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'availableUntil': _is.ParameterDescription(
              name: 'availableUntil',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'imageUrl': _is.ParameterDescription(
              name: 'imageUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iun65cim.MarketplaceEndpoint)
                      .createOffer(
                        session,
                        title: params['title'],
                        description: params['description'],
                        category: params['category'],
                        offerType: params['offerType'],
                        price: params['price'],
                        condition: params['condition'],
                        location: params['location'],
                        keywords: params['keywords'],
                        availableFrom: params['availableFrom'],
                        availableUntil: params['availableUntil'],
                        imageUrl: params['imageUrl'],
                      ),
        ),
        'updateOffer': _is.MethodConnector(
          name: 'updateOffer',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ivdnzkus.RequestCategory>(),
              nullable: false,
            ),
            'offerType': _is.ParameterDescription(
              name: 'offerType',
              type: _is.getType<_ijjs0ayd.OfferType>(),
              nullable: false,
            ),
            'price': _is.ParameterDescription(
              name: 'price',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'condition': _is.ParameterDescription(
              name: 'condition',
              type: _is.getType<_i8onf4n3.ItemCondition>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'status': _is.ParameterDescription(
              name: 'status',
              type: _is.getType<_i4e640xm.OfferStatus?>(),
              nullable: true,
            ),
            'imageUrl': _is.ParameterDescription(
              name: 'imageUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iun65cim.MarketplaceEndpoint)
                      .updateOffer(
                        session,
                        offerId: params['offerId'],
                        title: params['title'],
                        description: params['description'],
                        category: params['category'],
                        offerType: params['offerType'],
                        price: params['price'],
                        condition: params['condition'],
                        location: params['location'],
                        status: params['status'],
                        imageUrl: params['imageUrl'],
                      ),
        ),
        'markUnavailable': _is.MethodConnector(
          name: 'markUnavailable',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'archive': _is.ParameterDescription(
              name: 'archive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iun65cim.MarketplaceEndpoint)
                      .markUnavailable(
                        session,
                        params['offerId'],
                        archive: params['archive'],
                      ),
        ),
        'listOffers': _is.MethodConnector(
          name: 'listOffers',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ivdnzkus.RequestCategory?>(),
              nullable: true,
            ),
            'offerType': _is.ParameterDescription(
              name: 'offerType',
              type: _is.getType<_ijjs0ayd.OfferType?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'maxPrice': _is.ParameterDescription(
              name: 'maxPrice',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'availableOnly': _is.ParameterDescription(
              name: 'availableOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'onlyMine': _is.ParameterDescription(
              name: 'onlyMine',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iun65cim.MarketplaceEndpoint)
                      .listOffers(
                        session,
                        category: params['category'],
                        offerType: params['offerType'],
                        searchQuery: params['searchQuery'],
                        maxPrice: params['maxPrice'],
                        availableOnly: params['availableOnly'],
                        onlyMine: params['onlyMine'],
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getOfferDetails': _is.MethodConnector(
          name: 'getOfferDetails',
          params: {
            'offerId': _is.ParameterDescription(
              name: 'offerId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['marketplace'] as _iun65cim.MarketplaceEndpoint)
                      .getOfferDetails(
                        session,
                        params['offerId'],
                      ),
        ),
      },
    );
    connectors['matching'] = _is.EndpointConnector(
      name: 'matching',
      endpoint: endpoints['matching']!,
      methodConnectors: {
        'getMatchesForRequest': _is.MethodConnector(
          name: 'getMatchesForRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .getMatchesForRequest(
                    session,
                    params['requestId'],
                  ),
        ),
        'getMyIncomingMatches': _is.MethodConnector(
          name: 'getMyIncomingMatches',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .getMyIncomingMatches(session),
        ),
        'acceptMatch': _is.MethodConnector(
          name: 'acceptMatch',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .acceptMatch(
                    session,
                    params['matchId'],
                  ),
        ),
        'declineMatch': _is.MethodConnector(
          name: 'declineMatch',
          params: {
            'matchId': _is.ParameterDescription(
              name: 'matchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['matching'] as _ixatf4tg.MatchingEndpoint)
                  .declineMatch(
                    session,
                    params['matchId'],
                  ),
        ),
      },
    );
    connectors['messaging'] = _is.EndpointConnector(
      name: 'messaging',
      endpoint: endpoints['messaging']!,
      methodConnectors: {
        'openConversation': _is.MethodConnector(
          name: 'openConversation',
          params: {
            'otherStudentId': _is.ParameterDescription(
              name: 'otherStudentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'contextType': _is.ParameterDescription(
              name: 'contextType',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'contextEntityId': _is.ParameterDescription(
              name: 'contextEntityId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'contextTitle': _is.ParameterDescription(
              name: 'contextTitle',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .openConversation(
                    session,
                    otherStudentId: params['otherStudentId'],
                    contextType: params['contextType'],
                    contextEntityId: params['contextEntityId'],
                    contextTitle: params['contextTitle'],
                  ),
        ),
        'listConversations': _is.MethodConnector(
          name: 'listConversations',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .listConversations(session),
        ),
        'getMessages': _is.MethodConnector(
          name: 'getMessages',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .getMessages(
                    session,
                    params['conversationId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'sendMessage': _is.MethodConnector(
          name: 'sendMessage',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .sendMessage(
                    session,
                    conversationId: params['conversationId'],
                    text: params['text'],
                  ),
        ),
        'markConversationRead': _is.MethodConnector(
          name: 'markConversationRead',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .markConversationRead(
                    session,
                    params['conversationId'],
                  ),
        ),
        'subscribeConversation': _is.MethodStreamConnector(
          name: 'subscribeConversation',
          params: {
            'conversationId': _is.ParameterDescription(
              name: 'conversationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['messaging'] as _i4lc335n.MessagingEndpoint)
                  .subscribeConversation(
                    session,
                    params['conversationId'],
                  ),
        ),
      },
    );
    connectors['notification'] = _is.EndpointConnector(
      name: 'notification',
      endpoint: endpoints['notification']!,
      methodConnectors: {
        'listNotifications': _is.MethodConnector(
          name: 'listNotifications',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .listNotifications(
                        session,
                        limit: params['limit'],
                        offset: params['offset'],
                      ),
        ),
        'getUnreadCount': _is.MethodConnector(
          name: 'getUnreadCount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .getUnreadCount(session),
        ),
        'markAsRead': _is.MethodConnector(
          name: 'markAsRead',
          params: {
            'notificationId': _is.ParameterDescription(
              name: 'notificationId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAsRead(
                        session,
                        params['notificationId'],
                      ),
        ),
        'markAllAsRead': _is.MethodConnector(
          name: 'markAllAsRead',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['notification'] as _ihb11yhk.NotificationEndpoint)
                      .markAllAsRead(session),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getMyProfile(session),
        ),
        'updateMyProfile': _is.MethodConnector(
          name: 'updateMyProfile',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'avatarUrl': _is.ParameterDescription(
              name: 'avatarUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateMyProfile(
                    session,
                    name: params['name'],
                    department: params['department'],
                    year: params['year'],
                    bio: params['bio'],
                    avatarUrl: params['avatarUrl'],
                  ),
        ),
        'getPublicProfile': _is.MethodConnector(
          name: 'getPublicProfile',
          params: {
            'studentId': _is.ParameterDescription(
              name: 'studentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getPublicProfile(
                    session,
                    params['studentId'],
                  ),
        ),
        'getCampusDirectory': _is.MethodConnector(
          name: 'getCampusDirectory',
          params: {
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'department': _is.ParameterDescription(
              name: 'department',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getCampusDirectory(
                    session,
                    searchQuery: params['searchQuery'],
                    department: params['department'],
                    year: params['year'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getDashboard': _is.MethodConnector(
          name: 'getDashboard',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getDashboard(session),
        ),
      },
    );
    connectors['realtime'] = _is.EndpointConnector(
      name: 'realtime',
      endpoint: endpoints['realtime']!,
      methodConnectors: {
        'subscribeCampusEvents': _is.MethodStreamConnector(
          name: 'subscribeCampusEvents',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['realtime'] as _i1wcgdkt.RealtimeEndpoint)
                  .subscribeCampusEvents(session),
        ),
        'subscribeUserEvents': _is.MethodStreamConnector(
          name: 'subscribeUserEvents',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['realtime'] as _i1wcgdkt.RealtimeEndpoint)
                  .subscribeUserEvents(session),
        ),
      },
    );
    connectors['request'] = _is.EndpointConnector(
      name: 'request',
      endpoint: endpoints['request']!,
      methodConnectors: {
        'parseNaturalLanguage': _is.MethodConnector(
          name: 'parseNaturalLanguage',
          params: {
            'rawText': _is.ParameterDescription(
              name: 'rawText',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .parseNaturalLanguage(
                    session,
                    params['rawText'],
                  ),
        ),
        'createRequest': _is.MethodConnector(
          name: 'createRequest',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ivdnzkus.RequestCategory>(),
              nullable: false,
            ),
            'intent': _is.ParameterDescription(
              name: 'intent',
              type: _is.getType<_i8aaiqdc.RequestIntent>(),
              nullable: false,
            ),
            'itemKeywords': _is.ParameterDescription(
              name: 'itemKeywords',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'urgency': _is.ParameterDescription(
              name: 'urgency',
              type: _is.getType<_immmp7q8.UrgencyLevel>(),
              nullable: false,
            ),
            'requiredBy': _is.ParameterDescription(
              name: 'requiredBy',
              type: _is.getType<DateTime>(),
              nullable: false,
            ),
            'returnBy': _is.ParameterDescription(
              name: 'returnBy',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'imageUrl': _is.ParameterDescription(
              name: 'imageUrl',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .createRequest(
                    session,
                    title: params['title'],
                    description: params['description'],
                    category: params['category'],
                    intent: params['intent'],
                    itemKeywords: params['itemKeywords'],
                    location: params['location'],
                    urgency: params['urgency'],
                    requiredBy: params['requiredBy'],
                    returnBy: params['returnBy'],
                    imageUrl: params['imageUrl'],
                  ),
        ),
        'listRequests': _is.MethodConnector(
          name: 'listRequests',
          params: {
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<_ivdnzkus.RequestCategory?>(),
              nullable: true,
            ),
            'intent': _is.ParameterDescription(
              name: 'intent',
              type: _is.getType<_i8aaiqdc.RequestIntent?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includeInactive': _is.ParameterDescription(
              name: 'includeInactive',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'onlyMine': _is.ParameterDescription(
              name: 'onlyMine',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .listRequests(
                    session,
                    category: params['category'],
                    intent: params['intent'],
                    searchQuery: params['searchQuery'],
                    includeInactive: params['includeInactive'],
                    onlyMine: params['onlyMine'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getRequestDetails': _is.MethodConnector(
          name: 'getRequestDetails',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .getRequestDetails(
                    session,
                    params['requestId'],
                  ),
        ),
        'cancelRequest': _is.MethodConnector(
          name: 'cancelRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .cancelRequest(
                    session,
                    params['requestId'],
                  ),
        ),
        'fulfillRequest': _is.MethodConnector(
          name: 'fulfillRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['request'] as _i0kt2fim.RequestEndpoint)
                  .fulfillRequest(
                    session,
                    params['requestId'],
                  ),
        ),
      },
    );
    connectors['seed'] = _is.EndpointConnector(
      name: 'seed',
      endpoint: endpoints['seed']!,
      methodConnectors: {
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['seed'] as _i8h1zywb.SeedEndpoint)
                  .seedDemoData(session),
        ),
      },
    );
    connectors['storage'] = _is.EndpointConnector(
      name: 'storage',
      endpoint: endpoints['storage']!,
      methodConnectors: {
        'getUploadDescription': _is.MethodConnector(
          name: 'getUploadDescription',
          params: {
            'folder': _is.ParameterDescription(
              name: 'folder',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'fileName': _is.ParameterDescription(
              name: 'fileName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'contentLength': _is.ParameterDescription(
              name: 'contentLength',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _ithym10a.StorageEndpoint)
                  .getUploadDescription(
                    session,
                    folder: params['folder'],
                    fileName: params['fileName'],
                    contentLength: params['contentLength'],
                  ),
        ),
        'verifyUpload': _is.MethodConnector(
          name: 'verifyUpload',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _ithym10a.StorageEndpoint)
                  .verifyUpload(
                    session,
                    params['path'],
                  ),
        ),
        'getPublicUrl': _is.MethodConnector(
          name: 'getPublicUrl',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['storage'] as _ithym10a.StorageEndpoint)
                  .getPublicUrl(
                    session,
                    params['path'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _ihg7x08h.FutureCalls();
  }
}
