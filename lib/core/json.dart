/// Small readers for API JSON. They fail soft on a missing optional field and loud (TypeError) on a
/// wrong required one, so a broken response shows the screen's error state instead of wrong data.
typedef Json = Map<String, dynamic>;

extension JsonRead on Json {
  String str(String key) => this[key] as String;
  String? strOr(String key) => this[key] as String?;
  int integer(String key) => (this[key] as num).toInt();
  int? intOr(String key) => (this[key] as num?)?.toInt();
  num? numOr(String key) => this[key] as num?;
  bool flag(String key) => this[key] == true;
  Json? obj(String key) => this[key] as Json?;
  List<Json> objs(String key) => [for (final e in (this[key] as List?) ?? const []) e as Json];
  List<String> strs(String key) => [for (final e in (this[key] as List?) ?? const []) '$e'];
  DateTime? time(String key) => this[key] is String ? DateTime.tryParse(this[key] as String) : null;

  /// The name of a nested {id, slug, name} object, like city or category.
  String? nameOf(String key) => obj(key)?['name'] as String?;

  /// The slug of a nested {id, slug, name} object.
  String? slugOf(String key) => obj(key)?['slug'] as String?;
}
