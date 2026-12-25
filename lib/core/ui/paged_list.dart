import 'package:material_ui/material_ui.dart';

import '../ads/banner_ads.dart';
import 'motion.dart';
import 'widgets.dart';
import '../../l10n/l10n.dart';

typedef PageLoader<T> = Future<(List<T>, int total)> Function(int page);

/// An endless list over a paged API (page + total in meta): loads the next page near the end,
/// pull to refresh, and the shared loading / empty / error states. Change [queryKey] to start over.
/// Cards sit two or three across on wide screens; grouped lists and lists without a gap keep one column.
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
    this.adPlace,
    this.adEvery,
    this.footer,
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

  /// Where this list is in the shared ad list (AD_PLACES); needed with [adEvery].
  final String? adPlace;

  /// One ad after every [adEvery] items (feedEveryProvider); null for no ads.
  final int? adEvery;

  /// Shown under the last page, and under [empty] when nothing matched (e.g. ads from nearby cities).
  final Widget? footer;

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
    } on Object catch (e, st) {
      // the error state only says "something went wrong": keep the cause in the debug log
      debugPrint('PagedList page ${_page + 1} failed: $e\n$st');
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

  Widget _row(BuildContext context, int row, int columns) {
    final from = row * columns;
    final cells = [for (var i = from; i < from + columns; i++) i < _items.length ? _section(context, i) : const SizedBox.shrink()];
    Widget item = columns == 1
        ? cells.single
        : IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, cell) in cells.indexed) ...[if (i > 0) SizedBox(width: widget.separator), Expanded(child: cell)],
              ],
            ),
          );
    // the first screenful rises in; the rest is just there when scrolled to
    if (row < 8) item = Rise(index: row, child: item);
    final every = widget.adEvery;
    // same spots as feedAdPositions: every n-th item, never after the last one loaded
    if (every == null) return item;
    final adAfter = [for (var i = from; i < from + columns; i++) i].where((i) => (i + 1) % every == 0 && i < _items.length - 1).firstOrNull;
    if (adAfter == null) return item;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        item,
        BannerSlot(widget.adPlace ?? '', nth: (adAfter + 1) ~/ every - 1, top: widget.separator),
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
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) =>
        _list(context, widget.sectionOf != null || widget.separator == 0 || box.maxWidth < 600 ? 1 : (box.maxWidth < 1000 ? 2 : 3)),
  );

  Widget _list(BuildContext context, int columns) {
    final firstLoad = _items.isEmpty;
    final footer = widget.footer;
    final emptyWithFooter = firstLoad && footer != null && _error == null && !_loading && _page > 0;
    final Widget? state = firstLoad
        ? (_error != null
              ? ErrorState(error: _error!, onRetry: _next)
              : _loading || _page == 0
              ? Padding(
                  padding: widget.padding,
                  child: SkeletonCards(label: context.l10n.commonLoading, count: 4 * columns, columns: columns),
                )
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
            if (emptyWithFooter) ...[
              SliverToBoxAdapter(child: widget.empty),
              SliverToBoxAdapter(child: footer),
            ] else if (state != null)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(padding: const EdgeInsets.only(bottom: 48), child: state),
              )
            else ...[
              SliverPadding(
                padding: widget.padding,
                sliver: SliverList.separated(
                  itemCount: (_items.length / columns).ceil(),
                  itemBuilder: (context, row) => _row(context, row, columns),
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
                      ? const SizedBox(height: 48, child: LoadingState(small: true))
                      : !_hasMore && footer != null
                      ? footer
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
