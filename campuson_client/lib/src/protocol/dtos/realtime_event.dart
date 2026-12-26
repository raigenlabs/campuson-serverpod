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

/// Real-time event broadcast over Serverpod streams.
abstract class RealtimeEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RealtimeEvent._({
    required this.eventType,
    required this.campusId,
    required this.entityId,
    required this.title,
    required this.message,
    required this.createdAt,
  });

  factory RealtimeEvent({
    required String eventType,
    required int campusId,
    required int entityId,
    required String title,
    required String message,
    required DateTime createdAt,
  }) = _RealtimeEventImpl;

  factory RealtimeEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return RealtimeEvent(
      eventType: jsonSerialization['eventType'] as String,
      campusId: jsonSerialization['campusId'] as int,
      entityId: jsonSerialization['entityId'] as int,
      title: jsonSerialization['title'] as String,
      message: jsonSerialization['message'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String eventType;

  int campusId;

  int entityId;

  String title;

  String message;

  DateTime createdAt;

  /// Returns a shallow copy of this [RealtimeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RealtimeEvent copyWith({
    String? eventType,
    int? campusId,
    int? entityId,
    String? title,
    String? message,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RealtimeEvent',
      'eventType': eventType,
      'campusId': campusId,
      'entityId': entityId,
      'title': title,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RealtimeEvent',
      'eventType': eventType,
      'campusId': campusId,
      'entityId': entityId,
      'title': title,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RealtimeEventImpl extends RealtimeEvent {
  _RealtimeEventImpl({
    required String eventType,
    required int campusId,
    required int entityId,
    required String title,
    required String message,
    required DateTime createdAt,
  }) : super._(
         eventType: eventType,
         campusId: campusId,
         entityId: entityId,
         title: title,
         message: message,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RealtimeEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RealtimeEvent copyWith({
    String? eventType,
    int? campusId,
    int? entityId,
    String? title,
    String? message,
    DateTime? createdAt,
  }) {
    return RealtimeEvent(
      eventType: eventType ?? this.eventType,
      campusId: campusId ?? this.campusId,
      entityId: entityId ?? this.entityId,
      title: title ?? this.title,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
