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
import '../campus.dart' as _ivp6cshr;
import '../dtos/match_with_details.dart' as _i0zilxks;
import '../dtos/offer_with_owner.dart' as _ijbego8c;
import '../dtos/request_with_creator.dart' as _iu5ldmr1;
import '../lost_found_post.dart' as _ixzwpiwx;
import '../student_profile.dart' as _iwr83r5p;

/// Home dashboard payload with real campus-scoped data.
abstract class DashboardSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummary._({
    required this.campus,
    required this.profile,
    required this.urgentRequests,
    required this.smartMatches,
    required this.marketplaceHighlights,
    required this.recentLostFound,
    required this.unreadNotificationsCount,
    required this.unreadMessagesCount,
  });

  factory DashboardSummary({
    required _ivp6cshr.Campus campus,
    required _iwr83r5p.StudentProfile profile,
    required List<_iu5ldmr1.RequestWithCreator> urgentRequests,
    required List<_i0zilxks.MatchWithDetails> smartMatches,
    required List<_ijbego8c.OfferWithOwner> marketplaceHighlights,
    required List<_ixzwpiwx.LostFoundPost> recentLostFound,
    required int unreadNotificationsCount,
    required int unreadMessagesCount,
  }) = _DashboardSummaryImpl;

  factory DashboardSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummary(
      campus: _i0pp0d7u.Protocol().deserialize<_ivp6cshr.Campus>(
        jsonSerialization['campus'],
      ),
      profile: _i0pp0d7u.Protocol().deserialize<_iwr83r5p.StudentProfile>(
        jsonSerialization['profile'],
      ),
      urgentRequests: _i0pp0d7u.Protocol()
          .deserialize<List<_iu5ldmr1.RequestWithCreator>>(
            jsonSerialization['urgentRequests'],
          ),
      smartMatches: _i0pp0d7u.Protocol()
          .deserialize<List<_i0zilxks.MatchWithDetails>>(
            jsonSerialization['smartMatches'],
          ),
      marketplaceHighlights: _i0pp0d7u.Protocol()
          .deserialize<List<_ijbego8c.OfferWithOwner>>(
            jsonSerialization['marketplaceHighlights'],
          ),
      recentLostFound: _i0pp0d7u.Protocol()
          .deserialize<List<_ixzwpiwx.LostFoundPost>>(
            jsonSerialization['recentLostFound'],
          ),
      unreadNotificationsCount:
          jsonSerialization['unreadNotificationsCount'] as int,
      unreadMessagesCount: jsonSerialization['unreadMessagesCount'] as int,
    );
  }

  _ivp6cshr.Campus campus;

  _iwr83r5p.StudentProfile profile;

  List<_iu5ldmr1.RequestWithCreator> urgentRequests;

  List<_i0zilxks.MatchWithDetails> smartMatches;

  List<_ijbego8c.OfferWithOwner> marketplaceHighlights;

  List<_ixzwpiwx.LostFoundPost> recentLostFound;

  int unreadNotificationsCount;

  int unreadMessagesCount;

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummary copyWith({
    _ivp6cshr.Campus? campus,
    _iwr83r5p.StudentProfile? profile,
    List<_iu5ldmr1.RequestWithCreator>? urgentRequests,
    List<_i0zilxks.MatchWithDetails>? smartMatches,
    List<_ijbego8c.OfferWithOwner>? marketplaceHighlights,
    List<_ixzwpiwx.LostFoundPost>? recentLostFound,
    int? unreadNotificationsCount,
    int? unreadMessagesCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummary',
      'campus': campus.toJson(),
      'profile': profile.toJson(),
      'urgentRequests': urgentRequests.toJson(valueToJson: (v) => v.toJson()),
      'smartMatches': smartMatches.toJson(valueToJson: (v) => v.toJson()),
      'marketplaceHighlights': marketplaceHighlights.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentLostFound': recentLostFound.toJson(valueToJson: (v) => v.toJson()),
      'unreadNotificationsCount': unreadNotificationsCount,
      'unreadMessagesCount': unreadMessagesCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummary',
      'campus': campus.toJsonForProtocol(),
      'profile': profile.toJsonForProtocol(),
      'urgentRequests': urgentRequests.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'smartMatches': smartMatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'marketplaceHighlights': marketplaceHighlights.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentLostFound': recentLostFound.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'unreadNotificationsCount': unreadNotificationsCount,
      'unreadMessagesCount': unreadMessagesCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryImpl extends DashboardSummary {
  _DashboardSummaryImpl({
    required _ivp6cshr.Campus campus,
    required _iwr83r5p.StudentProfile profile,
    required List<_iu5ldmr1.RequestWithCreator> urgentRequests,
    required List<_i0zilxks.MatchWithDetails> smartMatches,
    required List<_ijbego8c.OfferWithOwner> marketplaceHighlights,
    required List<_ixzwpiwx.LostFoundPost> recentLostFound,
    required int unreadNotificationsCount,
    required int unreadMessagesCount,
  }) : super._(
         campus: campus,
         profile: profile,
         urgentRequests: urgentRequests,
         smartMatches: smartMatches,
         marketplaceHighlights: marketplaceHighlights,
         recentLostFound: recentLostFound,
         unreadNotificationsCount: unreadNotificationsCount,
         unreadMessagesCount: unreadMessagesCount,
       );

  /// Returns a shallow copy of this [DashboardSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummary copyWith({
    _ivp6cshr.Campus? campus,
    _iwr83r5p.StudentProfile? profile,
    List<_iu5ldmr1.RequestWithCreator>? urgentRequests,
    List<_i0zilxks.MatchWithDetails>? smartMatches,
    List<_ijbego8c.OfferWithOwner>? marketplaceHighlights,
    List<_ixzwpiwx.LostFoundPost>? recentLostFound,
    int? unreadNotificationsCount,
    int? unreadMessagesCount,
  }) {
    return DashboardSummary(
      campus: campus ?? this.campus.copyWith(),
      profile: profile ?? this.profile.copyWith(),
      urgentRequests:
          urgentRequests ??
          this.urgentRequests.map((e0) => e0.copyWith()).toList(),
      smartMatches:
          smartMatches ?? this.smartMatches.map((e0) => e0.copyWith()).toList(),
      marketplaceHighlights:
          marketplaceHighlights ??
          this.marketplaceHighlights.map((e0) => e0.copyWith()).toList(),
      recentLostFound:
          recentLostFound ??
          this.recentLostFound.map((e0) => e0.copyWith()).toList(),
      unreadNotificationsCount:
          unreadNotificationsCount ?? this.unreadNotificationsCount,
      unreadMessagesCount: unreadMessagesCount ?? this.unreadMessagesCount,
    );
  }
}
