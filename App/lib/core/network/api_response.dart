/// JSON helpers and page wrappers shared by every model.
typedef JsonMap = Map<String, dynamic>;

JsonMap asMap(Object? value) => value is Map ? value.cast<String, dynamic>() : <String, dynamic>{};

JsonMap? asMapOrNull(Object? value) => value is Map ? value.cast<String, dynamic>() : null;

List<JsonMap> asMapList(Object? value) =>
    value is List ? value.whereType<Map>().map((item) => item.cast<String, dynamic>()).toList() : <JsonMap>[];

List<String> asStringList(Object? value) => value is List ? value.where((item) => item != null).map((item) => item.toString()).toList() : <String>[];

String asString(Object? value, [String fallback = '']) => value == null ? fallback : value.toString();

String? asStringOrNull(Object? value) {
  if (value == null) return null;
  final text = value.toString();
  return text.isEmpty ? null : text;
}

double asDouble(Object? value, [double fallback = 0]) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? fallback;
  return fallback;
}

double? asDoubleOrNull(Object? value) => value == null ? null : asDouble(value);

int asInt(Object? value, [int fallback = 0]) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? fallback;
  return fallback;
}

bool asBool(Object? value, [bool fallback = false]) {
  if (value is bool) return value;
  if (value is String) return value == 'true';
  if (value is num) return value != 0;
  return fallback;
}

/// ISO string → local DateTime.
DateTime? asDate(Object? value) {
  if (value == null) return null;
  if (value is DateTime) return value.toLocal();
  return DateTime.tryParse(value.toString())?.toLocal();
}

/// Offset page: `{ items, meta: { page, limit, total, totalPages } }`.
class Paginated<T> {
  const Paginated({required this.items, required this.page, required this.limit, required this.total, required this.totalPages});

  factory Paginated.fromJson(JsonMap json, T Function(JsonMap json) fromJson) {
    final meta = asMap(json['meta']);
    final items = asMapList(json['items']).map(fromJson).toList();
    return Paginated(
      items: items,
      page: asInt(meta['page'], 1),
      limit: asInt(meta['limit'], items.length),
      total: asInt(meta['total'], items.length),
      totalPages: asInt(meta['totalPages'], 1),
    );
  }

  factory Paginated.empty() => const Paginated(items: [], page: 1, limit: 10, total: 0, totalPages: 1);

  final List<T> items;
  final int page;
  final int limit;
  final int total;
  final int totalPages;

  bool get hasMore => page < totalPages;
  bool get isEmpty => items.isEmpty;
}

/// Cursor page (chat messages): `{ items, nextCursor }`.
class CursorPage<T> {
  const CursorPage({required this.items, this.nextCursor});

  factory CursorPage.fromJson(JsonMap json, T Function(JsonMap json) fromJson) =>
      CursorPage(items: asMapList(json['items']).map(fromJson).toList(), nextCursor: asStringOrNull(json['nextCursor']));

  final List<T> items;
  final String? nextCursor;

  bool get hasMore => nextCursor != null;
}
