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
import 'package:serverpod/serverpod.dart' as _is;
import 'enums/verification_status.dart' as _i7319zdt;

/// Tracks verified membership of a student in a specific campus.
abstract class CampusMembership
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CampusMembership._({
    this.id,
    required this.studentId,
    required this.campusId,
    required this.verificationStatus,
    required this.verifiedDomain,
    required this.joinedAt,
  });

  factory CampusMembership({
    int? id,
    required int studentId,
    required int campusId,
    required _i7319zdt.VerificationStatus verificationStatus,
    required String verifiedDomain,
    required DateTime joinedAt,
  }) = _CampusMembershipImpl;

  factory CampusMembership.fromJson(Map<String, dynamic> jsonSerialization) {
    return CampusMembership(
      id: jsonSerialization['id'] as int?,
      studentId: jsonSerialization['studentId'] as int,
      campusId: jsonSerialization['campusId'] as int,
      verificationStatus: _i7319zdt.VerificationStatus.fromJson(
        (jsonSerialization['verificationStatus'] as String),
      ),
      verifiedDomain: jsonSerialization['verifiedDomain'] as String,
      joinedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  static final t = CampusMembershipTable();

  static const db = CampusMembershipRepository._();

  @override
  int? id;

  int studentId;

  int campusId;

  _i7319zdt.VerificationStatus verificationStatus;

  String verifiedDomain;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CampusMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CampusMembership copyWith({
    int? id,
    int? studentId,
    int? campusId,
    _i7319zdt.VerificationStatus? verificationStatus,
    String? verifiedDomain,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CampusMembership',
      if (id != null) 'id': id,
      'studentId': studentId,
      'campusId': campusId,
      'verificationStatus': verificationStatus.toJson(),
      'verifiedDomain': verifiedDomain,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CampusMembership',
      if (id != null) 'id': id,
      'studentId': studentId,
      'campusId': campusId,
      'verificationStatus': verificationStatus.toJson(),
      'verifiedDomain': verifiedDomain,
      'joinedAt': joinedAt.toJson(),
    };
  }

  static CampusMembershipInclude include() {
    return CampusMembershipInclude._();
  }

  static CampusMembershipIncludeList includeList({
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    CampusMembershipInclude? include,
  }) {
    return CampusMembershipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CampusMembershipImpl extends CampusMembership {
  _CampusMembershipImpl({
    int? id,
    required int studentId,
    required int campusId,
    required _i7319zdt.VerificationStatus verificationStatus,
    required String verifiedDomain,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         studentId: studentId,
         campusId: campusId,
         verificationStatus: verificationStatus,
         verifiedDomain: verifiedDomain,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [CampusMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CampusMembership copyWith({
    Object? id = _Undefined,
    int? studentId,
    int? campusId,
    _i7319zdt.VerificationStatus? verificationStatus,
    String? verifiedDomain,
    DateTime? joinedAt,
  }) {
    return CampusMembership(
      id: id is int? ? id : this.id,
      studentId: studentId ?? this.studentId,
      campusId: campusId ?? this.campusId,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedDomain: verifiedDomain ?? this.verifiedDomain,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class CampusMembershipUpdateTable
    extends _is.UpdateTable<CampusMembershipTable> {
  CampusMembershipUpdateTable(super.table);

  _is.ColumnValue<int, int> studentId(int value) => _is.ColumnValue(
    table.studentId,
    value,
  );

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<_i7319zdt.VerificationStatus, _i7319zdt.VerificationStatus>
  verificationStatus(_i7319zdt.VerificationStatus value) => _is.ColumnValue(
    table.verificationStatus,
    value,
  );

  _is.ColumnValue<String, String> verifiedDomain(String value) =>
      _is.ColumnValue(
        table.verifiedDomain,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class CampusMembershipTable extends _is.Table<int?> {
  CampusMembershipTable({super.tableRelation})
    : super(tableName: 'campus_membership') {
    updateTable = CampusMembershipUpdateTable(this);
    studentId = _is.ColumnInt(
      'studentId',
      this,
    );
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
    );
    verifiedDomain = _is.ColumnString(
      'verifiedDomain',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
    );
  }

  late final CampusMembershipUpdateTable updateTable;

  late final _is.ColumnInt studentId;

  late final _is.ColumnInt campusId;

  late final _is.ColumnEnum<_i7319zdt.VerificationStatus> verificationStatus;

  late final _is.ColumnString verifiedDomain;

  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    studentId,
    campusId,
    verificationStatus,
    verifiedDomain,
    joinedAt,
  ];
}

class CampusMembershipInclude extends _is.IncludeObject {
  CampusMembershipInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CampusMembership.t;
}

class CampusMembershipIncludeList extends _is.IncludeList {
  CampusMembershipIncludeList._({
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CampusMembership.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CampusMembership.t;
}

class CampusMembershipRepository {
  const CampusMembershipRepository._();

  /// Returns a list of [CampusMembership]s matching the given query parameters.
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
  Future<List<CampusMembership>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CampusMembership>(
      where: where?.call(CampusMembership.t),
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CampusMembership]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CampusMembership.t`.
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
  _ida.Stream<List<CampusMembership>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CampusMembership>(
      where: where?.call(CampusMembership.t),
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CampusMembership] matching the given query parameters.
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
  Future<CampusMembership?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    int? offset,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CampusMembership>(
      where: where?.call(CampusMembership.t),
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CampusMembership] by its [id] or null if no such row exists.
  Future<CampusMembership?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CampusMembership>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CampusMembership]s in the list and returns the inserted rows.
  ///
  /// The returned [CampusMembership]s will have their `id` fields set.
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
  Future<List<CampusMembership>> insert(
    _is.DatabaseSession session,
    List<CampusMembership> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CampusMembership>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CampusMembership] and returns the inserted row.
  ///
  /// The returned [CampusMembership] will have its `id` field set.
  Future<CampusMembership> insertRow(
    _is.DatabaseSession session,
    CampusMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CampusMembership>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CampusMembership]s in the list and returns the resulting rows.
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
  /// The returned [CampusMembership]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMembership>> upsert(
    _is.DatabaseSession session,
    List<CampusMembership> rows, {
    required _is.ColumnSelections<CampusMembershipTable> conflictColumns,
    _is.ColumnSelections<CampusMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusMembershipTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CampusMembership>(
      rows,
      conflictColumns: conflictColumns(CampusMembership.t),
      updateColumns: updateColumns?.call(CampusMembership.t),
      updateWhere: updateWhere?.call(CampusMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CampusMembership] and returns the resulting row.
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
  /// The returned [CampusMembership] will have its `id` field set.
  Future<CampusMembership?> upsertRow(
    _is.DatabaseSession session,
    CampusMembership row, {
    required _is.ColumnSelections<CampusMembershipTable> conflictColumns,
    _is.ColumnSelections<CampusMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<CampusMembershipTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CampusMembership>(
      row,
      conflictColumns: conflictColumns(CampusMembership.t),
      updateColumns: updateColumns?.call(CampusMembership.t),
      updateWhere: updateWhere?.call(CampusMembership.t),
      transaction: transaction,
    );
  }

  /// Updates all [CampusMembership]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMembership>> update(
    _is.DatabaseSession session,
    List<CampusMembership> rows, {
    _is.ColumnSelections<CampusMembershipTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CampusMembership>(
      rows,
      columns: columns?.call(CampusMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CampusMembership]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CampusMembership> updateRow(
    _is.DatabaseSession session,
    CampusMembership row, {
    _is.ColumnSelections<CampusMembershipTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CampusMembership>(
      row,
      columns: columns?.call(CampusMembership.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CampusMembership] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CampusMembership?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CampusMembershipUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CampusMembership>(
      id,
      columnValues: columnValues(CampusMembership.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CampusMembership]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CampusMembership>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CampusMembershipUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CampusMembershipTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CampusMembership>(
      columnValues: columnValues(CampusMembership.t.updateTable),
      where: where(CampusMembership.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CampusMembership]s in the list and returns the deleted rows.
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
  Future<List<CampusMembership>> delete(
    _is.DatabaseSession session,
    List<CampusMembership> rows, {
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CampusMembership>(
      rows,
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CampusMembership].
  Future<CampusMembership> deleteRow(
    _is.DatabaseSession session,
    CampusMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CampusMembership>(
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
  Future<List<CampusMembership>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusMembershipTable> where,
    _is.OrderByBuilder<CampusMembershipTable>? orderBy,
    _is.OrderByListBuilder<CampusMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CampusMembership>(
      where: where(CampusMembership.t),
      orderBy: orderBy?.call(CampusMembership.t),
      orderByList: orderByList?.call(CampusMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CampusMembershipTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CampusMembership>(
      where: where?.call(CampusMembership.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CampusMembership] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CampusMembershipTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CampusMembership>(
      where: where(CampusMembership.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
