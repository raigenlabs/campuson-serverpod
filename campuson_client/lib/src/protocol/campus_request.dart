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
import 'package:campuson_client/src/protocol/protocol.dart' as _i0pp0d7u;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums/request_category.dart' as _irttj75b;
import 'enums/request_intent.dart' as _ib4cdeyc;
import 'enums/request_status.dart' as _i4nvmvf1;
import 'enums/urgency_level.dart' as _ic819mp4;

/// A time-sensitive Flash Request posted by a verified student.
abstract class CampusRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusRequest._({
    this.id,
    required this.campusId,
    required this.creatorId,
    required this.title,
    required this.description,
    required this.category,
    required this.intent,
    required this.itemKeywords,
    required this.location,
    required this.urgency,
    required this.requiredBy,
    this.returnBy,
    required this.expiresAt,
    this.imageUrl,
    required this.status,
    this.acceptedMatchId,
    bool? isSeeded,
    required this.createdAt,
    required this.updatedAt,
  }) : isSeeded = isSeeded ?? false;

  factory CampusRequest({
    int? id,
    required int campusId,
    required int creatorId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _ib4cdeyc.RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required _ic819mp4.UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    required DateTime expiresAt,
    String? imageUrl,
    required _i4nvmvf1.RequestStatus status,
    int? acceptedMatchId,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CampusRequestImpl;

  factory CampusRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusRequest(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      creatorId: jsonSerialization['creatorId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _irttj75b.RequestCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      intent: _ib4cdeyc.RequestIntent.fromJson(
        (jsonSerialization['intent'] as String),
      ),
      itemKeywords: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['itemKeywords'],
      ),
      location: jsonSerialization['location'] as String,
      urgency: _ic819mp4.UrgencyLevel.fromJson(
        (jsonSerialization['urgency'] as String),
      ),
      requiredBy: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['requiredBy'],
      ),
      returnBy: jsonSerialization['returnBy'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['returnBy']),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _i4nvmvf1.RequestStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      acceptedMatchId: jsonSerialization['acceptedMatchId'] as int?,
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int campusId;

  int creatorId;

  String title;

  String description;

  _irttj75b.RequestCategory category;

  _ib4cdeyc.RequestIntent intent;

  List<String> itemKeywords;

  String location;

  _ic819mp4.UrgencyLevel urgency;

  DateTime requiredBy;

  DateTime? returnBy;

  DateTime expiresAt;

  String? imageUrl;

  _i4nvmvf1.RequestStatus status;

  int? acceptedMatchId;

  bool isSeeded;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CampusRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusRequest copyWith({
    int? id,
    int? campusId,
    int? creatorId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _ib4cdeyc.RequestIntent? intent,
    List<String>? itemKeywords,
    String? location,
    _ic819mp4.UrgencyLevel? urgency,
    DateTime? requiredBy,
    DateTime? returnBy = const _isc.$UndefinedDateTime(),
    DateTime? expiresAt,
    String? imageUrl,
    _i4nvmvf1.RequestStatus? status,
    int? acceptedMatchId,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusRequest',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      'location': location,
      'urgency': urgency.toJson(),
      'requiredBy': requiredBy.toJson(),
      if (returnBy != null) 'returnBy': returnBy?.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (acceptedMatchId != null) 'acceptedMatchId': acceptedMatchId,
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusRequest',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'intent': intent.toJson(),
      'itemKeywords': itemKeywords.toJson(),
      'location': location,
      'urgency': urgency.toJson(),
      'requiredBy': requiredBy.toJson(),
      if (returnBy != null) 'returnBy': returnBy?.toJson(),
      'expiresAt': expiresAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      if (acceptedMatchId != null) 'acceptedMatchId': acceptedMatchId,
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusRequestImpl extends CampusRequest {
  _CampusRequestImpl({
    int? id,
    required int campusId,
    required int creatorId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _ib4cdeyc.RequestIntent intent,
    required List<String> itemKeywords,
    required String location,
    required _ic819mp4.UrgencyLevel urgency,
    required DateTime requiredBy,
    DateTime? returnBy,
    required DateTime expiresAt,
    String? imageUrl,
    required _i4nvmvf1.RequestStatus status,
    int? acceptedMatchId,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         creatorId: creatorId,
         title: title,
         description: description,
         category: category,
         intent: intent,
         itemKeywords: itemKeywords,
         location: location,
         urgency: urgency,
         requiredBy: requiredBy,
         returnBy: returnBy,
         expiresAt: expiresAt,
         imageUrl: imageUrl,
         status: status,
         acceptedMatchId: acceptedMatchId,
         isSeeded: isSeeded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CampusRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusRequest copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? creatorId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _ib4cdeyc.RequestIntent? intent,
    List<String>? itemKeywords,
    String? location,
    _ic819mp4.UrgencyLevel? urgency,
    DateTime? requiredBy,
    DateTime? returnBy = const _isc.$UndefinedDateTime(),
    DateTime? expiresAt,
    Object? imageUrl = _Undefined,
    _i4nvmvf1.RequestStatus? status,
    Object? acceptedMatchId = _Undefined,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CampusRequest(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      creatorId: creatorId ?? this.creatorId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      intent: intent ?? this.intent,
      itemKeywords: itemKeywords ?? this.itemKeywords.map((e0) => e0).toList(),
      location: location ?? this.location,
      urgency: urgency ?? this.urgency,
      requiredBy: requiredBy ?? this.requiredBy,
      returnBy: returnBy is _isc.UndefinedSentinel ? this.returnBy : returnBy,
      expiresAt: expiresAt ?? this.expiresAt,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      acceptedMatchId: acceptedMatchId is int?
          ? acceptedMatchId
          : this.acceptedMatchId,
      isSeeded: isSeeded ?? this.isSeeded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
