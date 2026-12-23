import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/ads/banner_ads.dart';
import '../../core/ui/qj_icon.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets.dart';
import '../../l10n/l10n.dart';
import '../ads/ad_card.dart' show AdPhoto;
import '../info/gov_notice.dart';
import 'blog_list_screen.dart';
import 'blog_repository.dart';

/// One blog post (prototype #/blog/:slug, web `/blog/<slug>`): cover, byline, the article, FAQ, tags and read next.
class BlogPostScreen extends ConsumerWidget {
  const BlogPostScreen({super.key, required this.slug});
  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final post = ref.watch(blogPostProvider(slug));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: context.l10n.commonBack,
          onPressed: () => context.canPop() ? context.pop() : context.go('/blog'),
          icon: const QjIcon(QjIcons.arrowL, size: 22),
        ),
      ),
      body: AsyncBody<BlogPostDetail>(value: post, onRetry: () => ref.invalidate(blogPostProvider(slug)), data: (d) => _Body(d)),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body(this.d);
  final BlogPostDetail d;

  /// Our own paths (/jobs/..., /blog/...) open in the app; http(s), mailto and tel (all the API allows) open outside.
  Future<bool> _open(BuildContext context, String url) async {
    if (url.startsWith('/') && !url.startsWith('//')) {
      unawaited(context.push(url));
      return true;
    }
    final uri = Uri.tryParse(url);
    if (uri == null || !const {'http', 'https', 'mailto', 'tel'}.contains(uri.scheme)) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final p = d.card;
    final c = context.qj;
    return ListView(
      padding: const EdgeInsets.only(bottom: 32),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (p.category != null) ...[
                ActionChip(label: Text(p.category!.name), onPressed: () => context.push('/blog/category/${p.category!.slug}')),
                const SizedBox(height: 8),
              ],
              Semantics(header: true, child: Text(p.title, style: context.text.headlineSmall)),
              if (p.excerpt.isNotEmpty) ...[const SizedBox(height: 8), Text(p.excerpt, style: context.text.bodyLarge?.copyWith(color: c.ink2))],
              const SizedBox(height: 10),
              Text('${blogByline(p)} · ${context.l10n.blogReads(p.viewCount)}', style: context.text.bodySmall),
            ],
          ),
        ),
        if (p.coverUrl != null) AspectRatio(aspectRatio: 16 / 9, child: AdPhoto(p.coverUrl)),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // the API sanitizes every body on write (a fixed tag allowlist, no scripts, styles or event attributes)
              HtmlWidget(
                d.bodyHtml,
                textStyle: context.text.bodyLarge?.copyWith(color: c.ink2),
                onTapUrl: (url) => _open(context, url),
              ),
              if (d.faq.isNotEmpty) ...[
                _Heading(context.l10n.blogFaq),
                for (final f in d.faq)
                  ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    title: Text(f.question, style: context.text.titleSmall),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    childrenPadding: const EdgeInsets.only(bottom: 12),
                    children: [Text(f.answer, style: context.text.bodyMedium)],
                  ),
              ],
              if (d.govSource case final src?) ...[const SizedBox(height: 20), GovNotice(src)],
              if (p.tags.isNotEmpty) ...[
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final t in p.tags)
                      ActionChip(
                        label: Text('#${t.name}'),
                        onPressed: () => context.push(Uri(path: '/blog', queryParameters: {'tag': t.slug}).toString()),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: c.cobalt50,
                    child: Text(
                      p.authorName.isEmpty ? '?' : p.authorName.characters.first.toUpperCase(),
                      style: TextStyle(color: c.cobalt, fontWeight: FontWeight.w700),
                    ),
                  ),
                  title: Text(p.authorName, style: context.text.titleSmall),
                  subtitle: Text(context.l10n.blogWrittenBy, style: context.text.bodySmall),
                ),
              ),
            ],
          ),
        ),
        if (d.related.isNotEmpty) ...[
          Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _Heading(context.l10n.blogReadNext)),
          SizedBox(
            height: MediaQuery.textScalerOf(context).scale(300),
            child: ListView.separated(
              clipBehavior: Clip.none,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: d.related.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => BlogCardTile(d.related[i], width: 260),
            ),
          ),
        ],
        // the end of the article: the only spot for an ad on this screen
        const BannerSlot(top: 24),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 24, bottom: 10),
    child: Semantics(header: true, child: Text(text, style: context.text.titleLarge)),
  );
}
