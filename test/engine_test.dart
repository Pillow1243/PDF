import 'package:bargon/core/engine/fake_pdf_engine.dart';
import 'package:bargon/core/engine/pdf_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FakePdfEngine', () {
    late FakePdfEngine engine;

    setUp(() => engine = FakePdfEngine());

    test('fixture corpus is non-empty', () {
      expect(engine.documents, isNotEmpty);
    });

    test('open by path returns the document', () async {
      final doc = await engine.open('/fixtures/sample.pdf');
      expect(doc.title, 'Bargon sample');
      expect(doc.pageCount, 5);
    });

    test('open unknown path throws PdfOpenException', () async {
      expect(
        () => engine.open('/fixtures/nope.pdf'),
        throwsA(isA<PdfOpenException>()),
      );
    });

    test('pageCount matches the document', () async {
      final doc = await engine.open('/fixtures/single.pdf');
      expect(await engine.pageCount(doc), 1);
    });

    test('pageText returns text for valid pages', () async {
      final doc = await engine.open('/fixtures/sample.pdf');
      final text = await engine.pageText(doc, 0);
      expect(text, contains('Bargon sample document'));
    });

    test('pageText returns empty for out-of-range pages', () async {
      final doc = await engine.open('/fixtures/single.pdf');
      expect(await engine.pageText(doc, 99), '');
      expect(await engine.pageText(doc, -1), '');
    });

    test('outline returns entries for the sample', () async {
      final doc = await engine.open('/fixtures/sample.pdf');
      final outline = await engine.outline(doc);
      expect(outline, isNotEmpty);
    });

    test('metadata carries title and author', () async {
      final doc = await engine.open('/fixtures/sample.pdf');
      final meta = await engine.metadata(doc);
      expect(meta.title, 'Bargon sample');
      expect(meta.author, 'Byte Force');
    });

    test('renderPage returns bytes', () async {
      final doc = await engine.open('/fixtures/sample.pdf');
      final bytes = await engine.renderPage(doc, 0);
      expect(bytes, isNotEmpty);
    });
  });
}
