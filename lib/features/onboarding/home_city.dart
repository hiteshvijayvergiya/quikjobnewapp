import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/providers.dart';
import '../../core/json.dart';

/// A city as the geo API returns it; only what the app keeps.
class City {
  const City({required this.id, required this.slug, required this.name, this.region});

  factory City.fromJson(Json j) => City(id: j.integer('id'), slug: j.str('slug'), name: j.str('name'), region: j.strOr('regionName'));

  final int id;
  final String slug;
  final String name;
  final String? region;

  Json toJson() => {'id': id, 'slug': slug, 'name': name, 'regionName': region};
}

/// The city lists and the home screen use first. Kept on the device; null until picked.
final homeCityProvider = NotifierProvider<HomeCityController, City?>(HomeCityController.new);

class HomeCityController extends Notifier<City?> {
  static const _key = 'home.city';

  @override
  City? build() {
    final raw = ref.read(prefsProvider).getString(_key);
    if (raw == null) return null;
    try {
      return City.fromJson(jsonDecode(raw) as Json);
    } on Object {
      return null; // an old or broken value: ask again
    }
  }

  Future<void> set(City? city) async {
    final prefs = ref.read(prefsProvider);
    city == null ? await prefs.remove(_key) : await prefs.setString(_key, jsonEncode(city.toJson()));
    state = city;
  }
}

/// Whether the first-run screens were seen (finished or skipped).
final onboardingDoneProvider = NotifierProvider<OnboardingDone, bool>(OnboardingDone.new);

class OnboardingDone extends Notifier<bool> {
  static const _key = 'onboarding.done';

  @override
  bool build() => ref.read(prefsProvider).getBool(_key) ?? false;

  Future<void> finish() async {
    await ref.read(prefsProvider).setBool(_key, true);
    state = true;
  }
}

/// Popular cities for the picker, or a search by name.
final citySearchProvider = FutureProvider.autoDispose.family<List<City>, String>((ref, q) async {
  final query = q.trim();
  final res = await ref.read(apiProvider).get('/v1/geo/cities', query: query.isEmpty ? {'popular': 'true'} : {'q': query});
  return [for (final c in res.list) City.fromJson(c as Json)];
});
