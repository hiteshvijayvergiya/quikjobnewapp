import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import '../api/api_client.dart';
import '../api/api_error.dart';

/// Sends usage events to POST /v1/events (eventBatchSchema in shared/src/schemas/analytics.ts).
/// View counts on ads and jobs come only from these events, so detail and search screens report here.
/// Props must fit EVENT_PROPS in shared: the server drops an event whose props do not.
/// Events wait in memory and go up in batches of up to analytics.batch_max: when a batch is full, and when
/// the app goes to the background. Nothing here ever shows an error.
class Tracker {
  Tracker({required this._api, required this._prefs, required this.client, required this._batchMax, Random? random})
    : _random = random ?? Random.secure();

  static const anonIdKey = 'analytics.anon_id';

  /// Events kept while offline, in batches; older ones are dropped beyond this so memory stays small.
  static const _maxQueuedBatches = 10;

  final ApiClient _api;
  final SharedPreferences _prefs;
  final int Function() _batchMax;
  final Random _random;

  /// android or ios (EVENT_CLIENTS in shared).
  final String client;

  final _queue = <Map<String, Object?>>[];
  Future<void>? _sending;

  /// Events not sent yet (for tests).
  int get pending => _queue.length;

  /// A random id made once per install (ANON_ID_RE in shared); never an account or device id.
  String get anonId {
    final stored = _prefs.getString(anonIdKey);
    if (stored != null) return stored;
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_-';
    final id = String.fromCharCodes([for (var i = 0; i < 32; i++) chars.codeUnitAt(_random.nextInt(chars.length))]);
    _prefs.setString(anonIdKey, id);
    return id;
  }

  void track(String name, Map<String, Object?> props) {
    _queue.add({
      'name': name,
      // optional props are left out rather than sent as null, which the server would reject
      'props': {
        for (final e in props.entries)
          if (e.value != null) e.key: e.value,
      },
    });
    final cap = _batchMax() * _maxQueuedBatches;
    if (_queue.length > cap) _queue.removeRange(0, _queue.length - cap);
    if (_queue.length >= _batchMax()) flush();
  }

  /// listing_view / job_view: the item's id plus where it lives (vertical, category and city slugs).
  void view(String name, int id, {String? vertical, String? category, String? city}) =>
      track(name, {'id': id, 'vertical': vertical, 'category': category, 'city': city});

  /// list_view: one page of a list shown, the first step of the marketplace funnels (impressions).
  /// [results] is how many cards the page showed; [vertical] must be a Vertical value or null.
  void listView({String? vertical, String? category, String? city, required int results, required int page}) =>
      track('list_view', {'vertical': vertical, 'category': category, 'city': city, 'results': results.clamp(0, 1000), 'page': page});

  /// A search with typed words. The server cleans the term (lower case, emails and numbers masked).
  /// [section] names the blog, games or tools list; the other lists send their vertical.
  void search(String? q, {String? vertical, String? section, String? category, String? city, int? results}) {
    final term = q?.trim() ?? '';
    if (term.isEmpty) return;
    track('search', {
      'q': term.length > 500 ? term.substring(0, 500) : term,
      'vertical': vertical,
      'section': section,
      'category': category,
      'city': city,
      'results': results,
    });
  }

  /// Sends everything queued, a batch at a time. Calls while a send runs wait for it.
  Future<void> flush() => _sending ??= _drain().whenComplete(() => _sending = null);

  Future<void> _drain() async {
    while (_queue.isNotEmpty) {
      final batch = _queue.take(_batchMax()).toList();
      _queue.removeRange(0, batch.length);
      try {
        await _api.post('/v1/events', {'anonId': anonId, 'client': client, 'events': batch});
      } on Exception catch (e) {
        // offline: keep them for the next flush. A refused batch (bad shape, rate limit) is dropped.
        if (e is ApiException && e.isNetwork) _queue.insertAll(0, batch);
        return;
      }
    }
  }
}
