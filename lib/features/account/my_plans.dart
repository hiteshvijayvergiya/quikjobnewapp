import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../core/ui/theme.dart';
import '../../l10n/l10n.dart';
import '../auth/session.dart';

/// A plan staff gave this person or their company (MyPlans in shared/src/schemas/revenue.ts). Never a price.
class MyPlan {
  MyPlan.fromJson(Map<String, dynamic> j)
    : name = j['name'] as String,
      company = j['company'] as String?,
      startsOn = DateTime.parse(j['startsOn'] as String),
      endsOn = DateTime.parse(j['endsOn'] as String),
      running = j['running'] == true,
      ads = (j['extraAds'] as num?)?.toInt() ?? 0,
      localJobs = (j['extraLocalJobs'] as num?)?.toInt() ?? 0,
      jobsDay = (j['extraJobsDay'] as num?)?.toInt() ?? 0,
      noAds = j['noAds'] == true;

  final String name;
  final String? company;
  final DateTime startsOn, endsOn;
  final bool running, noAds;
  final int ads, localJobs, jobsDay;
}

/// Empty for guests and when the call fails: the account page works without it.
final myPlansProvider = FutureProvider.autoDispose<List<MyPlan>>((ref) async {
  if (ref.watch(sessionProvider.select((s) => s.value?.id)) == null) return const [];
  try {
    final res = await ref.watch(apiProvider).get('/v1/me/plans');
    return [for (final p in (res.data as Map<String, dynamic>)['plans'] as List<dynamic>) MyPlan.fromJson(p as Map<String, dynamic>)];
  } on Object catch (_) {
    return const [];
  }
});

/// The plans with what they add and their last day, on the Account tab. Nothing without one.
class MyPlansCard extends ConsumerWidget {
  const MyPlansCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plans = ref.watch(myPlansProvider).value ?? const [];
    if (plans.isEmpty) return const SizedBox.shrink();
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(header: true, child: Text(l.plansTitle, style: context.text.titleMedium)),
              const SizedBox(height: 10),
              for (final p in plans)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.name, style: context.text.titleSmall),
                      Text(
                        [
                          if (p.company case final c?) l.plansCompany(c),
                          if (p.ads > 0) l.plansAds(p.ads),
                          if (p.localJobs > 0) l.plansLocalJobs(p.localJobs),
                          if (p.jobsDay > 0) l.plansJobsDay(p.jobsDay),
                          if (p.noAds) l.plansNoAds,
                        ].join(' · '),
                        style: context.text.bodyMedium,
                      ),
                      Text(
                        p.running ? l.plansUntil(Fmt.date(p.endsOn)) : l.plansFrom(Fmt.date(p.startsOn), Fmt.date(p.endsOn)),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
