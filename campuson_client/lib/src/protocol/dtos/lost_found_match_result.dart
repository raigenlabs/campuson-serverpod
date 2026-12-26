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
import '../dtos/public_student.dart' as _ifmtd21k;
import '../lost_found_post.dart' as _ixzwpiwx;

/// Lost & Found match candidate.
abstract class LostFoundMatchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LostFoundMatchResult._({
    required this.post,
    required this.creator,
    required this.score,
    required this.reasons,
  });

  factory LostFoundMatchResult({
    required _ixzwpiwx.LostFoundPost post,
    required _ifmtd21k.PublicStudent creator,
    required double score,
    required List<String> reasons,
  }) = _LostFoundMatchResultImpl;

  factory LostFoundMatchResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return LostFoundMatchResult(
      post: _i0pp0d7u.Protocol().deserialize<_ixzwpiwx.LostFoundPost>(
        jsonSerialization['post'],
      ),
      creator: _i0pp0d7u.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['creator'],
      ),
      score: (jsonSerialization['score'] as num).toDouble(),
      reasons: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['reasons'],
      ),
    );
  }

  _ixzwpiwx.LostFoundPost post;

  _ifmtd21k.PublicStudent creator;

  double score;

  List<String> reasons;

  /// Returns a shallow copy of this [LostFoundMatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LostFoundMatchResult copyWith({
    _ixzwpiwx.LostFoundPost? post,
    _ifmtd21k.PublicStudent? creator,
    double? score,
    List<String>? reasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LostFoundMatchResult',
      'post': post.toJson(),
      'creator': creator.toJson(),
      'score': score,
      'reasons': reasons.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LostFoundMatchResult',
      'post': post.toJsonForProtocol(),
      'creator': creator.toJsonForProtocol(),
      'score': score,
      'reasons': reasons.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LostFoundMatchResultImpl extends LostFoundMatchResult {
  _LostFoundMatchResultImpl({
    required _ixzwpiwx.LostFoundPost post,
    required _ifmtd21k.PublicStudent creator,
    required double score,
    required List<String> reasons,
  }) : super._(
         post: post,
         creator: creator,
         score: score,
         reasons: reasons,
       );

  /// Returns a shallow copy of this [LostFoundMatchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LostFoundMatchResult copyWith({
    _ixzwpiwx.LostFoundPost? post,
    _ifmtd21k.PublicStudent? creator,
    double? score,
    List<String>? reasons,
  }) {
    return LostFoundMatchResult(
      post: post ?? this.post.copyWith(),
      creator: creator ?? this.creator.copyWith(),
      score: score ?? this.score,
      reasons: reasons ?? this.reasons.map((e0) => e0).toList(),
    );
  }
}
