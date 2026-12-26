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
import '../campus_request.dart' as _ihoomr4p;
import '../dtos/public_student.dart' as _ifmtd21k;

/// Request paired with creator info and active match count.
abstract class RequestWithCreator
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RequestWithCreator._({
    required this.request,
    required this.creator,
    required this.matchCount,
  });

  factory RequestWithCreator({
    required _ihoomr4p.CampusRequest request,
    required _ifmtd21k.PublicStudent creator,
    required int matchCount,
  }) = _RequestWithCreatorImpl;

  factory RequestWithCreator.fromJson(Map<String, dynamic> jsonSerialization) {
    return RequestWithCreator(
      request: _i0pp0d7u.Protocol().deserialize<_ihoomr4p.CampusRequest>(
        jsonSerialization['request'],
      ),
      creator: _i0pp0d7u.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['creator'],
      ),
      matchCount: jsonSerialization['matchCount'] as int,
    );
  }

  _ihoomr4p.CampusRequest request;

  _ifmtd21k.PublicStudent creator;

  int matchCount;

  /// Returns a shallow copy of this [RequestWithCreator]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RequestWithCreator copyWith({
    _ihoomr4p.CampusRequest? request,
    _ifmtd21k.PublicStudent? creator,
    int? matchCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RequestWithCreator',
      'request': request.toJson(),
      'creator': creator.toJson(),
      'matchCount': matchCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RequestWithCreator',
      'request': request.toJsonForProtocol(),
      'creator': creator.toJsonForProtocol(),
      'matchCount': matchCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RequestWithCreatorImpl extends RequestWithCreator {
  _RequestWithCreatorImpl({
    required _ihoomr4p.CampusRequest request,
    required _ifmtd21k.PublicStudent creator,
    required int matchCount,
  }) : super._(
         request: request,
         creator: creator,
         matchCount: matchCount,
       );

  /// Returns a shallow copy of this [RequestWithCreator]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RequestWithCreator copyWith({
    _ihoomr4p.CampusRequest? request,
    _ifmtd21k.PublicStudent? creator,
    int? matchCount,
  }) {
    return RequestWithCreator(
      request: request ?? this.request.copyWith(),
      creator: creator ?? this.creator.copyWith(),
      matchCount: matchCount ?? this.matchCount,
    );
  }
}
