import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart';
import '../auth/session.dart';
import '../trust/review_forms.dart' show tooShort;
import 'limits_repository.dart';

const limitsPath = '/account/limits';

/// "Some things are paused on your account", with the way to the page that says why. On the Account tab.
class LimitsNotice extends StatelessWidget {
  const LimitsNotice({super.key});

  @override
  Widget build(BuildContext context) => Card(
    color: context.qj.marigold50,
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      leading: QjIcon(QjIcons.lock, size: 22, color: context.qj.ink),
      title: Text(context.l10n.limitsBanner, style: context.text.titleSmall),
      subtitle: Text(context.l10n.limitsBannerLink, style: context.text.bodyMedium),
      trailing: QjIcon(QjIcons.right, size: 18, color: context.qj.ink3),
      onTap: () => context.push(limitsPath),
    ),
  );
}

/// /account/limits (web page): what staff paused for this person, why, until when, and one appeal for each.
class LimitsScreen extends ConsumerStatefulWidget {
  const LimitsScreen({super.key});

  @override
  ConsumerState<LimitsScreen> createState() => _LimitsScreenState();
}

class _LimitsScreenState extends ConsumerState<LimitsScreen> {
  @override
  void initState() {
    super.initState();
    // people come here from a notification that something changed: the notices elsewhere follow
    ref.read(sessionProvider.notifier).reload().ignore();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AccountPage(
      title: l.accountLimits,
      icon: 'schedule',
      body: KeepData(
        value: ref.watch(limitsProvider),
        onRetry: () => ref.invalidate(limitsProvider),
        data: (limits) => RefreshIndicator(
          onRefresh: () => ref.refresh(limitsProvider.future),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              PageIntro(l.limitsIntro),
              if (limits.isEmpty) EmptyState(icon: QjIcons.checkCircle, art: 'account/verification', title: l.limitsNone, message: l.limitsNoneText),
              for (final r in limits) _LimitCard(r, key: ValueKey(r.id)),
            ],
          ),
        ),
      ),
    );
  }
}

class _LimitCard extends ConsumerWidget {
  const _LimitCard(this.r, {super.key});
  final Limit r;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final enums = ref.watch(enumsProvider);
    final appeal = r.appeal;
    final when = switch (r.until) {
      final until? => r.active ? l.limitsUntil(Fmt.date(until)) : l.limitsEndedOn(Fmt.date(until)),
      null => r.active ? l.limitsUntilLifted : null,
    };
    return SettingsSection(
      title: enums.label(Enums.restrictionKind, r.kind),
      icon: r.active ? QjIcons.lock : QjIcons.checkCircle,
      children: [
        if (r.active) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tag(l.limitsPaused, tone: TagTone.warn),
          ),
          const SizedBox(height: 8),
        ],
        if (when != null) Text(when, style: context.text.bodyMedium),
        _Fact(l.limitsWhy, enums.label(Enums.restrictionReason, r.reason)),
        if (r.note != null) _Fact(l.limitsTeam, r.note!),
        if (appeal != null) ...[
          _Fact(l.limitsAppealLabel, appeal.text),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Tag(
              enums.label(Enums.appealStatus, appeal.status),
              tone: switch (appeal.status) {
                'accepted' => TagTone.good,
                'open' => TagTone.neutral,
                _ => TagTone.warn,
              },
            ),
          ),
          if (appeal.answer != null) _Fact(l.limitsAnswer, appeal.answer!),
          if (appeal.status == 'open') ...[const SizedBox(height: 8), Text(l.limitsSent, style: context.text.bodySmall)],
        ],
        if (r.canAppeal) _AppealForm(r.id),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value);
  final String label, value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.text.bodySmall),
        const SizedBox(height: 2),
        Text(value, style: context.text.bodyLarge),
      ],
    ),
  );
}

/// The one appeal against a limit; the list then loads again and shows it with its state.
class _AppealForm extends ConsumerStatefulWidget {
  const _AppealForm(this.id);
  final int id;

  @override
  ConsumerState<_AppealForm> createState() => _AppealFormState();
}

class _AppealFormState extends ConsumerState<_AppealForm> {
  /// The shortest text of appealSchema in shared/src/schemas/safety.ts.
  static const _min = 10;
  final _text = TextEditingController();
  String? _textError, _error;
  var _busy = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _textError = tooShort(_text.text, _min);
      _error = null;
    });
    if (_textError != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(apiProvider).post('/v1/me/restrictions/${widget.id}/appeal', {'text': _text.text.trim()});
      ref.invalidate(limitsProvider);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _textError = e.fieldError('text');
        _error = _textError == null ? e.formMessage : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.limitsAppealTitle, style: context.text.titleSmall),
          const SizedBox(height: 4),
          Text(l.limitsAppealHint, style: context.text.bodyMedium),
          const SizedBox(height: 12),
          FormErrorBanner(_error),
          TextField(
            controller: _text,
            minLines: 4,
            maxLines: 10,
            maxLength: ref.watch(settingsProvider).appealMax,
            decoration: InputDecoration(labelText: l.limitsAppealLabel, errorText: _textError),
          ),
          const SizedBox(height: 12),
          BusyButton(label: l.limitsSend, busy: _busy, onPressed: _send),
        ],
      ),
    );
  }
}
