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

/// A student profile linked to an authenticated Serverpod user.
abstract class StudentProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudentProfile._({
    this.id,
    required this.authUserId,
    this.campusId,
    required this.email,
    required this.name,
    required this.department,
    required this.year,
    this.bio,
    this.avatarUrl,
    int? completedExchanges,
    bool? isDemoAccount,
    required this.createdAt,
    required this.updatedAt,
  }) : completedExchanges = completedExchanges ?? 0,
       isDemoAccount = isDemoAccount ?? false;

  factory StudentProfile({
    int? id,
    required String authUserId,
    int? campusId,
    required String email,
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
    int? completedExchanges,
    bool? isDemoAccount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StudentProfileImpl;

  factory StudentProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: jsonSerialization['authUserId'] as String,
      campusId: jsonSerialization['campusId'] as int?,
      email: jsonSerialization['email'] as String,
      name: jsonSerialization['name'] as String,
      department: jsonSerialization['department'] as String,
      year: jsonSerialization['year'] as int,
      bio: jsonSerialization['bio'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      completedExchanges: jsonSerialization['completedExchanges'] as int?,
      isDemoAccount: jsonSerialization['isDemoAccount'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoAccount']),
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

  String authUserId;

  int? campusId;

  String email;

  String name;

  String department;

  int year;

  String? bio;

  String? avatarUrl;

  int completedExchanges;

  bool isDemoAccount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudentProfile copyWith({
    int? id,
    String? authUserId,
    int? campusId,
    String? email,
    String? name,
    String? department,
    int? year,
    String? bio,
    String? avatarUrl,
    int? completedExchanges,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (campusId != null) 'campusId': campusId,
      'email': email,
      'name': name,
      'department': department,
      'year': year,
      if (bio != null) 'bio': bio,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'completedExchanges': completedExchanges,
      'isDemoAccount': isDemoAccount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId,
      if (campusId != null) 'campusId': campusId,
      'email': email,
      'name': name,
      'department': department,
      'year': year,
      if (bio != null) 'bio': bio,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'completedExchanges': completedExchanges,
      'isDemoAccount': isDemoAccount,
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

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    required String authUserId,
    int? campusId,
    required String email,
    required String name,
    required String department,
    required int year,
    String? bio,
    String? avatarUrl,
    int? completedExchanges,
    bool? isDemoAccount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         campusId: campusId,
         email: email,
         name: name,
         department: department,
         year: year,
         bio: bio,
         avatarUrl: avatarUrl,
         completedExchanges: completedExchanges,
         isDemoAccount: isDemoAccount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudentProfile copyWith({
    Object? id = _Undefined,
    String? authUserId,
    Object? campusId = _Undefined,
    String? email,
    String? name,
    String? department,
    int? year,
    Object? bio = _Undefined,
    Object? avatarUrl = _Undefined,
    int? completedExchanges,
    bool? isDemoAccount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return StudentProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      campusId: campusId is int? ? campusId : this.campusId,
      email: email ?? this.email,
      name: name ?? this.name,
      department: department ?? this.department,
      year: year ?? this.year,
      bio: bio is String? ? bio : this.bio,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      completedExchanges: completedExchanges ?? this.completedExchanges,
      isDemoAccount: isDemoAccount ?? this.isDemoAccount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
