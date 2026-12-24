import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/locale.dart';
import '../../app/providers.dart';
import '../../core/api/api_client.dart';
import '../../core/api/api_error.dart';
import '../../core/json.dart';
import '../ads/ads_repository.dart';
import '../auth/session.dart';

/// GateLock in shared: a part the API kept back, and what opens it.
class GateLock {
  GateLock.fromJson(Json j)
    : key = j.str('key'),
      subject = j.str('subject'),
      title = j.str('title'),
      body = j.str('body'),
      hidden = j.intOr('hidden'),
      signedIn = j.flag('signedIn'),
      coins = j.intOr('coins'),
      days = j.intOr('days'),
      balance = j.intOr('balance');

  final String key, subject, title, body;
  final int? hidden, coins, days, balance;
  final bool signedIn;
}

/// CurrentFestival in shared: the greeting on the home page.
class Festival {
  Festival.fromJson(Json j)
    : key = j.str('key'),
      title = j.str('title'),
      body = j.str('body'),
      accent = j.str('accent'),
      pictureUrl = j.strOr('pictureUrl'),
      link = j.strOr('link'),
      coinMultiplier = j.numOr('coinMultiplier');

  final String key, title, body, accent;
  final String? pictureUrl, link;
  final num? coinMultiplier;
}

/// LifeMove in shared: ads in the city of a job somebody applied to from another one.
class LifeMove {
  LifeMove.fromJson(Json j)
    : cityName = j.nameOf('city') ?? '',
      citySlug = j.slugOf('city') ?? '',
      groups = [
        for (final g in j.objs('groups'))
          (
            kind: g.str('kind'),
            vertical: g.str('vertical'),
            category: g.strOr('category'),
            ads: [for (final a in g.objs('ads')) ListingCard.fromJson(a)],
          ),
      ];

  final String cityName, citySlug;
  final List<({String kind, String vertical, String? category, List<ListingCard> ads})> groups;
}

/// Login walls, the festival greeting and the "new city" ads (api routes/growth.ts).
class GrowthRepository {
  GrowthRepository(this._api);
  final ApiClient _api;

  Future<Festival?> festival(String lang) async {
    final data = (await _api.get('/v1/festivals/current', query: {'lang': lang})).data;
    return data == null ? null : Festival.fromJson(data as Json);
  }

  /// The API charges once for a part, however often this is sent.
  Future<void> unlock(GateLock gate) => _api.post('/v1/me/gates/${gate.key}/unlock', {'subject': gate.subject});

  /// Null when there is nothing to show, and also when it cannot be loaded in time: the application itself is in.
  Future<LifeMove?> lifeMove(int jobId) async {
    try {
      final res = await _api
          .get('/v1/me/life-move', query: {'jobId': jobId})
          .timeout(const Duration(seconds: 4), onTimeout: () => const ApiResult(null));
      return res.data == null ? null : LifeMove.fromJson(res.map);
    } on ApiException {
      return null;
    }
  }
}

final growthRepositoryProvider = Provider<GrowthRepository>((ref) => GrowthRepository(ref.watch(apiProvider)));

final festivalProvider = FutureProvider.autoDispose<Festival?>((ref) {
  ref.watch(sessionProvider.select((v) => v.value?.id));
  return ref.watch(growthRepositoryProvider).festival(ref.watch(screenLocaleProvider).toString());
});
