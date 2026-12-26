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
import 'enums/item_condition.dart' as _iphajc7w;
import 'enums/offer_status.dart' as _incjdfc5;
import 'enums/offer_type.dart' as _i0eg5xt1;
import 'enums/request_category.dart' as _irttj75b;

/// A marketplace listing or lendable resource offered by a student.
abstract class MarketplaceOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MarketplaceOffer._({
    this.id,
    required this.campusId,
    required this.ownerId,
    required this.title,
    required this.description,
    required this.category,
    required this.offerType,
    this.price,
    required this.condition,
    required this.location,
    required this.keywords,
    required this.availableFrom,
    this.availableUntil,
    this.imageUrl,
    required this.status,
    bool? isSeeded,
    required this.createdAt,
    required this.updatedAt,
  }) : isSeeded = isSeeded ?? false;

  factory MarketplaceOffer({
    int? id,
    required int campusId,
    required int ownerId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _i0eg5xt1.OfferType offerType,
    double? price,
    required _iphajc7w.ItemCondition condition,
    required String location,
    required List<String> keywords,
    required DateTime availableFrom,
    DateTime? availableUntil,
    String? imageUrl,
    required _incjdfc5.OfferStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MarketplaceOfferImpl;

  factory MarketplaceOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return MarketplaceOffer(
      id: jsonSerialization['id'] as int?,
      campusId: jsonSerialization['campusId'] as int,
      ownerId: jsonSerialization['ownerId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _irttj75b.RequestCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      offerType: _i0eg5xt1.OfferType.fromJson(
        (jsonSerialization['offerType'] as String),
      ),
      price: (jsonSerialization['price'] as num?)?.toDouble(),
      condition: _iphajc7w.ItemCondition.fromJson(
        (jsonSerialization['condition'] as String),
      ),
      location: jsonSerialization['location'] as String,
      keywords: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
      availableFrom: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['availableFrom'],
      ),
      availableUntil: jsonSerialization['availableUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['availableUntil'],
            ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _incjdfc5.OfferStatus.fromJson(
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

  int ownerId;

  String title;

  String description;

  _irttj75b.RequestCategory category;

  _i0eg5xt1.OfferType offerType;

  double? price;

  _iphajc7w.ItemCondition condition;

  String location;

  List<String> keywords;

  DateTime availableFrom;

  DateTime? availableUntil;

  String? imageUrl;

  _incjdfc5.OfferStatus status;

  bool isSeeded;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MarketplaceOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MarketplaceOffer copyWith({
    int? id,
    int? campusId,
    int? ownerId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _i0eg5xt1.OfferType? offerType,
    double? price,
    _iphajc7w.ItemCondition? condition,
    String? location,
    List<String>? keywords,
    DateTime? availableFrom,
    DateTime? availableUntil = const _isc.$UndefinedDateTime(),
    String? imageUrl,
    _incjdfc5.OfferStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MarketplaceOffer',
      if (id != null) 'id': id,
      'campusId': campusId,
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'offerType': offerType.toJson(),
      if (price != null) 'price': price,
      'condition': condition.toJson(),
      'location': location,
      'keywords': keywords.toJson(),
      'availableFrom': availableFrom.toJson(),
      if (availableUntil != null) 'availableUntil': availableUntil?.toJson(),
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
      '__className__': 'MarketplaceOffer',
      if (id != null) 'id': id,
      'campusId': campusId,
      'ownerId': ownerId,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'offerType': offerType.toJson(),
      if (price != null) 'price': price,
      'condition': condition.toJson(),
      'location': location,
      'keywords': keywords.toJson(),
      'availableFrom': availableFrom.toJson(),
      if (availableUntil != null) 'availableUntil': availableUntil?.toJson(),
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

class _MarketplaceOfferImpl extends MarketplaceOffer {
  _MarketplaceOfferImpl({
    int? id,
    required int campusId,
    required int ownerId,
    required String title,
    required String description,
    required _irttj75b.RequestCategory category,
    required _i0eg5xt1.OfferType offerType,
    double? price,
    required _iphajc7w.ItemCondition condition,
    required String location,
    required List<String> keywords,
    required DateTime availableFrom,
    DateTime? availableUntil,
    String? imageUrl,
    required _incjdfc5.OfferStatus status,
    bool? isSeeded,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         campusId: campusId,
         ownerId: ownerId,
         title: title,
         description: description,
         category: category,
         offerType: offerType,
         price: price,
         condition: condition,
         location: location,
         keywords: keywords,
         availableFrom: availableFrom,
         availableUntil: availableUntil,
         imageUrl: imageUrl,
         status: status,
         isSeeded: isSeeded,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MarketplaceOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MarketplaceOffer copyWith({
    Object? id = _Undefined,
    int? campusId,
    int? ownerId,
    String? title,
    String? description,
    _irttj75b.RequestCategory? category,
    _i0eg5xt1.OfferType? offerType,
    Object? price = _Undefined,
    _iphajc7w.ItemCondition? condition,
    String? location,
    List<String>? keywords,
    DateTime? availableFrom,
    DateTime? availableUntil = const _isc.$UndefinedDateTime(),
    Object? imageUrl = _Undefined,
    _incjdfc5.OfferStatus? status,
    bool? isSeeded,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MarketplaceOffer(
      id: id is int? ? id : this.id,
      campusId: campusId ?? this.campusId,
      ownerId: ownerId ?? this.ownerId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      offerType: offerType ?? this.offerType,
      price: price is double? ? price : this.price,
      condition: condition ?? this.condition,
      location: location ?? this.location,
      keywords: keywords ?? this.keywords.map((e0) => e0).toList(),
      availableFrom: availableFrom ?? this.availableFrom,
      availableUntil: availableUntil is _isc.UndefinedSentinel
          ? this.availableUntil
          : availableUntil,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      status: status ?? this.status,
      isSeeded: isSeeded ?? this.isSeeded,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
