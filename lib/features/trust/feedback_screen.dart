import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart';
import 'review_forms.dart' show tooShort;
import 'trust_repository.dart';
import 'trust_widgets.dart';

/// /account/feedback (web FeedbackForm): stars and a few words about the app, for the team only. It never leads to the
/// store: asking only happy people for a store rating is against the store's rules.
class FeedbackScreen extends ConsumerStatefulWidget {
  const FeedbackScreen({super.key});

  @override
  ConsumerState<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends ConsumerState<FeedbackScreen> {
  /// FEEDBACK_MAX in shared/src/schemas/verify.ts.
  static const _max = 1000;
  final _text = TextEditingController();
  var _stars = 0;
  String? _starsError, _textError, _error;
  var _busy = false, _sent = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() {
      _starsError = _stars == 0 ? context.l10n.valStars : null;
      _textError = tooShort(_text.text, 3);
      _error = null;
    });
    if (_starsError != null || _textError != null) return;
    setState(() => _busy = true);
    try {
      await ref.read(trustRepositoryProvider).feedback(_stars, _text.text.trim());
      if (mounted) setState(() => _sent = true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AccountPage(
      title: l.accountFeedback,
      icon: 'feedback',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          PageIntro(l.feedbackIntro),
          if (_sent)
            Callout(title: l.feedbackThanks)
          else ...[
            FormErrorBanner(_error),
            StarPick(
              label: l.feedbackStars(ref.watch(settingsProvider).siteName),
              value: _stars,
              error: _starsError,
              onChanged: (n) => setState(() => _stars = n),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _text,
              minLines: 4,
              maxLines: 10,
              maxLength: _max,
              decoration: InputDecoration(labelText: l.feedbackText, errorText: _textError),
            ),
            const SizedBox(height: 12),
            BusyButton(label: l.accountFeedback, busy: _busy, onPressed: _send),
          ],
        ],
      ),
    );
  }
}
