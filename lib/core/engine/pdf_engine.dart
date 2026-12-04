import 'dart:typed_data';

/// The PDF engine abstraction. No UI code may call PDFium directly; every
/// feature goes through this interface. PDFium today, QPDF and the writer
/// layer slot in behind the same surface later.
///
/// Phase 0 ships [FakePdfEngine] so the UI is finished before native code
/// lands. The interface is the contract Phases 1-5 build against.
abstract class PdfEngine {
  /// Open a document by path. Throws [PdfOpenException] on failure; a
  /// malformed file must never crash the app.
  Future<PdfDocument> open(String path);

  Future<int> pageCount(PdfDocument doc);

  /// Render one page. [scale] is pixels per point (1.0 = 72 dpi).
  Future<Uint8List> renderPage(PdfDocument doc, int page, {double scale = 2.0});

  /// Extract the text of one page (empty string for scanned pages).
  Future<String> pageText(PdfDocument doc, int page);

  Future<List<PdfOutlineEntry>> outline(PdfDocument doc);

  Future<PdfMetadata> metadata(PdfDocument doc);
}

class PdfOpenException implements Exception {
  PdfOpenException(this.path, this.reason);
  final String path;
  final String reason;
  @override
  String toString() => 'PdfOpenException($path): $reason';
}

class PdfDocument {
  const PdfDocument({
    required this.id,
    required this.path,
    required this.title,
    required this.author,
    required this.pageCount,
    required this.sizeBytes,
    required this.modified,
    this.encrypted = false,
    this.favourite = false,
    this.folder,
    this.tags = const [],
    this.lastPage = 0,
  });

  final String id;
  final String path;
  final String title;
  final String author;
  final int pageCount;
  final int sizeBytes;
  final DateTime modified;
  final bool encrypted;
  final bool favourite;
  final String? folder;
  final List<String> tags;
  final int lastPage;

  PdfDocument copyWith({
    bool? favourite,
    String? folder,
    List<String>? tags,
    int? lastPage,
  }) =>
      PdfDocument(
        id: id,
        path: path,
        title: title,
        author: author,
        pageCount: pageCount,
        sizeBytes: sizeBytes,
        modified: modified,
        encrypted: encrypted,
        favourite: favourite ?? this.favourite,
        folder: folder ?? this.folder,
        tags: tags ?? this.tags,
        lastPage: lastPage ?? this.lastPage,
      );
}

class PdfOutlineEntry {
  const PdfOutlineEntry(this.title, this.page, {this.children = const []});
  final String title;
  final int page;
  final List<PdfOutlineEntry> children;
}

class PdfMetadata {
  const PdfMetadata({
    this.title,
    this.author,
    this.producer,
    this.creator,
    this.pdfVersion,
    this.encrypted = false,
    this.pageSize,
    this.fontCount = 0,
    this.imageCount = 0,
    this.attachmentCount = 0,
  });

  final String? title;
  final String? author;
  final String? producer;
  final String? creator;
  final String? pdfVersion;
  final bool encrypted;
  final String? pageSize;
  final int fontCount;
  final int imageCount;
  final int attachmentCount;
}
