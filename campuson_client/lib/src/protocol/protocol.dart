/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:campuson_client/src/protocol/campus.dart' as _ivd04a6c;
import 'package:campuson_client/src/protocol/campus_notification.dart'
    as _ihwr3a8r;
import 'package:campuson_client/src/protocol/dtos/conversation_summary.dart'
    as _i51x1oo2;
import 'package:campuson_client/src/protocol/dtos/lost_found_match_result.dart'
    as _i02ke4nt;
import 'package:campuson_client/src/protocol/dtos/match_with_details.dart'
    as _i5bjx8zb;
import 'package:campuson_client/src/protocol/dtos/offer_with_owner.dart'
    as _iczylnsd;
import 'package:campuson_client/src/protocol/dtos/public_student.dart'
    as _igaxoyny;
import 'package:campuson_client/src/protocol/dtos/request_with_creator.dart'
    as _iec9jogu;
import 'package:campuson_client/src/protocol/lost_found_post.dart' as _isernp2h;
import 'package:campuson_client/src/protocol/message.dart' as _ib6e65yv;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'campus.dart' as _ihrlwpqt;
import 'campus_match.dart' as _ipkgnk7u;
import 'campus_membership.dart' as _ia958fxh;
import 'campus_notification.dart' as _ik9ino7k;
import 'campus_request.dart' as _i4z3vbvg;
import 'conversation.dart' as _ineda879;
import 'conversation_member.dart' as _ipq8dz52;
import 'dtos/conversation_summary.dart' as _izwt5d2s;
import 'dtos/dashboard_summary.dart' as _izdjffwo;
import 'dtos/lost_found_match_result.dart' as _i3sicgg4;
import 'dtos/match_with_details.dart' as _iw7h9knc;
import 'dtos/offer_with_owner.dart' as _iaxz2s9v;
import 'dtos/parsed_request.dart' as _inor9p9m;
import 'dtos/public_student.dart' as _ido7o3y3;
import 'dtos/realtime_event.dart' as _i29c6cex;
import 'dtos/request_with_creator.dart' as _ibocavl2;
import 'enums/item_condition.dart' as _iphajc7w;
import 'enums/lost_found_status.dart' as _ie8ltt6m;
import 'enums/lost_found_type.dart' as _ixbgduwy;
import 'enums/match_status.dart' as _ie8633h4;
import 'enums/notification_type.dart' as _ij5x7qg1;
import 'enums/offer_status.dart' as _incjdfc5;
import 'enums/offer_type.dart' as _i0eg5xt1;
import 'enums/request_category.dart' as _irttj75b;
import 'enums/request_intent.dart' as _ib4cdeyc;
import 'enums/request_status.dart' as _i4nvmvf1;
import 'enums/urgency_level.dart' as _ic819mp4;
import 'enums/verification_status.dart' as _i7319zdt;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'lost_found_post.dart' as _ijpinsq8;
import 'marketplace_offer.dart' as _i2iisjua;
import 'message.dart' as _ify7mmka;
import 'student_profile.dart' as _iovtxv26;
export 'campus.dart';
export 'campus_match.dart';
export 'campus_membership.dart';
export 'campus_notification.dart';
export 'campus_request.dart';
export 'conversation.dart';
export 'conversation_member.dart';
export 'dtos/conversation_summary.dart';
export 'dtos/dashboard_summary.dart';
export 'dtos/lost_found_match_result.dart';
export 'dtos/match_with_details.dart';
export 'dtos/offer_with_owner.dart';
export 'dtos/parsed_request.dart';
export 'dtos/public_student.dart';
export 'dtos/realtime_event.dart';
export 'dtos/request_with_creator.dart';
export 'enums/item_condition.dart';
export 'enums/lost_found_status.dart';
export 'enums/lost_found_type.dart';
export 'enums/match_status.dart';
export 'enums/notification_type.dart';
export 'enums/offer_status.dart';
export 'enums/offer_type.dart';
export 'enums/request_category.dart';
export 'enums/request_intent.dart';
export 'enums/request_status.dart';
export 'enums/urgency_level.dart';
export 'enums/verification_status.dart';
export 'greetings/greeting.dart';
export 'lost_found_post.dart';
export 'marketplace_offer.dart';
export 'message.dart';
export 'student_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ihrlwpqt.Campus>,
          _isc.getType<_ipkgnk7u.CampusMatch>,
          _isc.getType<_ia958fxh.CampusMembership>,
          _isc.getType<_ik9ino7k.CampusNotification>,
          _isc.getType<_i4z3vbvg.CampusRequest>,
          _isc.getType<_ineda879.Conversation>,
          _isc.getType<_ipq8dz52.ConversationMember>,
          _isc.getType<_izwt5d2s.ConversationSummary>,
          _isc.getType<_izdjffwo.DashboardSummary>,
          _isc.getType<_i3sicgg4.LostFoundMatchResult>,
          _isc.getType<_iw7h9knc.MatchWithDetails>,
          _isc.getType<_iaxz2s9v.OfferWithOwner>,
          _isc.getType<_inor9p9m.ParsedRequest>,
          _isc.getType<_ido7o3y3.PublicStudent>,
          _isc.getType<_i29c6cex.RealtimeEvent>,
          _isc.getType<_ibocavl2.RequestWithCreator>,
          _isc.getType<_iphajc7w.ItemCondition>,
          _isc.getType<_ie8ltt6m.LostFoundStatus>,
          _isc.getType<_ixbgduwy.LostFoundType>,
          _isc.getType<_ie8633h4.MatchStatus>,
          _isc.getType<_ij5x7qg1.NotificationType>,
          _isc.getType<_incjdfc5.OfferStatus>,
          _isc.getType<_i0eg5xt1.OfferType>,
          _isc.getType<_irttj75b.RequestCategory>,
          _isc.getType<_ib4cdeyc.RequestIntent>,
          _isc.getType<_i4nvmvf1.RequestStatus>,
          _isc.getType<_ic819mp4.UrgencyLevel>,
          _isc.getType<_i7319zdt.VerificationStatus>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ijpinsq8.LostFoundPost>,
          _isc.getType<_i2iisjua.MarketplaceOffer>,
          _isc.getType<_ify7mmka.Message>,
          _isc.getType<_iovtxv26.StudentProfile>,
          _isc.getType<_ihrlwpqt.Campus?>,
          _isc.getType<_ipkgnk7u.CampusMatch?>,
          _isc.getType<_ia958fxh.CampusMembership?>,
          _isc.getType<_ik9ino7k.CampusNotification?>,
          _isc.getType<_i4z3vbvg.CampusRequest?>,
          _isc.getType<_ineda879.Conversation?>,
          _isc.getType<_ipq8dz52.ConversationMember?>,
          _isc.getType<_izwt5d2s.ConversationSummary?>,
          _isc.getType<_izdjffwo.DashboardSummary?>,
          _isc.getType<_i3sicgg4.LostFoundMatchResult?>,
          _isc.getType<_iw7h9knc.MatchWithDetails?>,
          _isc.getType<_iaxz2s9v.OfferWithOwner?>,
          _isc.getType<_inor9p9m.ParsedRequest?>,
          _isc.getType<_ido7o3y3.PublicStudent?>,
          _isc.getType<_i29c6cex.RealtimeEvent?>,
          _isc.getType<_ibocavl2.RequestWithCreator?>,
          _isc.getType<_iphajc7w.ItemCondition?>,
          _isc.getType<_ie8ltt6m.LostFoundStatus?>,
          _isc.getType<_ixbgduwy.LostFoundType?>,
          _isc.getType<_ie8633h4.MatchStatus?>,
          _isc.getType<_ij5x7qg1.NotificationType?>,
          _isc.getType<_incjdfc5.OfferStatus?>,
          _isc.getType<_i0eg5xt1.OfferType?>,
          _isc.getType<_irttj75b.RequestCategory?>,
          _isc.getType<_ib4cdeyc.RequestIntent?>,
          _isc.getType<_i4nvmvf1.RequestStatus?>,
          _isc.getType<_ic819mp4.UrgencyLevel?>,
          _isc.getType<_i7319zdt.VerificationStatus?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ijpinsq8.LostFoundPost?>,
          _isc.getType<_i2iisjua.MarketplaceOffer?>,
          _isc.getType<_ify7mmka.Message?>,
          _isc.getType<_iovtxv26.StudentProfile?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ibocavl2.RequestWithCreator>>,
          _isc.getType<List<_iw7h9knc.MatchWithDetails>>,
          _isc.getType<List<_iaxz2s9v.OfferWithOwner>>,
          _isc.getType<List<_ijpinsq8.LostFoundPost>>,
          _isc.getType<List<_ivd04a6c.Campus>>,
          _isc.getType<List<_isernp2h.LostFoundPost>>,
          _isc.getType<List<_i02ke4nt.LostFoundMatchResult>>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_iczylnsd.OfferWithOwner>>,
          _isc.getType<List<_i5bjx8zb.MatchWithDetails>>,
          _isc.getType<List<_i51x1oo2.ConversationSummary>>,
          _isc.getType<List<_ib6e65yv.Message>>,
          _isc.getType<List<_ihwr3a8r.CampusNotification>>,
          _isc.getType<List<_igaxoyny.PublicStudent>>,
          _isc.getType<List<_iec9jogu.RequestWithCreator>>,
          _isc.getType<Map<String, int>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Campus',
          'CampusMatch',
          'CampusMembership',
          'CampusNotification',
          'CampusRequest',
          'Conversation',
          'ConversationMember',
          'ConversationSummary',
          'DashboardSummary',
          'LostFoundMatchResult',
          'MatchWithDetails',
          'OfferWithOwner',
          'ParsedRequest',
          'PublicStudent',
          'RealtimeEvent',
          'RequestWithCreator',
          'ItemCondition',
          'LostFoundStatus',
          'LostFoundType',
          'MatchStatus',
          'NotificationType',
          'OfferStatus',
          'OfferType',
          'RequestCategory',
          'RequestIntent',
          'RequestStatus',
          'UrgencyLevel',
          'VerificationStatus',
          'Greeting',
          'LostFoundPost',
          'MarketplaceOffer',
          'Message',
          'StudentProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ihrlwpqt.Campus) {
      return _ihrlwpqt.Campus.fromJson(data) as T;
    }
    if (t == _ipkgnk7u.CampusMatch) {
      return _ipkgnk7u.CampusMatch.fromJson(data) as T;
    }
    if (t == _ia958fxh.CampusMembership) {
      return _ia958fxh.CampusMembership.fromJson(data) as T;
    }
    if (t == _ik9ino7k.CampusNotification) {
      return _ik9ino7k.CampusNotification.fromJson(data) as T;
    }
    if (t == _i4z3vbvg.CampusRequest) {
      return _i4z3vbvg.CampusRequest.fromJson(data) as T;
    }
    if (t == _ineda879.Conversation) {
      return _ineda879.Conversation.fromJson(data) as T;
    }
    if (t == _ipq8dz52.ConversationMember) {
      return _ipq8dz52.ConversationMember.fromJson(data) as T;
    }
    if (t == _izwt5d2s.ConversationSummary) {
      return _izwt5d2s.ConversationSummary.fromJson(data) as T;
    }
    if (t == _izdjffwo.DashboardSummary) {
      return _izdjffwo.DashboardSummary.fromJson(data) as T;
    }
    if (t == _i3sicgg4.LostFoundMatchResult) {
      return _i3sicgg4.LostFoundMatchResult.fromJson(data) as T;
    }
    if (t == _iw7h9knc.MatchWithDetails) {
      return _iw7h9knc.MatchWithDetails.fromJson(data) as T;
    }
    if (t == _iaxz2s9v.OfferWithOwner) {
      return _iaxz2s9v.OfferWithOwner.fromJson(data) as T;
    }
    if (t == _inor9p9m.ParsedRequest) {
      return _inor9p9m.ParsedRequest.fromJson(data) as T;
    }
    if (t == _ido7o3y3.PublicStudent) {
      return _ido7o3y3.PublicStudent.fromJson(data) as T;
    }
    if (t == _i29c6cex.RealtimeEvent) {
      return _i29c6cex.RealtimeEvent.fromJson(data) as T;
    }
    if (t == _ibocavl2.RequestWithCreator) {
      return _ibocavl2.RequestWithCreator.fromJson(data) as T;
    }
    if (t == _iphajc7w.ItemCondition) {
      return _iphajc7w.ItemCondition.fromJson(data) as T;
    }
    if (t == _ie8ltt6m.LostFoundStatus) {
      return _ie8ltt6m.LostFoundStatus.fromJson(data) as T;
    }
    if (t == _ixbgduwy.LostFoundType) {
      return _ixbgduwy.LostFoundType.fromJson(data) as T;
    }
    if (t == _ie8633h4.MatchStatus) {
      return _ie8633h4.MatchStatus.fromJson(data) as T;
    }
    if (t == _ij5x7qg1.NotificationType) {
      return _ij5x7qg1.NotificationType.fromJson(data) as T;
    }
    if (t == _incjdfc5.OfferStatus) {
      return _incjdfc5.OfferStatus.fromJson(data) as T;
    }
    if (t == _i0eg5xt1.OfferType) {
      return _i0eg5xt1.OfferType.fromJson(data) as T;
    }
    if (t == _irttj75b.RequestCategory) {
      return _irttj75b.RequestCategory.fromJson(data) as T;
    }
    if (t == _ib4cdeyc.RequestIntent) {
      return _ib4cdeyc.RequestIntent.fromJson(data) as T;
    }
    if (t == _i4nvmvf1.RequestStatus) {
      return _i4nvmvf1.RequestStatus.fromJson(data) as T;
    }
    if (t == _ic819mp4.UrgencyLevel) {
      return _ic819mp4.UrgencyLevel.fromJson(data) as T;
    }
    if (t == _i7319zdt.VerificationStatus) {
      return _i7319zdt.VerificationStatus.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ijpinsq8.LostFoundPost) {
      return _ijpinsq8.LostFoundPost.fromJson(data) as T;
    }
    if (t == _i2iisjua.MarketplaceOffer) {
      return _i2iisjua.MarketplaceOffer.fromJson(data) as T;
    }
    if (t == _ify7mmka.Message) {
      return _ify7mmka.Message.fromJson(data) as T;
    }
    if (t == _iovtxv26.StudentProfile) {
      return _iovtxv26.StudentProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_ihrlwpqt.Campus?>()) {
      return (data != null ? _ihrlwpqt.Campus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipkgnk7u.CampusMatch?>()) {
      return (data != null ? _ipkgnk7u.CampusMatch.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia958fxh.CampusMembership?>()) {
      return (data != null ? _ia958fxh.CampusMembership.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ik9ino7k.CampusNotification?>()) {
      return (data != null ? _ik9ino7k.CampusNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4z3vbvg.CampusRequest?>()) {
      return (data != null ? _i4z3vbvg.CampusRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ineda879.Conversation?>()) {
      return (data != null ? _ineda879.Conversation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipq8dz52.ConversationMember?>()) {
      return (data != null ? _ipq8dz52.ConversationMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izwt5d2s.ConversationSummary?>()) {
      return (data != null
              ? _izwt5d2s.ConversationSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izdjffwo.DashboardSummary?>()) {
      return (data != null ? _izdjffwo.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3sicgg4.LostFoundMatchResult?>()) {
      return (data != null
              ? _i3sicgg4.LostFoundMatchResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw7h9knc.MatchWithDetails?>()) {
      return (data != null ? _iw7h9knc.MatchWithDetails.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaxz2s9v.OfferWithOwner?>()) {
      return (data != null ? _iaxz2s9v.OfferWithOwner.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inor9p9m.ParsedRequest?>()) {
      return (data != null ? _inor9p9m.ParsedRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ido7o3y3.PublicStudent?>()) {
      return (data != null ? _ido7o3y3.PublicStudent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i29c6cex.RealtimeEvent?>()) {
      return (data != null ? _i29c6cex.RealtimeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibocavl2.RequestWithCreator?>()) {
      return (data != null ? _ibocavl2.RequestWithCreator.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iphajc7w.ItemCondition?>()) {
      return (data != null ? _iphajc7w.ItemCondition.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie8ltt6m.LostFoundStatus?>()) {
      return (data != null ? _ie8ltt6m.LostFoundStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixbgduwy.LostFoundType?>()) {
      return (data != null ? _ixbgduwy.LostFoundType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie8633h4.MatchStatus?>()) {
      return (data != null ? _ie8633h4.MatchStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij5x7qg1.NotificationType?>()) {
      return (data != null ? _ij5x7qg1.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_incjdfc5.OfferStatus?>()) {
      return (data != null ? _incjdfc5.OfferStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0eg5xt1.OfferType?>()) {
      return (data != null ? _i0eg5xt1.OfferType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irttj75b.RequestCategory?>()) {
      return (data != null ? _irttj75b.RequestCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ib4cdeyc.RequestIntent?>()) {
      return (data != null ? _ib4cdeyc.RequestIntent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4nvmvf1.RequestStatus?>()) {
      return (data != null ? _i4nvmvf1.RequestStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic819mp4.UrgencyLevel?>()) {
      return (data != null ? _ic819mp4.UrgencyLevel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7319zdt.VerificationStatus?>()) {
      return (data != null ? _i7319zdt.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijpinsq8.LostFoundPost?>()) {
      return (data != null ? _ijpinsq8.LostFoundPost.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2iisjua.MarketplaceOffer?>()) {
      return (data != null ? _i2iisjua.MarketplaceOffer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ify7mmka.Message?>()) {
      return (data != null ? _ify7mmka.Message.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iovtxv26.StudentProfile?>()) {
      return (data != null ? _iovtxv26.StudentProfile.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ibocavl2.RequestWithCreator>) {
      return (data as List)
              .map((e) => deserialize<_ibocavl2.RequestWithCreator>(e))
              .toList()
          as T;
    }
    if (t == List<_iw7h9knc.MatchWithDetails>) {
      return (data as List)
              .map((e) => deserialize<_iw7h9knc.MatchWithDetails>(e))
              .toList()
          as T;
    }
    if (t == List<_iaxz2s9v.OfferWithOwner>) {
      return (data as List)
              .map((e) => deserialize<_iaxz2s9v.OfferWithOwner>(e))
              .toList()
          as T;
    }
    if (t == List<_ijpinsq8.LostFoundPost>) {
      return (data as List)
              .map((e) => deserialize<_ijpinsq8.LostFoundPost>(e))
              .toList()
          as T;
    }
    if (t == List<_ivd04a6c.Campus>) {
      return (data as List)
              .map((e) => deserialize<_ivd04a6c.Campus>(e))
              .toList()
          as T;
    }
    if (t == List<_isernp2h.LostFoundPost>) {
      return (data as List)
              .map((e) => deserialize<_isernp2h.LostFoundPost>(e))
              .toList()
          as T;
    }
    if (t == List<_i02ke4nt.LostFoundMatchResult>) {
      return (data as List)
              .map((e) => deserialize<_i02ke4nt.LostFoundMatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_iczylnsd.OfferWithOwner>) {
      return (data as List)
              .map((e) => deserialize<_iczylnsd.OfferWithOwner>(e))
              .toList()
          as T;
    }
    if (t == List<_i5bjx8zb.MatchWithDetails>) {
      return (data as List)
              .map((e) => deserialize<_i5bjx8zb.MatchWithDetails>(e))
              .toList()
          as T;
    }
    if (t == List<_i51x1oo2.ConversationSummary>) {
      return (data as List)
              .map((e) => deserialize<_i51x1oo2.ConversationSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ib6e65yv.Message>) {
      return (data as List)
              .map((e) => deserialize<_ib6e65yv.Message>(e))
              .toList()
          as T;
    }
    if (t == List<_ihwr3a8r.CampusNotification>) {
      return (data as List)
              .map((e) => deserialize<_ihwr3a8r.CampusNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_igaxoyny.PublicStudent>) {
      return (data as List)
              .map((e) => deserialize<_igaxoyny.PublicStudent>(e))
              .toList()
          as T;
    }
    if (t == List<_iec9jogu.RequestWithCreator>) {
      return (data as List)
              .map((e) => deserialize<_iec9jogu.RequestWithCreator>(e))
              .toList()
          as T;
    }
    if (t == Map<String, int>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<int>(v)),
          )
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ihrlwpqt.Campus => 'Campus',
      _ipkgnk7u.CampusMatch => 'CampusMatch',
      _ia958fxh.CampusMembership => 'CampusMembership',
      _ik9ino7k.CampusNotification => 'CampusNotification',
      _i4z3vbvg.CampusRequest => 'CampusRequest',
      _ineda879.Conversation => 'Conversation',
      _ipq8dz52.ConversationMember => 'ConversationMember',
      _izwt5d2s.ConversationSummary => 'ConversationSummary',
      _izdjffwo.DashboardSummary => 'DashboardSummary',
      _i3sicgg4.LostFoundMatchResult => 'LostFoundMatchResult',
      _iw7h9knc.MatchWithDetails => 'MatchWithDetails',
      _iaxz2s9v.OfferWithOwner => 'OfferWithOwner',
      _inor9p9m.ParsedRequest => 'ParsedRequest',
      _ido7o3y3.PublicStudent => 'PublicStudent',
      _i29c6cex.RealtimeEvent => 'RealtimeEvent',
      _ibocavl2.RequestWithCreator => 'RequestWithCreator',
      _iphajc7w.ItemCondition => 'ItemCondition',
      _ie8ltt6m.LostFoundStatus => 'LostFoundStatus',
      _ixbgduwy.LostFoundType => 'LostFoundType',
      _ie8633h4.MatchStatus => 'MatchStatus',
      _ij5x7qg1.NotificationType => 'NotificationType',
      _incjdfc5.OfferStatus => 'OfferStatus',
      _i0eg5xt1.OfferType => 'OfferType',
      _irttj75b.RequestCategory => 'RequestCategory',
      _ib4cdeyc.RequestIntent => 'RequestIntent',
      _i4nvmvf1.RequestStatus => 'RequestStatus',
      _ic819mp4.UrgencyLevel => 'UrgencyLevel',
      _i7319zdt.VerificationStatus => 'VerificationStatus',
      _izw8z7ou.Greeting => 'Greeting',
      _ijpinsq8.LostFoundPost => 'LostFoundPost',
      _i2iisjua.MarketplaceOffer => 'MarketplaceOffer',
      _ify7mmka.Message => 'Message',
      _iovtxv26.StudentProfile => 'StudentProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('campuson.', '');
    }

    switch (data) {
      case _ihrlwpqt.Campus():
        return 'Campus';
      case _ipkgnk7u.CampusMatch():
        return 'CampusMatch';
      case _ia958fxh.CampusMembership():
        return 'CampusMembership';
      case _ik9ino7k.CampusNotification():
        return 'CampusNotification';
      case _i4z3vbvg.CampusRequest():
        return 'CampusRequest';
      case _ineda879.Conversation():
        return 'Conversation';
      case _ipq8dz52.ConversationMember():
        return 'ConversationMember';
      case _izwt5d2s.ConversationSummary():
        return 'ConversationSummary';
      case _izdjffwo.DashboardSummary():
        return 'DashboardSummary';
      case _i3sicgg4.LostFoundMatchResult():
        return 'LostFoundMatchResult';
      case _iw7h9knc.MatchWithDetails():
        return 'MatchWithDetails';
      case _iaxz2s9v.OfferWithOwner():
        return 'OfferWithOwner';
      case _inor9p9m.ParsedRequest():
        return 'ParsedRequest';
      case _ido7o3y3.PublicStudent():
        return 'PublicStudent';
      case _i29c6cex.RealtimeEvent():
        return 'RealtimeEvent';
      case _ibocavl2.RequestWithCreator():
        return 'RequestWithCreator';
      case _iphajc7w.ItemCondition():
        return 'ItemCondition';
      case _ie8ltt6m.LostFoundStatus():
        return 'LostFoundStatus';
      case _ixbgduwy.LostFoundType():
        return 'LostFoundType';
      case _ie8633h4.MatchStatus():
        return 'MatchStatus';
      case _ij5x7qg1.NotificationType():
        return 'NotificationType';
      case _incjdfc5.OfferStatus():
        return 'OfferStatus';
      case _i0eg5xt1.OfferType():
        return 'OfferType';
      case _irttj75b.RequestCategory():
        return 'RequestCategory';
      case _ib4cdeyc.RequestIntent():
        return 'RequestIntent';
      case _i4nvmvf1.RequestStatus():
        return 'RequestStatus';
      case _ic819mp4.UrgencyLevel():
        return 'UrgencyLevel';
      case _i7319zdt.VerificationStatus():
        return 'VerificationStatus';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ijpinsq8.LostFoundPost():
        return 'LostFoundPost';
      case _i2iisjua.MarketplaceOffer():
        return 'MarketplaceOffer';
      case _ify7mmka.Message():
        return 'Message';
      case _iovtxv26.StudentProfile():
        return 'StudentProfile';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Campus') {
      return deserialize<_ihrlwpqt.Campus>(data['data']);
    }
    if (dataClassName == 'CampusMatch') {
      return deserialize<_ipkgnk7u.CampusMatch>(data['data']);
    }
    if (dataClassName == 'CampusMembership') {
      return deserialize<_ia958fxh.CampusMembership>(data['data']);
    }
    if (dataClassName == 'CampusNotification') {
      return deserialize<_ik9ino7k.CampusNotification>(data['data']);
    }
    if (dataClassName == 'CampusRequest') {
      return deserialize<_i4z3vbvg.CampusRequest>(data['data']);
    }
    if (dataClassName == 'Conversation') {
      return deserialize<_ineda879.Conversation>(data['data']);
    }
    if (dataClassName == 'ConversationMember') {
      return deserialize<_ipq8dz52.ConversationMember>(data['data']);
    }
    if (dataClassName == 'ConversationSummary') {
      return deserialize<_izwt5d2s.ConversationSummary>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_izdjffwo.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'LostFoundMatchResult') {
      return deserialize<_i3sicgg4.LostFoundMatchResult>(data['data']);
    }
    if (dataClassName == 'MatchWithDetails') {
      return deserialize<_iw7h9knc.MatchWithDetails>(data['data']);
    }
    if (dataClassName == 'OfferWithOwner') {
      return deserialize<_iaxz2s9v.OfferWithOwner>(data['data']);
    }
    if (dataClassName == 'ParsedRequest') {
      return deserialize<_inor9p9m.ParsedRequest>(data['data']);
    }
    if (dataClassName == 'PublicStudent') {
      return deserialize<_ido7o3y3.PublicStudent>(data['data']);
    }
    if (dataClassName == 'RealtimeEvent') {
      return deserialize<_i29c6cex.RealtimeEvent>(data['data']);
    }
    if (dataClassName == 'RequestWithCreator') {
      return deserialize<_ibocavl2.RequestWithCreator>(data['data']);
    }
    if (dataClassName == 'ItemCondition') {
      return deserialize<_iphajc7w.ItemCondition>(data['data']);
    }
    if (dataClassName == 'LostFoundStatus') {
      return deserialize<_ie8ltt6m.LostFoundStatus>(data['data']);
    }
    if (dataClassName == 'LostFoundType') {
      return deserialize<_ixbgduwy.LostFoundType>(data['data']);
    }
    if (dataClassName == 'MatchStatus') {
      return deserialize<_ie8633h4.MatchStatus>(data['data']);
    }
    if (dataClassName == 'NotificationType') {
      return deserialize<_ij5x7qg1.NotificationType>(data['data']);
    }
    if (dataClassName == 'OfferStatus') {
      return deserialize<_incjdfc5.OfferStatus>(data['data']);
    }
    if (dataClassName == 'OfferType') {
      return deserialize<_i0eg5xt1.OfferType>(data['data']);
    }
    if (dataClassName == 'RequestCategory') {
      return deserialize<_irttj75b.RequestCategory>(data['data']);
    }
    if (dataClassName == 'RequestIntent') {
      return deserialize<_ib4cdeyc.RequestIntent>(data['data']);
    }
    if (dataClassName == 'RequestStatus') {
      return deserialize<_i4nvmvf1.RequestStatus>(data['data']);
    }
    if (dataClassName == 'UrgencyLevel') {
      return deserialize<_ic819mp4.UrgencyLevel>(data['data']);
    }
    if (dataClassName == 'VerificationStatus') {
      return deserialize<_i7319zdt.VerificationStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LostFoundPost') {
      return deserialize<_ijpinsq8.LostFoundPost>(data['data']);
    }
    if (dataClassName == 'MarketplaceOffer') {
      return deserialize<_i2iisjua.MarketplaceOffer>(data['data']);
    }
    if (dataClassName == 'Message') {
      return deserialize<_ify7mmka.Message>(data['data']);
    }
    if (dataClassName == 'StudentProfile') {
      return deserialize<_iovtxv26.StudentProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('campuson', this);
    _iacc.Protocol().registerHostProtocol('campuson', this);
  }

  @override
  String getModuleName() => 'campuson';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
