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
import 'enums/lost_found_status.dart' as _ie8ltt6m;
import 'enums/lost_found_type.dart' as _ixbgduwy;

/// A Lost & Found post within a campus.
abstract class LostFoundPost
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LostFoundPost._({
    this.id,
    required this.campusId,
    required this.creatorId,
    required this.type,
    required this.title,
    required this.description,
    required this.location,
    required this.occurredAt,
    required this.keywords,
    this.imageUrl,
    required this.status,
    bool? isSeeded,
    required this.createdAt,
    required this.updatedAt,
  }) : isSeeded = isSeeded ?? false;

  factory LostFoundPost({
    int? id,
    required int campusId,
    required int creatorId,
    required _ixbgduwy.LostFoundType type,
    required String title,
    required String description,
    required String location,
    required DateTime occurredAt,
    required List<String> keywords,
    String? imageUrl,
    required _ie8ltt6m.LostFoundStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LostFoundPostImpl;

  factory LostFoundPost.fromJson(Map<String, dynamic> jsonSerialization) {
    return LostFoundPost(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      creatorId: jsonSerialization['creatorId'] as int,
      type: _ixbgduwy.LostFoundType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      location: jsonSerialization['location'] as String,
      occurredAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['occurredAt'],
      ),
      keywords: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _ie8ltt6m.LostFoundStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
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

  _ixbgduwy.LostFoundType type;

  String title;

  String description;

  String location;

  DateTime occurredAt;

  List<String> keywords;

  String? imageUrl;

  _ie8ltt6m.LostFoundStatus status;

  bool isSeeded;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LostFoundPost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LostFoundPost copyWith({
    int? id,
    int? campusId,
    int? creatorId,
    _ixbgduwy.LostFoundType? type,
    String? title,
    String? description,
    String? location,
    DateTime? occurredAt,
    List<String>? keywords,
    String? imageUrl,
    _ie8ltt6m.LostFoundStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LostFoundPost',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'type': type.toJson(),
      'title': title,
      'description': description,
      'location': location,
      'occurredAt': occurredAt.toJson(),
      'keywords': keywords.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
      'isSeeded': isSeeded,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LostFoundPost',
      if (id != null) 'id': id,
      'campusId': campusId,
      'creatorId': creatorId,
      'type': type.toJson(),
      'title': title,
      'description': description,
      'location': location,
      'occurredAt': occurredAt.toJson(),
      'keywords': keywords.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'status': status.toJson(),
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

class _LostFoundPostImpl extends LostFoundPost {
  _LostFoundPostImpl({
    int? id,
    required int campusId,
    required int creatorId,
    required _ixbgduwy.LostFoundType type,
    required String title,
    required String description,
    required String location,
    required DateTime occurredAt,
    required List<String> keywords,
    String? imageUrl,
    required _ie8ltt6m.LostFoundStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         creatorId: creatorId,
         type: type,
         title: title,
         description: description,
         location: location,
         occurredAt: occurredAt,
         keywords: keywords,
         imageUrl: imageUrl,
         status: status,
         isSeeded: isSeeded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LostFoundPost]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LostFoundPost copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? creatorId,
    _ixbgduwy.LostFoundType? type,
    String? title,
    String? description,
    String? location,
    DateTime? occurredAt,
    List<String>? keywords,
    Object? imageUrl = _Undefined,
    _ie8ltt6m.LostFoundStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LostFoundPost(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      creatorId: creatorId ?? this.creatorId,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      occurredAt: occurredAt ?? this.occurredAt,
      keywords: keywords ?? this.keywords.map((e0) => e0).toList(),
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      isSeeded: isSeeded ?? this.isSeeded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
