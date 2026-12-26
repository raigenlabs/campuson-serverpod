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
import 'enums/item_condition.dart' as _iphajc7w;
import 'enums/offer_status.dart' as _incjdfc5;
import 'enums/offer_type.dart' as _i0eg5xt1;
import 'enums/request_category.dart' as _irttj75b;

/// A marketplace listing or lendable resource offered by a student.
abstract class MarketplaceOffer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      keywords: _iffq5tiv.Protocol().deserialize<List<String>>(
        jsonSerialization['keywords'],
      ),
      availableFrom: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['availableFrom'],
      ),
      availableUntil: jsonSerialization['availableUntil'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['availableUntil'],
            ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      status: _incjdfc5.OfferStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      isSeeded: jsonSerialization['isSeeded'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSeeded']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = MarketplaceOfferTable();

  static const db = MarketplaceOfferRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MarketplaceOffer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    DateTime? availableUntil = const _is.$UndefinedDateTime(),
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

  static MarketplaceOfferInclude include() {
    return MarketplaceOfferInclude._();
  }

  static MarketplaceOfferIncludeList includeList({
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    MarketplaceOfferInclude? include,
  }) {
    return MarketplaceOfferIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? availableUntil = const _is.$UndefinedDateTime(),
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
      availableUntil: availableUntil is _is.UndefinedSentinel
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

class MarketplaceOfferUpdateTable
    extends _is.UpdateTable<MarketplaceOfferTable> {
  MarketplaceOfferUpdateTable(super.table);

  _is.ColumnValue<int, int> campusId(int value) => _is.ColumnValue(
    table.campusId,
    value,
  );

  _is.ColumnValue<int, int> ownerId(int value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_irttj75b.RequestCategory, _irttj75b.RequestCategory>
  category(_irttj75b.RequestCategory value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<_i0eg5xt1.OfferType, _i0eg5xt1.OfferType> offerType(
    _i0eg5xt1.OfferType value,
  ) => _is.ColumnValue(
    table.offerType,
    value,
  );

  _is.ColumnValue<double, double> price(double? value) => _is.ColumnValue(
    table.price,
    value,
  );

  _is.ColumnValue<_iphajc7w.ItemCondition, _iphajc7w.ItemCondition> condition(
    _iphajc7w.ItemCondition value,
  ) => _is.ColumnValue(
    table.condition,
    value,
  );

  _is.ColumnValue<String, String> location(String value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> keywords(List<String> value) =>
      _is.ColumnValue(
        table.keywords,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> availableFrom(DateTime value) =>
      _is.ColumnValue(
        table.availableFrom,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> availableUntil(DateTime? value) =>
      _is.ColumnValue(
        table.availableUntil,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<_incjdfc5.OfferStatus, _incjdfc5.OfferStatus> status(
    _incjdfc5.OfferStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> isSeeded(bool value) => _is.ColumnValue(
    table.isSeeded,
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

class MarketplaceOfferTable extends _is.Table<int?> {
  MarketplaceOfferTable({super.tableRelation})
    : super(tableName: 'marketplace_offer') {
    updateTable = MarketplaceOfferUpdateTable(this);
    campusId = _is.ColumnInt(
      'campusId',
      this,
    );
    ownerId = _is.ColumnInt(
      'ownerId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    category = _is.ColumnEnum(
      'category',
      this,
      _is.EnumSerialization.byName,
    );
    offerType = _is.ColumnEnum(
      'offerType',
      this,
      _is.EnumSerialization.byName,
    );
    price = _is.ColumnDouble(
      'price',
      this,
    );
    condition = _is.ColumnEnum(
      'condition',
      this,
      _is.EnumSerialization.byName,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    keywords = _is.ColumnSerializable<List<String>>(
      'keywords',
      this,
    );
    availableFrom = _is.ColumnDateTime(
      'availableFrom',
      this,
    );
    availableUntil = _is.ColumnDateTime(
      'availableUntil',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    isSeeded = _is.ColumnBool(
      'isSeeded',
      this,
      hasDefault: true,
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

  late final MarketplaceOfferUpdateTable updateTable;

  late final _is.ColumnInt campusId;

  late final _is.ColumnInt ownerId;

  late final _is.ColumnString title;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_irttj75b.RequestCategory> category;

  late final _is.ColumnEnum<_i0eg5xt1.OfferType> offerType;

  late final _is.ColumnDouble price;

  late final _is.ColumnEnum<_iphajc7w.ItemCondition> condition;

  late final _is.ColumnString location;

  late final _is.ColumnSerializable<List<String>> keywords;

  late final _is.ColumnDateTime availableFrom;

  late final _is.ColumnDateTime availableUntil;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnEnum<_incjdfc5.OfferStatus> status;

  late final _is.ColumnBool isSeeded;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    campusId,
    ownerId,
    title,
    description,
    category,
    offerType,
    price,
    condition,
    location,
    keywords,
    availableFrom,
    availableUntil,
    imageUrl,
    status,
    isSeeded,
    createdAt,
    updatedAt,
  ];
}

class MarketplaceOfferInclude extends _is.IncludeObject {
  MarketplaceOfferInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MarketplaceOffer.t;
}

class MarketplaceOfferIncludeList extends _is.IncludeList {
  MarketplaceOfferIncludeList._({
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MarketplaceOffer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MarketplaceOffer.t;
}

class MarketplaceOfferRepository {
  const MarketplaceOfferRepository._();

  /// Returns a list of [MarketplaceOffer]s matching the given query parameters.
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
  Future<List<MarketplaceOffer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MarketplaceOffer>(
      where: where?.call(MarketplaceOffer.t),
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MarketplaceOffer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MarketplaceOffer.t`.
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
  _ida.Stream<List<MarketplaceOffer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MarketplaceOffer>(
      where: where?.call(MarketplaceOffer.t),
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MarketplaceOffer] matching the given query parameters.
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
  Future<MarketplaceOffer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    int? offset,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MarketplaceOffer>(
      where: where?.call(MarketplaceOffer.t),
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MarketplaceOffer] by its [id] or null if no such row exists.
  Future<MarketplaceOffer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MarketplaceOffer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MarketplaceOffer]s in the list and returns the inserted rows.
  ///
  /// The returned [MarketplaceOffer]s will have their `id` fields set.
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
  Future<List<MarketplaceOffer>> insert(
    _is.DatabaseSession session,
    List<MarketplaceOffer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MarketplaceOffer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MarketplaceOffer] and returns the inserted row.
  ///
  /// The returned [MarketplaceOffer] will have its `id` field set.
  Future<MarketplaceOffer> insertRow(
    _is.DatabaseSession session,
    MarketplaceOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MarketplaceOffer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MarketplaceOffer]s in the list and returns the resulting rows.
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
  /// The returned [MarketplaceOffer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MarketplaceOffer>> upsert(
    _is.DatabaseSession session,
    List<MarketplaceOffer> rows, {
    required _is.ColumnSelections<MarketplaceOfferTable> conflictColumns,
    _is.ColumnSelections<MarketplaceOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MarketplaceOffer>(
      rows,
      conflictColumns: conflictColumns(MarketplaceOffer.t),
      updateColumns: updateColumns?.call(MarketplaceOffer.t),
      updateWhere: updateWhere?.call(MarketplaceOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MarketplaceOffer] and returns the resulting row.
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
  /// The returned [MarketplaceOffer] will have its `id` field set.
  Future<MarketplaceOffer?> upsertRow(
    _is.DatabaseSession session,
    MarketplaceOffer row, {
    required _is.ColumnSelections<MarketplaceOfferTable> conflictColumns,
    _is.ColumnSelections<MarketplaceOfferTable>? updateColumns,
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MarketplaceOffer>(
      row,
      conflictColumns: conflictColumns(MarketplaceOffer.t),
      updateColumns: updateColumns?.call(MarketplaceOffer.t),
      updateWhere: updateWhere?.call(MarketplaceOffer.t),
      transaction: transaction,
    );
  }

  /// Updates all [MarketplaceOffer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MarketplaceOffer>> update(
    _is.DatabaseSession session,
    List<MarketplaceOffer> rows, {
    _is.ColumnSelections<MarketplaceOfferTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MarketplaceOffer>(
      rows,
      columns: columns?.call(MarketplaceOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MarketplaceOffer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MarketplaceOffer> updateRow(
    _is.DatabaseSession session,
    MarketplaceOffer row, {
    _is.ColumnSelections<MarketplaceOfferTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MarketplaceOffer>(
      row,
      columns: columns?.call(MarketplaceOffer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MarketplaceOffer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MarketplaceOffer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MarketplaceOfferUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MarketplaceOffer>(
      id,
      columnValues: columnValues(MarketplaceOffer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MarketplaceOffer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MarketplaceOffer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MarketplaceOfferUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MarketplaceOfferTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MarketplaceOffer>(
      columnValues: columnValues(MarketplaceOffer.t.updateTable),
      where: where(MarketplaceOffer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MarketplaceOffer]s in the list and returns the deleted rows.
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
  Future<List<MarketplaceOffer>> delete(
    _is.DatabaseSession session,
    List<MarketplaceOffer> rows, {
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MarketplaceOffer>(
      rows,
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MarketplaceOffer].
  Future<MarketplaceOffer> deleteRow(
    _is.DatabaseSession session,
    MarketplaceOffer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MarketplaceOffer>(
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
  Future<List<MarketplaceOffer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MarketplaceOfferTable> where,
    _is.OrderByBuilder<MarketplaceOfferTable>? orderBy,
    _is.OrderByListBuilder<MarketplaceOfferTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MarketplaceOffer>(
      where: where(MarketplaceOffer.t),
      orderBy: orderBy?.call(MarketplaceOffer.t),
      orderByList: orderByList?.call(MarketplaceOffer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MarketplaceOfferTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MarketplaceOffer>(
      where: where?.call(MarketplaceOffer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MarketplaceOffer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MarketplaceOfferTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MarketplaceOffer>(
      where: where(MarketplaceOffer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
