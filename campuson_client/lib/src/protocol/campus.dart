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

/// A verified college or university campus community.
abstract class Campus
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Campus._({
    this.id,
    required this.name,
    required this.shortName,
    required this.city,
    required this.approvedEmailDomains,
    required this.locations,
    required this.createdAt,
  });

  factory Campus({
    int? id,
    required String name,
    required String shortName,
    required String city,
    required List<String> approvedEmailDomains,
    required List<String> locations,
    required DateTime createdAt,
  }) = _CampusImpl;

  factory Campus.fromJson(Map<String, dynamic> jsonSerialization) {
    return Campus(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      shortName: jsonSerialization['shortName'] as String,
      city: jsonSerialization['city'] as String,
      approvedEmailDomains: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['approvedEmailDomains'],
      ),
      locations: _i0pp0d7u.Protocol().deserialize<List<String>>(
        jsonSerialization['locations'],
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

  String name;

  String shortName;

  String city;

  List<String> approvedEmailDomains;

  List<String> locations;

  DateTime createdAt;

  /// Returns a shallow copy of this [Campus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Campus copyWith({
    int? id,
    String? name,
    String? shortName,
    String? city,
    List<String>? approvedEmailDomains,
    List<String>? locations,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Campus',
      if (id != null) 'id': id,
      'name': name,
      'shortName': shortName,
      'city': city,
      'approvedEmailDomains': approvedEmailDomains.toJson(),
      'locations': locations.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Campus',
      if (id != null) 'id': id,
      'name': name,
      'shortName': shortName,
      'city': city,
      'approvedEmailDomains': approvedEmailDomains.toJson(),
      'locations': locations.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusImpl extends Campus {
  _CampusImpl({
    int? id,
    required String name,
    required String shortName,
    required String city,
    required List<String> approvedEmailDomains,
    required List<String> locations,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         shortName: shortName,
         city: city,
         approvedEmailDomains: approvedEmailDomains,
         locations: locations,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Campus]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Campus copyWith({
    Object? id = _Undefined,
    String? name,
    String? shortName,
    String? city,
    List<String>? approvedEmailDomains,
    List<String>? locations,
    DateTime? createdAt,
  }) {
    return Campus(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      city: city ?? this.city,
      approvedEmailDomains:
          approvedEmailDomains ??
          this.approvedEmailDomains.map((e0) => e0).toList(),
      locations: locations ?? this.locations.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
