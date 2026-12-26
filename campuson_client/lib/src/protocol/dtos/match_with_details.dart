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
import '../campus_match.dart' as _if3inyp3;
import '../campus_request.dart' as _ihoomr4p;
import '../dtos/public_student.dart' as _ifmtd21k;
import '../marketplace_offer.dart' as _id8rpb8c;

/// Smart match enriched with request, offer, and student details.
abstract class MatchWithDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchWithDetails._({
    required this.match,
    required this.request,
    required this.offer,
    required this.requester,
    required this.offerOwner,
  });

  factory MatchWithDetails({
    required _if3inyp3.CampusMatch match,
    required _ihoomr4p.CampusRequest request,
    required _id8rpb8c.MarketplaceOffer offer,
    required _ifmtd21k.PublicStudent requester,
    required _ifmtd21k.PublicStudent offerOwner,
  }) = _MatchWithDetailsImpl;

  factory MatchWithDetails.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchWithDetails(
      match: _i0pp0d7u.Protocol().deserialize<_if3inyp3.CampusMatch>(
        jsonSerialization['match'],
      ),
      request: _i0pp0d7u.Protocol().deserialize<_ihoomr4p.CampusRequest>(
        jsonSerialization['request'],
      ),
      offer: _i0pp0d7u.Protocol().deserialize<_id8rpb8c.MarketplaceOffer>(
        jsonSerialization['offer'],
      ),
      requester: _i0pp0d7u.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['requester'],
      ),
      offerOwner: _i0pp0d7u.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['offerOwner'],
      ),
    );
  }

  _if3inyp3.CampusMatch match;

  _ihoomr4p.CampusRequest request;

  _id8rpb8c.MarketplaceOffer offer;

  _ifmtd21k.PublicStudent requester;

  _ifmtd21k.PublicStudent offerOwner;

  /// Returns a shallow copy of this [MatchWithDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchWithDetails copyWith({
    _if3inyp3.CampusMatch? match,
    _ihoomr4p.CampusRequest? request,
    _id8rpb8c.MarketplaceOffer? offer,
    _ifmtd21k.PublicStudent? requester,
    _ifmtd21k.PublicStudent? offerOwner,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchWithDetails',
      'match': match.toJson(),
      'request': request.toJson(),
      'offer': offer.toJson(),
      'requester': requester.toJson(),
      'offerOwner': offerOwner.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchWithDetails',
      'match': match.toJsonForProtocol(),
      'request': request.toJsonForProtocol(),
      'offer': offer.toJsonForProtocol(),
      'requester': requester.toJsonForProtocol(),
      'offerOwner': offerOwner.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchWithDetailsImpl extends MatchWithDetails {
  _MatchWithDetailsImpl({
    required _if3inyp3.CampusMatch match,
    required _ihoomr4p.CampusRequest request,
    required _id8rpb8c.MarketplaceOffer offer,
    required _ifmtd21k.PublicStudent requester,
    required _ifmtd21k.PublicStudent offerOwner,
  }) : super._(
         match: match,
         request: request,
         offer: offer,
         requester: requester,
         offerOwner: offerOwner,
       );

  /// Returns a shallow copy of this [MatchWithDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchWithDetails copyWith({
    _if3inyp3.CampusMatch? match,
    _ihoomr4p.CampusRequest? request,
    _id8rpb8c.MarketplaceOffer? offer,
    _ifmtd21k.PublicStudent? requester,
    _ifmtd21k.PublicStudent? offerOwner,
  }) {
    return MatchWithDetails(
      match: match ?? this.match.copyWith(),
      request: request ?? this.request.copyWith(),
      offer: offer ?? this.offer.copyWith(),
      requester: requester ?? this.requester.copyWith(),
      offerOwner: offerOwner ?? this.offerOwner.copyWith(),
    );
  }
}
