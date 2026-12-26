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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'enums/notification_type.dart' as _ij5x7qg1;

/// Persistent in-app notification for a student.
abstract class CampusNotification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusNotification._({
    this.id,
    required this.recipientId,
    required this.campusId,
    required this.type,
    required this.title,
    required this.body,
    required this.relatedEntityType,
    required this.relatedEntityId,
    bool? isRead,
    required this.createdAt,
  }) : isRead = isRead ?? false;

  factory CampusNotification({
    int? id,
    required int recipientId,
    required int campusId,
    required _ij5x7qg1.NotificationType type,
    required String title,
    required String body,
    required String relatedEntityType,
    required int relatedEntityId,
    bool? isRead,
    required DateTime createdAt,
  }) = _CampusNotificationImpl;

  factory CampusNotification.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusNotification(
      id: jsonSerialization['id'] as int?,
      recipientId: jsonSerialization['recipientId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      type: _ij5x7qg1.NotificationType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      relatedEntityType: jsonSerialization['relatedEntityType'] as String,
      relatedEntityId: jsonSerialization['relatedEntityId'] as int,
      isRead: jsonSerialization['isRead'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int recipientId;

  int campusId;

  _ij5x7qg1.NotificationType type;

  String title;

  String body;

  String relatedEntityType;

  int relatedEntityId;

  bool isRead;

  DateTime createdAt;

  /// Returns a shallow copy of this [CampusNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusNotification copyWith({
    int? id,
    int? recipientId,
    int? campusId,
    _ij5x7qg1.NotificationType? type,
    String? title,
    String? body,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusNotification',
      if (id != null) 'id': id,
      'recipientId': recipientId,
      'campusId': campusId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      'relatedEntityType': relatedEntityType,
      'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusNotification',
      if (id != null) 'id': id,
      'recipientId': recipientId,
      'campusId': campusId,
      'type': type.toJson(),
      'title': title,
      'body': body,
      'relatedEntityType': relatedEntityType,
      'relatedEntityId': relatedEntityId,
      'isRead': isRead,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusNotificationImpl extends CampusNotification {
  _CampusNotificationImpl({
    int? id,
    required int recipientId,
    required int campusId,
    required _ij5x7qg1.NotificationType type,
    required String title,
    required String body,
    required String relatedEntityType,
    required int relatedEntityId,
    bool? isRead,
    required DateTime createdAt,
  }) : super._(
         id: id,
         recipientId: recipientId,
         campusId: campusId,
         type: type,
         title: title,
         body: body,
         relatedEntityType: relatedEntityType,
         relatedEntityId: relatedEntityId,
         isRead: isRead,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CampusNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusNotification copyWith({
    Object? id = _Undefined,
    int? recipientId,
    int? campusId,
    _ij5x7qg1.NotificationType? type,
    String? title,
    String? body,
    String? relatedEntityType,
    int? relatedEntityId,
    bool? isRead,
    DateTime? createdAt,
  }) {
    return CampusNotification(
      id: id is int? ? id : this.id,
      recipientId: recipientId ?? this.recipientId,
      campusId: campusId ?? this.campusId,
      type: type ?? this.type,
      title: title ?? this.title,
      body: body ?? this.body,
      relatedEntityType: relatedEntityType ?? this.relatedEntityType,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
