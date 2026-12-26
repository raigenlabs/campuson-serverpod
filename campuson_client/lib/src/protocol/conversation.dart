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

/// A one-to-one conversation between two verified students in the same campus.
abstract class Conversation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Conversation._({
    this.id,
    required this.campusId,
    required this.participantOneId,
    required this.participantTwoId,
    this.contextType,
    this.contextEntityId,
    this.contextTitle,
    this.lastMessageText,
    required this.lastMessageAt,
    required this.createdAt,
  });

  factory Conversation({
    int? id,
    required int campusId,
    required int participantOneId,
    required int participantTwoId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
    String? lastMessageText,
    required DateTime lastMessageAt,
    required DateTime createdAt,
  }) = _ConversationImpl;

  factory Conversation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Conversation(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      participantOneId: jsonSerialization['participantOneId'] as int,
      participantTwoId: jsonSerialization['participantTwoId'] as int,
      contextType: jsonSerialization['contextType'] as String?,
      contextEntityId: jsonSerialization['contextEntityId'] as int?,
      contextTitle: jsonSerialization['contextTitle'] as String?,
      lastMessageText: jsonSerialization['lastMessageText'] as String?,
      lastMessageAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastMessageAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int campusId;

  int participantOneId;

  int participantTwoId;

  String? contextType;

  int? contextEntityId;

  String? contextTitle;

  String? lastMessageText;

  DateTime lastMessageAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Conversation copyWith({
    int? id,
    int? campusId,
    int? participantOneId,
    int? participantTwoId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
    String? lastMessageText,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Conversation',
      if (id != null) 'id': id,
      'campusId': campusId,
      'participantOneId': participantOneId,
      'participantTwoId': participantTwoId,
      if (contextType != null) 'contextType': contextType,
      if (contextEntityId != null) 'contextEntityId': contextEntityId,
      if (contextTitle != null) 'contextTitle': contextTitle,
      if (lastMessageText != null) 'lastMessageText': lastMessageText,
      'lastMessageAt': lastMessageAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Conversation',
      if (id != null) 'id': id,
      'campusId': campusId,
      'participantOneId': participantOneId,
      'participantTwoId': participantTwoId,
      if (contextType != null) 'contextType': contextType,
      if (contextEntityId != null) 'contextEntityId': contextEntityId,
      if (contextTitle != null) 'contextTitle': contextTitle,
      if (lastMessageText != null) 'lastMessageText': lastMessageText,
      'lastMessageAt': lastMessageAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConversationImpl extends Conversation {
  _ConversationImpl({
    int? id,
    required int campusId,
    required int participantOneId,
    required int participantTwoId,
    String? contextType,
    int? contextEntityId,
    String? contextTitle,
    String? lastMessageText,
    required DateTime lastMessageAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         campusId: campusId,
         participantOneId: participantOneId,
         participantTwoId: participantTwoId,
         contextType: contextType,
         contextEntityId: contextEntityId,
         contextTitle: contextTitle,
         lastMessageText: lastMessageText,
         lastMessageAt: lastMessageAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Conversation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Conversation copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? participantOneId,
    int? participantTwoId,
    Object? contextType = _Undefined,
    Object? contextEntityId = _Undefined,
    Object? contextTitle = _Undefined,
    Object? lastMessageText = _Undefined,
    DateTime? lastMessageAt,
    DateTime? createdAt,
  }) {
    return Conversation(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      participantOneId: participantOneId ?? this.participantOneId,
      participantTwoId: participantTwoId ?? this.participantTwoId,
      contextType: contextType is String? ? contextType : this.contextType,
      contextEntityId: contextEntityId is int?
          ? contextEntityId
          : this.contextEntityId,
      contextTitle: contextTitle is String? ? contextTitle : this.contextTitle,
      lastMessageText: lastMessageText is String?
          ? lastMessageText
          : this.lastMessageText,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
