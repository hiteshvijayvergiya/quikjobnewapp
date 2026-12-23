import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../auth/session.dart';
import 'chats_repository.dart';

/// "Chat with seller / poster" (ChatStart on the web): POST /v1/me/conversations starts the chat or returns the
/// one there is, then the chat opens. Guests sign in first and come back to [from]. chat_start is reported only
/// after the API answered, with the props EVENT_PROPS allows (subject, id, vertical, category, city).
class ChatStartButton extends ConsumerStatefulWidget {
  const ChatStartButton({
    super.key,
    required this.subjectType,
    required this.subjectId,
    required this.from,
    required this.label,
    this.vertical,
    this.category,
    this.city,
    this.compact = false,
  });

  /// ChatSubjectType.
  final String subjectType;
  final int subjectId;
  final String from, label;
  final String? vertical, category, city;

  /// An outlined icon button (the label becomes its tooltip) instead of a filled one.
  final bool compact;

  @override
  ConsumerState<ChatStartButton> createState() => _ChatStartButtonState();
}

class _ChatStartButtonState extends ConsumerState<ChatStartButton> {
  var _busy = false;

  void _login() => context.push(Uri(path: '/auth/login', queryParameters: {'from': widget.from}).toString());

  Future<void> _start() async {
    if (ref.read(sessionProvider).value == null) return _login();
    setState(() => _busy = true);
    try {
      final c = await ref.read(chatsRepositoryProvider).start(subjectType: widget.subjectType, subjectId: widget.subjectId);
      ref.read(trackerProvider).track('chat_start', {
        'subject': widget.subjectType,
        'id': widget.subjectId,
        'vertical': widget.vertical,
        'category': widget.category,
        'city': widget.city,
      });
      if (mounted) await context.push('/chats/${c.id}');
    } on ApiException catch (e) {
      if (!mounted) return;
      if (e.code == ApiErrorCode.unauthenticated) return _login();
      showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final spinner = SizedBox.square(
      dimension: 16,
      child: CircularProgressIndicator(strokeWidth: 2, color: widget.compact ? null : QjTokensLight.onSky),
    );
    if (widget.compact) {
      return IconButton.outlined(
        tooltip: widget.label,
        onPressed: _busy ? null : _start,
        icon: _busy ? spinner : const QjIcon(QjIcons.chat, size: 20),
      );
    }
    return FilledButton.icon(
      style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
      onPressed: _busy ? null : _start,
      icon: _busy ? spinner : const QjIcon(QjIcons.chat, size: 18, color: QjTokensLight.onSky),
      label: Text(widget.label, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}
