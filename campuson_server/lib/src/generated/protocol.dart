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
import 'package:campuson_server/src/generated/campus.dart' as _ia0rjza1;
import 'package:campuson_server/src/generated/campus_notification.dart'
    as _iknwu1q1;
import 'package:campuson_server/src/generated/dtos/conversation_summary.dart'
    as _izn8adm3;
import 'package:campuson_server/src/generated/dtos/lost_found_match_result.dart'
    as _ig9tspzr;
import 'package:campuson_server/src/generated/dtos/match_with_details.dart'
    as _indn21mv;
import 'package:campuson_server/src/generated/dtos/offer_with_owner.dart'
    as _itovy0wn;
import 'package:campuson_server/src/generated/dtos/public_student.dart'
    as _iyuf17aj;
import 'package:campuson_server/src/generated/dtos/request_with_creator.dart'
    as _ipb5x3x0;
import 'package:campuson_server/src/generated/lost_found_post.dart'
    as _ic4vs8lx;
import 'package:campuson_server/src/generated/message.dart' as _ihl9i90t;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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
import 'future_calls_generated_models/expiration_future_call_expire_check_model.dart'
    as _iaallok4;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ihrlwpqt.Campus>,
          _is.getType<_ipkgnk7u.CampusMatch>,
          _is.getType<_ia958fxh.CampusMembership>,
          _is.getType<_ik9ino7k.CampusNotification>,
          _is.getType<_i4z3vbvg.CampusRequest>,
          _is.getType<_ineda879.Conversation>,
          _is.getType<_ipq8dz52.ConversationMember>,
          _is.getType<_izwt5d2s.ConversationSummary>,
          _is.getType<_izdjffwo.DashboardSummary>,
          _is.getType<_i3sicgg4.LostFoundMatchResult>,
          _is.getType<_iw7h9knc.MatchWithDetails>,
          _is.getType<_iaxz2s9v.OfferWithOwner>,
          _is.getType<_inor9p9m.ParsedRequest>,
          _is.getType<_ido7o3y3.PublicStudent>,
          _is.getType<_i29c6cex.RealtimeEvent>,
          _is.getType<_ibocavl2.RequestWithCreator>,
          _is.getType<_iphajc7w.ItemCondition>,
          _is.getType<_ie8ltt6m.LostFoundStatus>,
          _is.getType<_ixbgduwy.LostFoundType>,
          _is.getType<_ie8633h4.MatchStatus>,
          _is.getType<_ij5x7qg1.NotificationType>,
          _is.getType<_incjdfc5.OfferStatus>,
          _is.getType<_i0eg5xt1.OfferType>,
          _is.getType<_irttj75b.RequestCategory>,
          _is.getType<_ib4cdeyc.RequestIntent>,
          _is.getType<_i4nvmvf1.RequestStatus>,
          _is.getType<_ic819mp4.UrgencyLevel>,
          _is.getType<_i7319zdt.VerificationStatus>,
          _is.getType<_iaallok4.ExpirationFutureCallExpireCheckModel>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ijpinsq8.LostFoundPost>,
          _is.getType<_i2iisjua.MarketplaceOffer>,
          _is.getType<_ify7mmka.Message>,
          _is.getType<_iovtxv26.StudentProfile>,
          _is.getType<_ihrlwpqt.Campus?>,
          _is.getType<_ipkgnk7u.CampusMatch?>,
          _is.getType<_ia958fxh.CampusMembership?>,
          _is.getType<_ik9ino7k.CampusNotification?>,
          _is.getType<_i4z3vbvg.CampusRequest?>,
          _is.getType<_ineda879.Conversation?>,
          _is.getType<_ipq8dz52.ConversationMember?>,
          _is.getType<_izwt5d2s.ConversationSummary?>,
          _is.getType<_izdjffwo.DashboardSummary?>,
          _is.getType<_i3sicgg4.LostFoundMatchResult?>,
          _is.getType<_iw7h9knc.MatchWithDetails?>,
          _is.getType<_iaxz2s9v.OfferWithOwner?>,
          _is.getType<_inor9p9m.ParsedRequest?>,
          _is.getType<_ido7o3y3.PublicStudent?>,
          _is.getType<_i29c6cex.RealtimeEvent?>,
          _is.getType<_ibocavl2.RequestWithCreator?>,
          _is.getType<_iphajc7w.ItemCondition?>,
          _is.getType<_ie8ltt6m.LostFoundStatus?>,
          _is.getType<_ixbgduwy.LostFoundType?>,
          _is.getType<_ie8633h4.MatchStatus?>,
          _is.getType<_ij5x7qg1.NotificationType?>,
          _is.getType<_incjdfc5.OfferStatus?>,
          _is.getType<_i0eg5xt1.OfferType?>,
          _is.getType<_irttj75b.RequestCategory?>,
          _is.getType<_ib4cdeyc.RequestIntent?>,
          _is.getType<_i4nvmvf1.RequestStatus?>,
          _is.getType<_ic819mp4.UrgencyLevel?>,
          _is.getType<_i7319zdt.VerificationStatus?>,
          _is.getType<_iaallok4.ExpirationFutureCallExpireCheckModel?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ijpinsq8.LostFoundPost?>,
          _is.getType<_i2iisjua.MarketplaceOffer?>,
          _is.getType<_ify7mmka.Message?>,
          _is.getType<_iovtxv26.StudentProfile?>,
          _is.getType<List<String>>,
          _is.getType<List<_ibocavl2.RequestWithCreator>>,
          _is.getType<List<_iw7h9knc.MatchWithDetails>>,
          _is.getType<List<_iaxz2s9v.OfferWithOwner>>,
          _is.getType<List<_ijpinsq8.LostFoundPost>>,
          _is.getType<List<_ia0rjza1.Campus>>,
          _is.getType<List<_ic4vs8lx.LostFoundPost>>,
          _is.getType<List<_ig9tspzr.LostFoundMatchResult>>,
          _is.getType<List<String>>,
          _is.getType<List<String>?>,
          _is.getType<List<_itovy0wn.OfferWithOwner>>,
          _is.getType<List<_indn21mv.MatchWithDetails>>,
          _is.getType<List<_izn8adm3.ConversationSummary>>,
          _is.getType<List<_ihl9i90t.Message>>,
          _is.getType<List<_iknwu1q1.CampusNotification>>,
          _is.getType<List<_iyuf17aj.PublicStudent>>,
          _is.getType<List<_ipb5x3x0.RequestWithCreator>>,
          _is.getType<Map<String, int>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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
          'ExpirationFutureCallExpireCheckModel',
          'Greeting',
          'LostFoundPost',
          'MarketplaceOffer',
          'Message',
          'StudentProfile',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'campus',
      dartName: 'Campus',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'shortName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'approvedEmailDomains',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'locations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'campus_short_name_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'shortName',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_match',
      dartName: 'CampusMatch',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'offerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'offerOwnerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requesterId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'matchReasons',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:MatchStatus',
        ),
        _isp.ColumnDefinition(
          name: 'conversationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_match_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_match_fk_1',
          columns: ['requestId'],
          referenceTable: 'campus_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_match_fk_2',
          columns: ['offerId'],
          referenceTable: 'marketplace_offer',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_match_fk_3',
          columns: ['offerOwnerId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_match_fk_4',
          columns: ['requesterId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'match_request_offer_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'offerId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'match_campus_requester_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requesterId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'match_campus_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'offerOwnerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_membership',
      dartName: 'CampusMembership',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'studentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VerificationStatus',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedDomain',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_membership_fk_0',
          columns: ['studentId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_membership_fk_1',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'membership_student_campus_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'membership_campus_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_notification',
      dartName: 'CampusNotification',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'recipientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:NotificationType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'relatedEntityType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'relatedEntityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_notification_fk_0',
          columns: ['recipientId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_notification_fk_1',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'notif_recipient_read_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'recipientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isRead',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'campus_request',
      dartName: 'CampusRequest',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'creatorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RequestCategory',
        ),
        _isp.ColumnDefinition(
          name: 'intent',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RequestIntent',
        ),
        _isp.ColumnDefinition(
          name: 'itemKeywords',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'urgency',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:UrgencyLevel',
        ),
        _isp.ColumnDefinition(
          name: 'requiredBy',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'returnBy',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RequestStatus',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedMatchId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isSeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_request_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'campus_request_fk_1',
          columns: ['creatorId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'request_campus_status_exp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expiresAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'request_creator_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'creatorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'request_campus_cat_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'conversation',
      dartName: 'Conversation',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantOneId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'participantTwoId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'contextType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'contextEntityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'contextTitle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'lastMessageText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'lastMessageAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'conversation_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'conversation_fk_1',
          columns: ['participantOneId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'conversation_fk_2',
          columns: ['participantTwoId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'conv_pair_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantOneId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'participantTwoId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'conv_last_msg_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'lastMessageAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'conversation_member',
      dartName: 'ConversationMember',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'conversationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'studentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'unreadCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'lastReadAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'conversation_member_fk_0',
          columns: ['conversationId'],
          referenceTable: 'conversation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'conversation_member_fk_1',
          columns: ['studentId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'conv_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conversationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'conv_member_student_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'studentId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'lost_found_post',
      dartName: 'LostFoundPost',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'creatorId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LostFoundType',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'occurredAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'keywords',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:LostFoundStatus',
        ),
        _isp.ColumnDefinition(
          name: 'isSeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'lost_found_post_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'lost_found_post_fk_1',
          columns: ['creatorId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'lost_found_campus_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'type',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'lost_found_creator_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'creatorId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'marketplace_offer',
      dartName: 'MarketplaceOffer',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RequestCategory',
        ),
        _isp.ColumnDefinition(
          name: 'offerType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OfferType',
        ),
        _isp.ColumnDefinition(
          name: 'price',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'condition',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ItemCondition',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'keywords',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'availableFrom',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'availableUntil',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:OfferStatus',
        ),
        _isp.ColumnDefinition(
          name: 'isSeeded',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'marketplace_offer_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'marketplace_offer_fk_1',
          columns: ['ownerId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'offer_campus_status_cat_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'offer_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'message',
      dartName: 'Message',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'conversationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'message_fk_0',
          columns: ['conversationId'],
          referenceTable: 'conversation',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'message_fk_1',
          columns: ['senderId'],
          referenceTable: 'student_profile',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'message_conv_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'conversationId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'student_profile',
      dartName: 'StudentProfile',
      schema: 'public',
      module: 'campuson',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'campusId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'department',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'year',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'avatarUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'completedExchanges',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isDemoAccount',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'student_profile_fk_0',
          columns: ['campusId'],
          referenceTable: 'campus',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'student_auth_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'student_campus_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'campusId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _iaallok4.ExpirationFutureCallExpireCheckModel) {
      return _iaallok4.ExpirationFutureCallExpireCheckModel.fromJson(data) as T;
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
    if (t == _is.getType<_ihrlwpqt.Campus?>()) {
      return (data != null ? _ihrlwpqt.Campus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipkgnk7u.CampusMatch?>()) {
      return (data != null ? _ipkgnk7u.CampusMatch.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ia958fxh.CampusMembership?>()) {
      return (data != null ? _ia958fxh.CampusMembership.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ik9ino7k.CampusNotification?>()) {
      return (data != null ? _ik9ino7k.CampusNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4z3vbvg.CampusRequest?>()) {
      return (data != null ? _i4z3vbvg.CampusRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ineda879.Conversation?>()) {
      return (data != null ? _ineda879.Conversation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ipq8dz52.ConversationMember?>()) {
      return (data != null ? _ipq8dz52.ConversationMember.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izwt5d2s.ConversationSummary?>()) {
      return (data != null
              ? _izwt5d2s.ConversationSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izdjffwo.DashboardSummary?>()) {
      return (data != null ? _izdjffwo.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3sicgg4.LostFoundMatchResult?>()) {
      return (data != null
              ? _i3sicgg4.LostFoundMatchResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iw7h9knc.MatchWithDetails?>()) {
      return (data != null ? _iw7h9knc.MatchWithDetails.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iaxz2s9v.OfferWithOwner?>()) {
      return (data != null ? _iaxz2s9v.OfferWithOwner.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_inor9p9m.ParsedRequest?>()) {
      return (data != null ? _inor9p9m.ParsedRequest.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ido7o3y3.PublicStudent?>()) {
      return (data != null ? _ido7o3y3.PublicStudent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i29c6cex.RealtimeEvent?>()) {
      return (data != null ? _i29c6cex.RealtimeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibocavl2.RequestWithCreator?>()) {
      return (data != null ? _ibocavl2.RequestWithCreator.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iphajc7w.ItemCondition?>()) {
      return (data != null ? _iphajc7w.ItemCondition.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie8ltt6m.LostFoundStatus?>()) {
      return (data != null ? _ie8ltt6m.LostFoundStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ixbgduwy.LostFoundType?>()) {
      return (data != null ? _ixbgduwy.LostFoundType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie8633h4.MatchStatus?>()) {
      return (data != null ? _ie8633h4.MatchStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij5x7qg1.NotificationType?>()) {
      return (data != null ? _ij5x7qg1.NotificationType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_incjdfc5.OfferStatus?>()) {
      return (data != null ? _incjdfc5.OfferStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0eg5xt1.OfferType?>()) {
      return (data != null ? _i0eg5xt1.OfferType.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_irttj75b.RequestCategory?>()) {
      return (data != null ? _irttj75b.RequestCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ib4cdeyc.RequestIntent?>()) {
      return (data != null ? _ib4cdeyc.RequestIntent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4nvmvf1.RequestStatus?>()) {
      return (data != null ? _i4nvmvf1.RequestStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic819mp4.UrgencyLevel?>()) {
      return (data != null ? _ic819mp4.UrgencyLevel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7319zdt.VerificationStatus?>()) {
      return (data != null ? _i7319zdt.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iaallok4.ExpirationFutureCallExpireCheckModel?>()) {
      return (data != null
              ? _iaallok4.ExpirationFutureCallExpireCheckModel.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijpinsq8.LostFoundPost?>()) {
      return (data != null ? _ijpinsq8.LostFoundPost.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2iisjua.MarketplaceOffer?>()) {
      return (data != null ? _i2iisjua.MarketplaceOffer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ify7mmka.Message?>()) {
      return (data != null ? _ify7mmka.Message.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iovtxv26.StudentProfile?>()) {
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
    if (t == List<_ia0rjza1.Campus>) {
      return (data as List)
              .map((e) => deserialize<_ia0rjza1.Campus>(e))
              .toList()
          as T;
    }
    if (t == List<_ic4vs8lx.LostFoundPost>) {
      return (data as List)
              .map((e) => deserialize<_ic4vs8lx.LostFoundPost>(e))
              .toList()
          as T;
    }
    if (t == List<_ig9tspzr.LostFoundMatchResult>) {
      return (data as List)
              .map((e) => deserialize<_ig9tspzr.LostFoundMatchResult>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _is.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_itovy0wn.OfferWithOwner>) {
      return (data as List)
              .map((e) => deserialize<_itovy0wn.OfferWithOwner>(e))
              .toList()
          as T;
    }
    if (t == List<_indn21mv.MatchWithDetails>) {
      return (data as List)
              .map((e) => deserialize<_indn21mv.MatchWithDetails>(e))
              .toList()
          as T;
    }
    if (t == List<_izn8adm3.ConversationSummary>) {
      return (data as List)
              .map((e) => deserialize<_izn8adm3.ConversationSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ihl9i90t.Message>) {
      return (data as List)
              .map((e) => deserialize<_ihl9i90t.Message>(e))
              .toList()
          as T;
    }
    if (t == List<_iknwu1q1.CampusNotification>) {
      return (data as List)
              .map((e) => deserialize<_iknwu1q1.CampusNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_iyuf17aj.PublicStudent>) {
      return (data as List)
              .map((e) => deserialize<_iyuf17aj.PublicStudent>(e))
              .toList()
          as T;
    }
    if (t == List<_ipb5x3x0.RequestWithCreator>) {
      return (data as List)
              .map((e) => deserialize<_ipb5x3x0.RequestWithCreator>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
      _iaallok4.ExpirationFutureCallExpireCheckModel =>
        'ExpirationFutureCallExpireCheckModel',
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
      case _iaallok4.ExpirationFutureCallExpireCheckModel():
        return 'ExpirationFutureCallExpireCheckModel';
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
    if (dataClassName == 'ExpirationFutureCallExpireCheckModel') {
      return deserialize<_iaallok4.ExpirationFutureCallExpireCheckModel>(
        data['data'],
      );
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('campuson', this);
    _iacs.Protocol().registerHostProtocol('campuson', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ihrlwpqt.Campus:
        return _ihrlwpqt.Campus.t;
      case _ipkgnk7u.CampusMatch:
        return _ipkgnk7u.CampusMatch.t;
      case _ia958fxh.CampusMembership:
        return _ia958fxh.CampusMembership.t;
      case _ik9ino7k.CampusNotification:
        return _ik9ino7k.CampusNotification.t;
      case _i4z3vbvg.CampusRequest:
        return _i4z3vbvg.CampusRequest.t;
      case _ineda879.Conversation:
        return _ineda879.Conversation.t;
      case _ipq8dz52.ConversationMember:
        return _ipq8dz52.ConversationMember.t;
      case _ijpinsq8.LostFoundPost:
        return _ijpinsq8.LostFoundPost.t;
      case _i2iisjua.MarketplaceOffer:
        return _i2iisjua.MarketplaceOffer.t;
      case _ify7mmka.Message:
        return _ify7mmka.Message.t;
      case _iovtxv26.StudentProfile:
        return _iovtxv26.StudentProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
