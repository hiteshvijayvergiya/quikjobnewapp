import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/api/api_error.dart';
import '../../core/config/enums.dart';
import '../../core/format.dart';
import '../../core/ui/paged_list.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../account/account_widgets.dart';
import '../tools/site_page.dart' show openSitePage;
import 'blog_community.dart';
import 'blog_list_screen.dart' show BlogCardTile;

/// Opens the website's post editor, signed in through the handoff. The app only lists posts: writing a long
/// article with pictures and formatting is left to the website on purpose.
Future<void> openBlogEditor(BuildContext context, WidgetRef ref) => openSitePage(context, ref, ['blog', 'new']);

/// /account/blog-posts: the member's own posts and where each one is in review (read-only; written on the website).
class MyBlogPostsScreen extends ConsumerWidget {
  const MyBlogPostsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final canWrite = ref.watch(settingsProvider).blogMemberPostsOn;
    final write = canWrite
        ? FilledButton.icon(
            onPressed: () => openBlogEditor(context, ref),
            icon: const QjIcon(QjIcons.ext, size: 16),
            label: Text(l.blogWriteOnWeb),
          )
        : null;
    return AccountPage(
      title: l.blogMyPosts,
      icon: 'feedback',
      body: KeepData<List<MemberBlogPost>>(
        value: ref.watch(myBlogPostsProvider),
        onRetry: () => ref.invalidate(myBlogPostsProvider),
        data: (posts) => RefreshIndicator(
          onRefresh: () => ref.refresh(myBlogPostsProvider.future),
          child: posts.isEmpty
              ? ListView(
                  children: [EmptyState(icon: QjIcons.edit, title: l.blogMyPostsEmpty, message: l.blogMyPostsEmptyBody, action: write)],
                )
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                  children: [
                    PageIntro(l.blogMyPostsIntro),
                    if (write != null) Align(alignment: AlignmentDirectional.centerStart, child: write),
                    const SizedBox(height: 12),
                    for (final p in posts) _MyPostCard(p),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Tag tone per BlogPostStatus.
TagTone blogStatusTone(String status) => switch (status) {
  'published' => TagTone.good,
  'pending' || 'scheduled' => TagTone.brand,
  'rejected' => TagTone.warn,
  _ => TagTone.neutral,
};

class _MyPostCard extends ConsumerWidget {
  const _MyPostCard(this.p);
  final MemberBlogPost p;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enums = ref.watch(enumsProvider);
    final l = context.l10n;
    final c = context.qj;
    String why(String? reason, String? note) => [if (reason != null) enums.label(Enums.blogRejectReason, reason), ?note].join(' · ');
    final date = p.publishedAt ?? p.updatedAt;
    final notes = [
      if (p.status == 'rejected' && (p.reviewReason != null || p.reviewNote != null)) l.blogNotApproved(why(p.reviewReason, p.reviewNote)),
      if (p.hasPendingEdit) l.blogEditPending,
      if (!p.hasPendingEdit && p.lastEditStatus == 'rejected') l.blogEditRejected(why(p.lastEditReason, p.lastEditNote)),
    ];
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // only a live post has a page to open; the rest are edited on the website
        onTap: p.live ? () => context.push('/blog/${p.slug}') : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  Tag(enums.label(Enums.blogPostStatus, p.status), tone: blogStatusTone(p.status)),
                  if (p.category != null) Tag(p.category!.name),
                ],
              ),
              const SizedBox(height: 8),
              Text(p.title, style: context.text.titleMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              Text(
                [
                  if (date != null) Fmt.date(date),
                  if (p.live) ...[
                    Fmt.counted(p.viewCount, l.blogReads),
                    Fmt.counted(p.likeCount, l.blogLikeCount),
                    Fmt.counted(p.commentCount, l.blogCommentCount),
                  ],
                ].join(' · '),
                style: context.text.bodySmall,
              ),
              for (final n in notes) ...[const SizedBox(height: 8), Text(n, style: context.text.bodySmall?.copyWith(color: c.ink2))],
            ],
          ),
        ),
      ),
    );
  }
}

/// /account/saved-posts: blog posts the reader saved, newest first.
class SavedBlogPostsScreen extends ConsumerStatefulWidget {
  const SavedBlogPostsScreen({super.key});

  @override
  ConsumerState<SavedBlogPostsScreen> createState() => _SavedBlogPostsScreenState();
}

class _SavedBlogPostsScreenState extends ConsumerState<SavedBlogPostsScreen> {
  // a new key reloads the list, after a post was opened (and maybe unsaved there)
  var _round = 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final size = ref.watch(settingsProvider).blogPageSize;
    final repo = ref.watch(blogCommunityProvider);
    return AccountPage(
      title: l.blogSavedPosts,
      icon: 'saved',
      body: PagedList(
        queryKey: _round,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        load: (page) => repo.saved(page: page, size: size),
        itemBuilder: (context, post) => BlogCardTile(
          post,
          onTap: () async {
            await context.push('/blog/${post.slug}');
            if (mounted) setState(() => _round++);
          },
        ),
        empty: EmptyState(icon: QjIcons.bookmark, title: l.blogSavedEmpty, message: l.blogSavedEmptyBody),
      ),
    );
  }
}

/// The weekly blog email, on the notification settings page. It needs a verified email address.
class BlogNewsletterCard extends ConsumerStatefulWidget {
  const BlogNewsletterCard({super.key});

  @override
  ConsumerState<BlogNewsletterCard> createState() => _BlogNewsletterCardState();
}

class _BlogNewsletterCardState extends ConsumerState<BlogNewsletterCard> {
  bool? _on;
  var _busy = false;

  Future<void> _set(bool on) async {
    final l = context.l10n;
    setState(() {
      _busy = true;
      _on = on;
    });
    try {
      final n = await ref.read(blogCommunityProvider).setNewsletter(on);
      if (!mounted) return;
      setState(() => _on = n.subscribed);
      showMessage(context, n.subscribed ? l.blogNewsletterOn : l.blogNewsletterOff);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _on = !on);
      showMessage(context, e.formMessage);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // a failed load shows nothing here: the rest of the page still works
    final n = ref.watch(blogNewsletterProvider).value;
    if (n == null) return const SizedBox.shrink();
    final email = n.email;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: email == null
          ? ListTile(
              title: Text(l.blogNewsletter, style: context.text.titleSmall),
              subtitle: Text(l.blogNewsletterNeedsEmail, style: context.text.bodySmall),
              trailing: TextButton(onPressed: () => context.push('/account/contact'), child: Text(l.commonVerify)),
            )
          : SwitchListTile(
              title: Text(l.blogNewsletter, style: context.text.titleSmall),
              subtitle: Text(l.blogNewsletterBody(email), style: context.text.bodySmall),
              value: _on ?? n.subscribed,
              onChanged: _busy ? null : _set,
            ),
    );
  }
}
