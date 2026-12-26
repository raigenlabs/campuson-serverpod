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
import 'dart:async' as _ida;
import 'package:campuson_server/src/generated/protocol.dart' as _iffq5tiv;
import 'package:serverpod/serverpod.dart' as _is;
import 'enums/match_status.dart' as _ie8633h4;

/// A Smart Campus Match linking a CampusRequest to an eligible MarketplaceOffer.
abstract class CampusMatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      matchReasons: _iffq5tiv.Protocol().deserialize<List<String>>(
        jsonSerialization['matchReasons'],
      ),
      status: _ie8633h4.MatchStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      conversationId: jsonSerialization['conversationId'] as int?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CampusMatchTable();

  static const db = CampusMatchRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusMatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static CampusMatchInclude include() {
    return CampusMatchInclude._();
  }

  static CampusMatchIncludeList includeList({
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    CampusMatchInclude? include,
  }) {
    return CampusMatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class CampusMatchUpdateTable extends _is.UpdateTable<CampusMatchTable> {
  CampusMatchUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

  _is.ColumnValue<int, int> offerId(int value) => _is.ColumnValue(
    table.offerId,
    value,
  );

  _is.ColumnValue<int, int> offerOwnerId(int value) => _is.ColumnValue(
    table.offerOwnerId,
    value,
  );

  _is.ColumnValue<int, int> requesterId(int value) => _is.ColumnValue(
    table.requesterId,
    value,
  );

  _is.ColumnValue<double, double> score(double value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> matchReasons(
    List<String> value,
  ) => _is.ColumnValue(
    table.matchReasons,
    value,
  );

  _is.ColumnValue<_ie8633h4.MatchStatus, _ie8633h4.MatchStatus> status(
    _ie8633h4.MatchStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> conversationId(int? value) => _is.ColumnValue(
    table.conversationId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CampusMatchTable extends _is.Table<int?> {
  CampusMatchTable({super.tableRelation}) : super(tableName: 'campus_match') {
    updateTable = CampusMatchUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
    offerId = _is.ColumnInt(
      'offerId',
      this,
    );
    offerOwnerId = _is.ColumnInt(
      'offerOwnerId',
      this,
    );
    requesterId = _is.ColumnInt(
      'requesterId',
      this,
    );
    score = _is.ColumnDouble(
      'score',
      this,
    );
    matchReasons = _is.ColumnSerializable<List<String>>(
      'matchReasons',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    conversationId = _is.ColumnInt(
      'conversationId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CampusMatchUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnInt requestId;

  late final _is.ColumnInt offerId;

  late final _is.ColumnInt offerOwnerId;

  late final _is.ColumnInt requesterId;

  late final _is.ColumnDouble score;

  late final _is.ColumnSerializable<List<String>> matchReasons;

  late final _is.ColumnEnum<_ie8633h4.MatchStatus> status;

  late final _is.ColumnInt conversationId;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    requestId,
    offerId,
    offerOwnerId,
    requesterId,
    score,
    matchReasons,
    status,
    conversationId,
    createdAt,
    updatedAt,
  ];
}

class CampusMatchInclude extends _is.IncludeObject {
  CampusMatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusMatch.t;
}

class CampusMatchIncludeList extends _is.IncludeList {
  CampusMatchIncludeList._({
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusMatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusMatch.t;
}

class CampusMatchRepository {
  const CampusMatchRepository._();

  /// Returns a list of [CampusMatch]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CampusMatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusMatch>(
      where: where?.call(CampusMatch.t),
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusMatch]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CampusMatch.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CampusMatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusMatch>(
      where: where?.call(CampusMatch.t),
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusMatch] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CampusMatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusMatch>(
      where: where?.call(CampusMatch.t),
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusMatch] by its [id] or null if no such row exists.
  Future<CampusMatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusMatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusMatch]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> insert(
    _is.DatabaseSession session,
    List<CampusMatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusMatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusMatch] and returns the inserted row.
  ///
  /// The returned [CampusMatch] will have its `id` field set.
  Future<CampusMatch> insertRow(
    _is.DatabaseSession session,
    CampusMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusMatch]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CampusMatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> upsert(
    _is.DatabaseSession session,
    List<CampusMatch> rows, {
    required _is.ColumnSelections<CampusMatchTable> conflictColumns,
    _is.ColumnSelections<CampusMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusMatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusMatch>(
      rows,
      conflictColumns: conflictColumns(CampusMatch.t),
      updateColumns: updateColumns?.call(CampusMatch.t),
      updateWhere: updateWhere?.call(CampusMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusMatch] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CampusMatch] will have its `id` field set.
  Future<CampusMatch?> upsertRow(
    _is.DatabaseSession session,
    CampusMatch row, {
    required _is.ColumnSelections<CampusMatchTable> conflictColumns,
    _is.ColumnSelections<CampusMatchTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusMatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusMatch>(
      row,
      conflictColumns: conflictColumns(CampusMatch.t),
      updateColumns: updateColumns?.call(CampusMatch.t),
      updateWhere: updateWhere?.call(CampusMatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusMatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> update(
    _is.DatabaseSession session,
    List<CampusMatch> rows, {
    _is.ColumnSelections<CampusMatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusMatch>(
      rows,
      columns: columns?.call(CampusMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusMatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusMatch> updateRow(
    _is.DatabaseSession session,
    CampusMatch row, {
    _is.ColumnSelections<CampusMatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusMatch>(
      row,
      columns: columns?.call(CampusMatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusMatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusMatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusMatchUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusMatch>(
      id,
      columnValues: columnValues(CampusMatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusMatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusMatchUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CampusMatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusMatch>(
      columnValues: columnValues(CampusMatch.t.updateTable),
      where: where(CampusMatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusMatch]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> delete(
    _is.DatabaseSession session,
    List<CampusMatch> rows, {
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusMatch>(
      rows,
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusMatch].
  Future<CampusMatch> deleteRow(
    _is.DatabaseSession session,
    CampusMatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusMatch>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusMatchTable> where,
    _is.OrderByBuilder<CampusMatchTable>? orderBy,
    _is.OrderByListBuilder<CampusMatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusMatch>(
      where: where(CampusMatch.t),
      orderBy: orderBy?.call(CampusMatch.t),
      orderByList: orderByList?.call(CampusMatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusMatch>(
      where: where?.call(CampusMatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusMatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusMatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusMatch>(
      where: where(CampusMatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
