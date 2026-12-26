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
import 'package:campuson_server/src/generated/protocol.dart' as _iffq5tiv;
import 'package:serverpod/serverpod.dart' as _is;
import '../dtos/public_student.dart' as _ifmtd21k;
import '../marketplace_offer.dart' as _id8rpb8c;

/// Marketplace offer paired with owner info.
abstract class OfferWithOwner
    implements _is.SerializableModel, _is.ProtocolSerialization {
  OfferWithOwner._({
    required this.offer,
    required this.owner,
  });

  factory OfferWithOwner({
    required _id8rpb8c.MarketplaceOffer offer,
    required _ifmtd21k.PublicStudent owner,
  }) = _OfferWithOwnerImpl;

  factory OfferWithOwner.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfferWithOwner(
      offer: _iffq5tiv.Protocol().deserialize<_id8rpb8c.MarketplaceOffer>(
        jsonSerialization['offer'],
      ),
      owner: _iffq5tiv.Protocol().deserialize<_ifmtd21k.PublicStudent>(
        jsonSerialization['owner'],
      ),
    );
  }

  _id8rpb8c.MarketplaceOffer offer;

  _ifmtd21k.PublicStudent owner;

  /// Returns a shallow copy of this [OfferWithOwner]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OfferWithOwner copyWith({
    _id8rpb8c.MarketplaceOffer? offer,
    _ifmtd21k.PublicStudent? owner,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfferWithOwner',
      'offer': offer.toJson(),
      'owner': owner.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfferWithOwner',
      'offer': offer.toJsonForProtocol(),
      'owner': owner.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _OfferWithOwnerImpl extends OfferWithOwner {
  _OfferWithOwnerImpl({
    required _id8rpb8c.MarketplaceOffer offer,
    required _ifmtd21k.PublicStudent owner,
  }) : super._(
         offer: offer,
         owner: owner,
       );

  /// Returns a shallow copy of this [OfferWithOwner]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OfferWithOwner copyWith({
    _id8rpb8c.MarketplaceOffer? offer,
    _ifmtd21k.PublicStudent? owner,
  }) {
    return OfferWithOwner(
      offer: offer ?? this.offer.copyWith(),
      owner: owner ?? this.owner.copyWith(),
    );
  }
}
