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
import '../conversation.dart' as _ir1nywc2;
import '../dtos/public_student.dart' as _ifmtd21k;

/// Conversation list item with other participant and unread count.
abstract class ConversationSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ConversationSummary._({
    required this.conversation,
    required this.otherStudent,
    required this.unreadCount,
  });

  factory ConversationSummary({
    required _ir1nywc2.Conversation conversation,
    required _ifmtd21k.PublicStudent otherStudent,
    required int unreadCount,
  }) = _ConversationSummaryImpl;

  factory ConversationSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConversationSummary(
      conversation: _i0pp0d7u.Protocol().deserialize<_ir1nywc2.Conversation>(
        jsonSerialization['conversation'],
      ),
      otherStudent: _i0pp0d7u.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['otherStudent'],
      ),
      unreadCount: jsonSerialization['unreadCount'] as int,
    );
  }

  _ir1nywc2.Conversation conversation;

  _ifmtd21k.PublicStudent otherStudent;

  int unreadCount;

  /// Returns a shallow copy of this [ConversationSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ConversationSummary copyWith({
    _ir1nywc2.Conversation? conversation,
    _ifmtd21k.PublicStudent? otherStudent,
    int? unreadCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ConversationSummary',
      'conversation': conversation.toJson(),
      'otherStudent': otherStudent.toJson(),
      'unreadCount': unreadCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ConversationSummary',
      'conversation': conversation.toJsonForProtocol(),
      'otherStudent': otherStudent.toJsonForProtocol(),
      'unreadCount': unreadCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ConversationSummaryImpl extends ConversationSummary {
  _ConversationSummaryImpl({
    required _ir1nywc2.Conversation conversation,
    required _ifmtd21k.PublicStudent otherStudent,
    required int unreadCount,
  }) : super._(
         conversation: conversation,
         otherStudent: otherStudent,
         unreadCount: unreadCount,
       );

  /// Returns a shallow copy of this [ConversationSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ConversationSummary copyWith({
    _ir1nywc2.Conversation? conversation,
    _ifmtd21k.PublicStudent? otherStudent,
    int? unreadCount,
  }) {
    return ConversationSummary(
      conversation: conversation ?? this.conversation.copyWith(),
      otherStudent: otherStudent ?? this.otherStudent.copyWith(),
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }
}
