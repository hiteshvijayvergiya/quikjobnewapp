import 'package:material_ui/material_ui.dart';

import '../ads/banner_ads.dart';
import 'widgets.dart';
import '../../l10n/l10n.dart';

typedef PageLoader<T> = Future<(List<T>, int total)> Function(int page);

/// An endless list over a paged API (page + total in meta): loads the next page near the end,
/// pull to refresh, and the shared loading / empty / error states. Change [queryKey] to start over.
class PagedList<T> extends StatefulWidget {
  const PagedList({
    super.key,
    required this.queryKey,
    required this.load,
    required this.itemBuilder,
    required this.empty,
    this.header,
    this.padding = const EdgeInsets.fromLTRB(16, 0, 16, 24),
    this.separator = 12,
    this.sectionOf,
    this.adEvery,
  });

  final Object queryKey;
  final PageLoader<T> load;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final Widget empty;
  final Widget? header;
  final EdgeInsets padding;
  final double separator;

  /// Optional group name per item (e.g. Today / Earlier); a heading shows where it changes. Items come sorted by it.
  final String Function(T item)? sectionOf;

  /// One banner after every [adEvery] items (appBannerProvider's feedEvery); null for no ads.
  final int? adEvery;

  @override
  State<PagedList<T>> createState() => _PagedListState<T>();
}

class _PagedListState<T> extends State<PagedList<T>> {
  final _items = <T>[];
  var _page = 0;
  var _total = 0;
  var _loading = false;
  Object? _error;

  // Answers from an older query are dropped when they arrive after a new one started.
  var _generation = 0;

  bool get _hasMore => _page == 0 || _items.length < _total;

  @override
  void initState() {
    super.initState();
    _next();
  }

  @override
  void didUpdateWidget(PagedList<T> old) {
    super.didUpdateWidget(old);
    if (old.queryKey != widget.queryKey) _restart();
  }

  void _restart() {
    _generation++;
    setState(() {
      _items.clear();
      _page = 0;
      _total = 0;
      _error = null;
      _loading = false;
    });
    _next();
  }

  Future<void> _next() async {
    if (_loading || !_hasMore) return;
    final gen = _generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final (rows, total) = await widget.load(_page + 1);
      if (!mounted || gen != _generation) return;
      setState(() {
        _items.addAll(rows);
        _total = rows.isEmpty ? _items.length : total;
        _page++;
      });
    } on Object catch (e) {
      if (mounted && gen == _generation) setState(() => _error = e);
    } finally {
      if (mounted && gen == _generation) setState(() => _loading = false);
    }
  }

  Future<void> _refresh() async {
    _restart();
    // keep the pull indicator until the first page is back
    while (mounted && _loading) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  Widget _item(BuildContext context, int i) {
    final every = widget.adEvery;
    final item = _section(context, i);
    // same spots as feedAdPositions: every n-th item, never after the last one loaded
    if (every == null || (i + 1) % every != 0 || i >= _items.length - 1) return item;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        item,
        BannerSlot(top: widget.separator),
      ],
    );
  }

  Widget _section(BuildContext context, int i) {
    final child = widget.itemBuilder(context, _items[i]);
    final sectionOf = widget.sectionOf;
    if (sectionOf == null) return child;
    final section = sectionOf(_items[i]);
    if (i > 0 && sectionOf(_items[i - 1]) == section) return child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(top: i == 0 ? 0 : 8, bottom: 8),
          child: Semantics(header: true, child: Text(section, style: Theme.of(context).textTheme.titleSmall)),
        ),
        child,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final firstLoad = _items.isEmpty;
    final Widget? state = firstLoad
        ? (_error != null
              ? ErrorState(error: _error!, onRetry: _next)
              : _loading || _page == 0
              ? const LoadingState()
              : widget.empty)
        : null;

    return RefreshIndicator(
      onRefresh: _refresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (n.metrics.extentAfter < 600 && _error == null) _next();
          return false;
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            if (widget.header != null) SliverToBoxAdapter(child: widget.header),
            if (state != null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(padding: const EdgeInsets.only(bottom: 48), child: state),
              )
            else ...[
              SliverPadding(
                padding: widget.padding,
                sliver: SliverList.separated(
                  itemCount: _items.length,
                  itemBuilder: (context, i) => _item(context, i),
                  separatorBuilder: (_, _) => SizedBox(height: widget.separator),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: _error != null
                      ? Center(
                          child: TextButton(onPressed: _next, child: Text(context.l10n.commonLoadMoreFailed)),
                        )
                      : _loading
                      ? const SizedBox(height: 48, child: LoadingState())
                      : const SizedBox.shrink(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
