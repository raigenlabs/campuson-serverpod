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
import 'enums/match_status.dart' as _ie8633h4;

/// A Smart Campus Match linking a CampusRequest to an eligible MarketplaceOffer.
abstract class CampusMatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CampusMatch._({
    this.id,
    required this.campusId,
    required this.requestId,
    required this.offerId,
    required this.offerOwnerId,
    required this.requesterId,
    required this.score,
    required this.matchReasons,
    required this.status,
    this.conversationId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CampusMatch({
    int? id,
    required int campusId,
    required int requestId,
    required int offerId,
    required int offerOwnerId,
    required int requesterId,
    required double score,
    required List<String> matchReasons,
    required _ie8633h4.MatchStatus status,
    int? conversationId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CampusMatchImpl;

  factory CampusMatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusMatch(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      requestId: jsonSerialization['requestId'] as int,
      offerId: jsonSerialization['offerId'] as int,
      offerOwnerId: jsonSerialization['offerOwnerId'] as int,
      requesterId: jsonSerialization['requesterId'] as int,
      score: (jsonSerialization['score'] as num).toDouble(),
      matchReasons: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['matchReasons'],
      ),
      status: _ie8633h4.MatchStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      conversationId: jsonSerialization['conversationId'] as int?,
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

  int requestId;

  int offerId;

  int offerOwnerId;

  int requesterId;

  double score;

  List<String> matchReasons;

  _ie8633h4.MatchStatus status;

  int? conversationId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CampusMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CampusMatch copyWith({
    int? id,
    int? campusId,
    int? requestId,
    int? offerId,
    int? offerOwnerId,
    int? requesterId,
    double? score,
    List<String>? matchReasons,
    _ie8633h4.MatchStatus? status,
    int? conversationId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusMatch',
      if (id != null) 'id': id,
      'campusId': campusId,
      'requestId': requestId,
      'offerId': offerId,
      'offerOwnerId': offerOwnerId,
      'requesterId': requesterId,
      'score': score,
      'matchReasons': matchReasons.toJson(),
      'status': status.toJson(),
      if (conversationId != null) 'conversationId': conversationId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusMatch',
      if (id != null) 'id': id,
      'campusId': campusId,
      'requestId': requestId,
      'offerId': offerId,
      'offerOwnerId': offerOwnerId,
      'requesterId': requesterId,
      'score': score,
      'matchReasons': matchReasons.toJson(),
      'status': status.toJson(),
      if (conversationId != null) 'conversationId': conversationId,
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

class _CampusMatchImpl extends CampusMatch {
  _CampusMatchImpl({
    int? id,
    required int campusId,
    required int requestId,
    required int offerId,
    required int offerOwnerId,
    required int requesterId,
    required double score,
    required List<String> matchReasons,
    required _ie8633h4.MatchStatus status,
    int? conversationId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         requestId: requestId,
         offerId: offerId,
         offerOwnerId: offerOwnerId,
         requesterId: requesterId,
         score: score,
         matchReasons: matchReasons,
         status: status,
         conversationId: conversationId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CampusMatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CampusMatch copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? requestId,
    int? offerId,
    int? offerOwnerId,
    int? requesterId,
    double? score,
    List<String>? matchReasons,
    _ie8633h4.MatchStatus? status,
    Object? conversationId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CampusMatch(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      requestId: requestId ?? this.requestId,
      offerId: offerId ?? this.offerId,
      offerOwnerId: offerOwnerId ?? this.offerOwnerId,
      requesterId: requesterId ?? this.requesterId,
      score: score ?? this.score,
      matchReasons: matchReasons ?? this.matchReasons.map((e0) => e0).toList(),
      status: status ?? this.status,
      conversationId: conversationId is int?
          ? conversationId
          : this.conversationId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
