import 'dart:typed_data';

import 'pdf_engine.dart';

/// Phase 0 engine: deterministic synthetic documents so the Library and
/// Viewer are finished before native code lands. Every method returns real
/// data (text, outlines, metadata); rendering is a drawn page, not a mock
/// screen. Replaced by the PDFium-backed engine in Phase 1 behind the same
/// [PdfEngine] interface.
class FakePdfEngine implements PdfEngine {
  FakePdfEngine({List<PdfDocument>? documents}) : _documents = documents ?? _fixtureDocs();

  final List<PdfDocument> _documents;

  /// The fixture corpus shown in the Library.
  static List<PdfDocument> _fixtureDocs() => [
        PdfDocument(
          id: 'sample',
          path: '/fixtures/sample.pdf',
          title: 'Bargon sample',
          author: 'Byte Force',
          pageCount: 5,
          sizeBytes: 2341,
          modified: DateTime(2026, 11, 20, 10, 30),
          favourite: true,
          folder: 'Work',
          tags: ['fixture', 'sample'],
          lastPage: 2,
        ),
        PdfDocument(
          id: 'single',
          path: '/fixtures/single.pdf',
          title: 'Single page',
          author: 'Byte Force',
          pageCount: 1,
          sizeBytes: 797,
          modified: DateTime(2026, 11, 20, 10, 31),
          tags: ['fixture'],
        ),
        PdfDocument(
          id: 'persian',
          path: '/fixtures/persian.pdf',
          title: 'سند نمونه برگون',
          author: 'Byte Force',
          pageCount: 1,
          sizeBytes: 855,
          modified: DateTime(2026, 11, 20, 10, 32),
          folder: 'Work',
          tags: ['fixture', 'persian'],
        ),
        PdfDocument(
          id: 'contract',
          path: '/fixtures/contract.pdf',
          title: 'Services agreement',
          author: 'Byte Force Legal',
          pageCount: 12,
          sizeBytes: 184_320,
          modified: DateTime(2026, 10, 2, 9, 15),
          folder: 'Legal',
          tags: ['contract'],
          lastPage: 7,
        ),
        PdfDocument(
          id: 'invoice',
          path: '/fixtures/invoice.pdf',
          title: 'Invoice 2026-0142',
          author: 'Byte Force',
          pageCount: 2,
          sizeBytes: 48_112,
          modified: DateTime(2026, 11, 28, 14, 5),
          folder: 'Finance',
          tags: ['invoice'],
        ),
        PdfDocument(
          id: 'notes',
          path: '/fixtures/notes.pdf',
          title: 'Meeting notes',
          author: 'Byte Force',
          pageCount: 8,
          sizeBytes: 96_004,
          modified: DateTime(2026, 11, 30, 16, 40),
          tags: ['notes'],
          lastPage: 3,
        ),
      ];

  /// All fixture documents (Library source).
  List<PdfDocument> get documents => List.unmodifiable(_documents);

  static const _pageText = {
    'sample': [
      'Bargon sample document\nPage one of the fixture corpus.\nThe quick brown fox jumps over the lazy dog.',
      'Second page\nMerge, split, rotate and compress all run\nagainst this file in the test suite.',
      'Third page\nA calm error is better than a crash.\nMalformed input must never take the app down.',
      'Fourth page\nOffline first. No account, no ads, no telemetry.\nYour documents never leave the device.',
      'Fifth page\nEnd of the sample fixture.\nPaper, kept in order.',
    ],
    'single': ['Single page fixture.\nUsed by widget tests for the viewer.'],
    'persian': ['سند نمونه برگون\nصفحه اول\nمتن فارسی برای آزمایش'],
    'contract': [
      'Services agreement\n1. Scope of work\nThe provider agrees to deliver the services described in this agreement.',
      '2. Term\nThis agreement begins on the date of signature and continues until completion.',
      '3. Fees\nFees are payable within thirty days of invoice.',
    ],
    'invoice': [
      'Invoice 2026-0142\nDesign and engineering, November 2026.\nTotal due: 4,200.00',
      'Payment details\nBank transfer. Thank you for your business.',
    ],
    'notes': [
      'Meeting notes\nAgenda: roadmap, hiring, release train.',
      'Decisions\nShip the shell first. Goldens before features.',
    ],
  };

  @override
  Future<PdfDocument> open(String path) async {
    for (final doc in _documents) {
      if (doc.path == path) return doc;
    }
    throw PdfOpenException(path, 'not found');
  }

  @override
  Future<int> pageCount(PdfDocument doc) async => doc.pageCount;

  @override
  Future<Uint8List> renderPage(PdfDocument doc, int page, {double scale = 2.0}) async {
    // Phase 0 renders pages as drawn widgets in the Viewer; the byte path is
    // exercised by tests with a 1x1 PNG placeholder.
    return Uint8List.fromList([0x89, 0x50, 0x4E, 0x47]);
  }

  @override
  Future<String> pageText(PdfDocument doc, int page) async {
    final pages = _pageText[doc.id];
    if (pages == null || page < 0 || page >= pages.length) return '';
    return pages[page];
  }

  @override
  Future<List<PdfOutlineEntry>> outline(PdfDocument doc) async {
    if (doc.id == 'sample') {
      return const [
        PdfOutlineEntry('Introduction', 0),
        PdfOutlineEntry('Fixture corpus', 1),
        PdfOutlineEntry('Offline promise', 3),
      ];
    }
    if (doc.id == 'contract') {
      return const [
        PdfOutlineEntry('Scope of work', 0),
        PdfOutlineEntry('Term', 1),
        PdfOutlineEntry('Fees', 2),
      ];
    }
    return const [];
  }

  @override
  Future<PdfMetadata> metadata(PdfDocument doc) async => PdfMetadata(
        title: doc.title,
        author: doc.author,
        producer: 'Bargon fixture generator',
        creator: 'Bargon',
        pdfVersion: '1.4',
        encrypted: doc.encrypted,
        pageSize: 'A4',
        fontCount: 1,
        imageCount: 0,
        attachmentCount: 0,
      );
}
