import 'package:material_ui/material_ui.dart';

/// Job text formatting, a 1:1 port of web `lib/jobs/job-text.ts` (parseJobText):
///   blank line        → new paragraph
///   "- ", "* " or "• " at a line start → bullet
///   **words**         → bold
///   single line break → line break
/// The text is never treated as HTML: [JobText] renders the parsed blocks as plain Text spans.

/// One run of text in a line.
typedef JobRun = ({String text, bool bold});

/// One line: runs of text.
typedef JobLine = List<JobRun>;

/// A paragraph (`lines`) or a bullet list (`items`).
class JobBlock {
  JobBlock.p(JobLine line) : bullets = false, lines = [line];
  JobBlock.ul(JobLine item) : bullets = true, lines = [item];

  final bool bullets;
  final List<JobLine> lines;
}

final _bullet = RegExp(r'^\s*[-*•]\s+');
// Old site jobs can hold a few HTML tags (imports) and were HTML-escaped on save, so those are turned back into text.
final _oldTag = RegExp(r'<\/?(?:p|br|li|ul|ol|strong|b|em|i|u|div|span|h[1-6])\b[^>]*>', caseSensitive: false);
const _entities = {'lt': '<', 'gt': '>', 'quot': '"', 'apos': "'", 'nbsp': ' ', '#39': "'", '#x27': "'", '#47': '/', '#x2F': '/', '#x2f': '/'};

String _fromOldHtml(String text) {
  if (_oldTag.hasMatch(text)) {
    text = text
        .replaceAll(RegExp(r'<br\s*\/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<li\b[^>]*>', caseSensitive: false), '\n- ')
        .replaceAll(RegExp(r'<\/(?:p|div|ul|ol|h[1-6])>', caseSensitive: false), '\n\n')
        .replaceAll(RegExp(r'<\/?(?:strong|b)\b[^>]*>', caseSensitive: false), '**')
        .replaceAll(RegExp(r'<[^>]*>'), '');
  }
  // &amp; last, so "&amp;lt;" stays the text "&lt;"
  return text
      .replaceAllMapped(RegExp(r'&(lt|gt|quot|apos|nbsp|#39|#x27|#47|#x2f);', caseSensitive: false), (m) {
        final k = m[1]!;
        return _entities[k] ?? _entities[k.toLowerCase()] ?? m[0]!;
      })
      .replaceAll('&amp;', '&');
}

final _boldPair = RegExp(r'\*\*([^*\n]+?)\*\*');

/// Same as JS `split` with a capture group: every odd run is bold. Empty runs are dropped.
JobLine _parseLine(String line) {
  final runs = <JobRun>[];
  var at = 0;
  for (final m in _boldPair.allMatches(line)) {
    runs.add((text: line.substring(at, m.start), bold: false));
    runs.add((text: m[1]!, bold: true));
    at = m.end;
  }
  runs.add((text: line.substring(at), bold: false));
  return runs.where((r) => r.text.isNotEmpty).toList();
}

List<JobBlock> parseJobText(String raw) {
  final blocks = <JobBlock>[];
  for (final chunk in _fromOldHtml(raw.replaceAll(RegExp(r'\r\n?'), '\n')).split(RegExp(r'\n[ \t]*\n'))) {
    JobBlock? last;
    for (final line in chunk.split('\n')) {
      if (line.trim().isEmpty) continue;
      final bullet = _bullet.hasMatch(line);
      final runs = _parseLine(bullet ? line.replaceFirst(_bullet, '') : line.trim());
      if (last != null && last.bullets == bullet) {
        last.lines.add(runs);
      } else {
        last = bullet ? JobBlock.ul(runs) : JobBlock.p(runs);
        blocks.add(last);
      }
    }
  }
  return blocks;
}

/// A job's description (or requirements, benefits…) with its small formatting set. Plain Text spans: nothing is read as HTML.
class JobText extends StatelessWidget {
  const JobText(this.text, {super.key, this.style});
  final String text;
  final TextStyle? style;

  static TextSpan _line(JobLine line) => TextSpan(
    children: [
      for (final r in line)
        TextSpan(
          text: r.text,
          style: r.bold ? const TextStyle(fontWeight: FontWeight.w700) : null,
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final blocks = parseJobText(text);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, b) in blocks.indexed)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
            child: b.bullets
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final item in b.lines)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('•  ', style: style),
                              Expanded(child: Text.rich(_line(item), style: style)),
                            ],
                          ),
                        ),
                    ],
                  )
                : Text.rich(
                    TextSpan(
                      children: [
                        for (final (j, l) in b.lines.indexed) ...[if (j > 0) const TextSpan(text: '\n'), _line(l)],
                      ],
                    ),
                    style: style,
                  ),
          ),
      ],
    );
  }
}
