import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quikjob/features/jobs/job_text.dart';

/// Blocks as plain data, in the shape of the web test (`kind`, `lines`/`items`).
List<Map<String, Object>> _shape(String raw) => [
  for (final b in parseJobText(raw))
    {
      'kind': b.bullets ? 'ul' : 'p',
      b.bullets ? 'items' : 'lines': [
        for (final l in b.lines) [for (final r in l) (r.text, r.bold)],
      ],
    },
];

void main() {
  // the cases of web/src/lib/jobs/job-text.test.ts
  group('job text', () {
    test('makes paragraphs, line breaks, bullets and bold', () {
      expect(_shape('Hello **team**\nsecond line\r\n\r\n- one\n* two\n• three\nafter'), [
        {
          'kind': 'p',
          'lines': [
            [('Hello ', false), ('team', true)],
            [('second line', false)],
          ],
        },
        {
          'kind': 'ul',
          'items': [
            [('one', false)],
            [('two', false)],
            [('three', false)],
          ],
        },
        {
          'kind': 'p',
          'lines': [
            [('after', false)],
          ],
        },
      ]);
    });

    test('keeps an unpaired ** and a bold line start as text, not a bullet', () {
      expect(_shape('**Pay:** 2 ** 3'), [
        {
          'kind': 'p',
          'lines': [
            [('Pay:', true), (' 2 ** 3', false)],
          ],
        },
      ]);
    });

    test('turns old site HTML and escaped text back into the same blocks', () {
      expect(_shape('<p>Join <b>us</b> &amp; grow</p><ul><li>Rock&#x27;n</li><li>roll</li></ul>'), [
        {
          'kind': 'p',
          'lines': [
            [('Join ', false), ('us', true), (' & grow', false)],
          ],
        },
        {
          'kind': 'ul',
          'items': [
            [("Rock'n", false)],
            [('roll', false)],
          ],
        },
      ]);
      expect(_shape('a &amp;lt; b'), [
        {
          'kind': 'p',
          'lines': [
            [('a &lt; b', false)],
          ],
        },
      ]);
    });

    test('escaped markup comes out as plain text (the web JSON-LD case)', () {
      expect(_shape('&lt;script&gt;alert(1)&lt;/script&gt;\n- **<img src=x onerror=a()>**'), [
        {
          'kind': 'p',
          'lines': [
            [('<script>alert(1)</script>', false)],
          ],
        },
        {
          'kind': 'ul',
          'items': [
            [('<img src=x onerror=a()>', true)],
          ],
        },
      ]);
    });
  });

  testWidgets('JobText shows bold, bullets and paragraphs without the markers', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: JobText('Hello **team**\nnext\n\n- one\n- two'))));
    final rich = tester.widgetList<RichText>(find.byType(RichText)).map((r) => r.text.toPlainText()).toList();
    expect(rich, containsAll(['Hello team\nnext', 'one', 'two']));
    expect(rich.where((t) => t.contains('**') || t.startsWith('- ')), isEmpty);
    expect(find.text('•  '), findsNWidgets(2));
    final para = tester.widgetList<RichText>(find.byType(RichText)).firstWhere((r) => r.text.toPlainText().startsWith('Hello'));
    final bold = <String>[];
    para.text.visitChildren((s) {
      if (s is TextSpan && s.style?.fontWeight == FontWeight.w700) bold.add(s.text!);
      return true;
    });
    expect(bold, ['team']);
  });
}
