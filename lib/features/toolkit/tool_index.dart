/// The toolkit ledger: every tool in the brief, group A-N, with its phase.
/// Group letters are stable; this file is the progress tracker. The Toolkit
/// screen renders this as a typographic index; each entry opens its real
/// specification. Tools land per phase; the index itself is complete in
/// Phase 0 and never lies about what is built.
class ToolEntry {
  const ToolEntry({
    required this.number,
    required this.group,
    required this.verb,
    required this.description,
    required this.phase,
    required this.inputs,
    required this.outputs,
  });

  final int number;
  final String group;
  final String verb;
  final String description;
  final int phase;
  final String inputs;
  final String outputs;
}

const List<ToolEntry> kToolIndex = [
  // A · Library & file management (Phase 2, shell in Phase 0)
  ToolEntry(number: 1, group: 'A', verb: 'Browse', description: 'Real-thumbnail library with list and grid, sort, filters, tags, favourites, folders, collections.', phase: 2, inputs: 'Documents on device', outputs: 'Library view'),
  ToolEntry(number: 2, group: 'A', verb: 'Import', description: 'Import via the Storage Access Framework, share target, multi-select batch.', phase: 2, inputs: 'Files from device', outputs: 'Library documents'),
  ToolEntry(number: 3, group: 'A', verb: 'Import from Drive', description: 'Optional Drive and Dropbox import through the platform picker.', phase: 2, inputs: 'Cloud files', outputs: 'Library documents'),
  ToolEntry(number: 4, group: 'A', verb: 'Resume', description: 'Recents with last-page and scroll memory.', phase: 0, inputs: 'Opened documents', outputs: 'Resume position'),
  ToolEntry(number: 5, group: 'A', verb: 'Organise files', description: 'Rename, move, copy, duplicate, delete, 30-day Recycle Bin, restore.', phase: 2, inputs: 'Library documents', outputs: 'Organised library'),
  ToolEntry(number: 6, group: 'A', verb: 'Search library', description: 'Search by filename and full text across documents.', phase: 2, inputs: 'Query', outputs: 'Matching documents'),
  ToolEntry(number: 7, group: 'A', verb: 'Storage', description: 'Storage dashboard with per-folder sizes and optimisation suggestions.', phase: 2, inputs: 'Device storage', outputs: 'Size report'),
  ToolEntry(number: 8, group: 'A', verb: 'Export', description: 'Export, share or save to a chosen folder.', phase: 2, inputs: 'Library documents', outputs: 'Files elsewhere'),
  ToolEntry(number: 9, group: 'A', verb: 'Properties', description: 'Inspector: pages, size, producer, version, encryption, fonts, images, attachments, permissions, metadata.', phase: 2, inputs: 'A document', outputs: 'Property sheet'),
  ToolEntry(number: 10, group: 'A', verb: 'Vault', description: 'PIN and biometric private vault.', phase: 2, inputs: 'Documents', outputs: 'Locked documents'),
  ToolEntry(number: 11, group: 'A', verb: 'Name outputs', description: 'Collision-safe human-readable output filenames.', phase: 1, inputs: 'Tool outputs', outputs: 'Filenames'),
  // B · Viewing & reading (Phase 2, shell in Phase 0)
  ToolEntry(number: 12, group: 'B', verb: 'Read', description: 'PDFium viewer: continuous, single, two-page spread; pinch to 800%; instant jump.', phase: 0, inputs: 'A document', outputs: 'Rendered pages'),
  ToolEntry(number: 13, group: 'B', verb: 'Select text', description: 'Text selection and copy at word, line and block granularity.', phase: 2, inputs: 'A document', outputs: 'Copied text'),
  ToolEntry(number: 14, group: 'B', verb: 'Find in document', description: 'In-document search with highlights, hit list, case and whole-word.', phase: 0, inputs: 'Query', outputs: 'Matches'),
  ToolEntry(number: 15, group: 'B', verb: 'Navigate', description: 'Outline, thumbnail sidebar, page-label navigation, go-to-page.', phase: 0, inputs: 'A document', outputs: 'Position'),
  ToolEntry(number: 16, group: 'B', verb: 'Reading modes', description: 'Night, sepia and invert modes, brightness dimmer, reading ruler.', phase: 2, inputs: 'A document', outputs: 'Reading view'),
  ToolEntry(number: 17, group: 'B', verb: 'Crop margins', description: 'Crop-margins reading view for scans.', phase: 2, inputs: 'A document', outputs: 'Reading view'),
  ToolEntry(number: 18, group: 'B', verb: 'Reflow', description: 'Text-reflow article mode.', phase: 2, inputs: 'A document', outputs: 'Article view'),
  ToolEntry(number: 19, group: 'B', verb: 'Read aloud', description: 'On-device read-aloud with speed, language, sleep timer and follow highlight.', phase: 2, inputs: 'A document', outputs: 'Audio'),
  ToolEntry(number: 20, group: 'B', verb: 'Present', description: 'Presentation mode: no UI, tap to advance, keep awake.', phase: 2, inputs: 'A document', outputs: 'Slideshow'),
  ToolEntry(number: 21, group: 'B', verb: 'Tabs', description: 'Multi-document tabs.', phase: 2, inputs: 'Documents', outputs: 'Tab bar'),
  ToolEntry(number: 22, group: 'B', verb: 'Orientation', description: 'Rotate, fit, layout lock, RTL reading direction.', phase: 2, inputs: 'A document', outputs: 'Reading view'),
  ToolEntry(number: 23, group: 'B', verb: 'Secure view', description: 'FLAG_SECURE for the vault.', phase: 2, inputs: 'Vault documents', outputs: 'Protected view'),
  ToolEntry(number: 24, group: 'B', verb: 'Remember', description: 'Per-document zoom, rotation and last-page memory.', phase: 2, inputs: 'A document', outputs: 'Saved state'),
  // C · Organise & compose (Phase 1)
  ToolEntry(number: 25, group: 'C', verb: 'Merge', description: 'Merge with drag-reorder, insertion, bookmark keep or strip, generated table of contents.', phase: 1, inputs: 'Two or more PDFs', outputs: 'Merged PDF'),
  ToolEntry(number: 26, group: 'C', verb: 'Split', description: 'Split by range, every N, fixed size, bookmark, blank page, text match, or interactive markers.', phase: 1, inputs: 'A PDF', outputs: 'Split PDFs'),
  ToolEntry(number: 27, group: 'C', verb: 'Extract pages', description: 'Extract selected, odd, even, every-Nth or range-list pages.', phase: 1, inputs: 'A PDF and a selection', outputs: 'Extracted PDF'),
  ToolEntry(number: 28, group: 'C', verb: 'Page manager', description: 'Delete, insert, duplicate and move pages in a thumbnail manager.', phase: 1, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 29, group: 'C', verb: 'Rotate pages', description: 'Rotate pages 90, 180, 270 and arbitrary content rotation with auto-crop.', phase: 1, inputs: 'A PDF', outputs: 'Rotated PDF'),
  ToolEntry(number: 30, group: 'C', verb: 'Reorder', description: 'Reverse, interleave two documents, sort by page size or text.', phase: 1, inputs: 'One or two PDFs', outputs: 'Reordered PDF'),
  ToolEntry(number: 31, group: 'C', verb: 'N-up', description: 'N-up, 2 to 16 pages per sheet, with margins, gutters and cut marks.', phase: 1, inputs: 'A PDF', outputs: 'N-up PDF'),
  ToolEntry(number: 32, group: 'C', verb: 'Booklet', description: 'Booklet and imposition with signatures and correct front and back pairing.', phase: 1, inputs: 'A PDF', outputs: 'Booklet PDF'),
  ToolEntry(number: 33, group: 'C', verb: 'Poster', description: 'Poster and tile print with overlap and alignment marks.', phase: 1, inputs: 'A PDF', outputs: 'Tiled PDF'),
  ToolEntry(number: 34, group: 'C', verb: 'Insert pages', description: 'Insert pages from another file, normalising sizes.', phase: 1, inputs: 'Two PDFs', outputs: 'Combined PDF'),
  ToolEntry(number: 35, group: 'C', verb: 'Blank pages', description: 'Insert and remove blank pages.', phase: 1, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 36, group: 'C', verb: 'Resize pages', description: 'Resize and scale pages to A0-A6, Letter, Legal, Tabloid or custom millimetres, fit, fill or stretch.', phase: 1, inputs: 'A PDF and a size', outputs: 'Resized PDF'),
  ToolEntry(number: 37, group: 'C', verb: 'Crop', description: 'Visual crop per page, crop-all, auto-detect margins, crop-to-content.', phase: 1, inputs: 'A PDF', outputs: 'Cropped PDF'),
  ToolEntry(number: 38, group: 'C', verb: 'Page labels', description: 'Section page labels: i, ii, 1, 2.', phase: 1, inputs: 'A PDF', outputs: 'Labelled PDF'),
  ToolEntry(number: 39, group: 'C', verb: 'Contents', description: 'Generate a table of contents.', phase: 1, inputs: 'A PDF', outputs: 'PDF with contents'),
  ToolEntry(number: 40, group: 'C', verb: 'Portfolio', description: 'PDF portfolio and collection, plus unpack.', phase: 1, inputs: 'Files', outputs: 'Portfolio PDF'),
  // D · Compress & optimise (Phase 3)
  ToolEntry(number: 41, group: 'D', verb: 'Compress', description: 'Four presets plus target-file-size mode with iterative quality search.', phase: 3, inputs: 'A PDF', outputs: 'Compressed PDF'),
  ToolEntry(number: 42, group: 'D', verb: 'Optimise objects', description: 'Per-object control: image DPI, JPEG quality, grayscale and 1-bit CCITT, font subsetting, duplicate and unused object removal.', phase: 3, inputs: 'A PDF', outputs: 'Optimised PDF'),
  ToolEntry(number: 43, group: 'D', verb: 'Repair', description: 'Repair and recover broken PDFs with a loss report.', phase: 3, inputs: 'A broken PDF', outputs: 'Repaired PDF and report'),
  ToolEntry(number: 44, group: 'D', verb: 'Sanitise', description: 'Sanitise before sharing: metadata, XMP, author, GPS, hidden layers, embedded files, form data, comments, JavaScript, revision history.', phase: 3, inputs: 'A PDF', outputs: 'Sanitised PDF'),
  ToolEntry(number: 45, group: 'D', verb: 'Linearise', description: 'Linearise and object-stream optimisation.', phase: 3, inputs: 'A PDF', outputs: 'Linearised PDF'),
  ToolEntry(number: 46, group: 'D', verb: 'PDF/A', description: 'PDF/A-1b, -2b and -3b conversion.', phase: 3, inputs: 'A PDF', outputs: 'PDF/A file'),
  ToolEntry(number: 47, group: 'D', verb: 'PDF/X', description: 'PDF/X-1a and X-4 output with bleed, trim and printer marks.', phase: 3, inputs: 'A PDF', outputs: 'PDF/X file'),
  ToolEntry(number: 48, group: 'D', verb: 'Flatten', description: 'Flatten annotations, forms, layers and transparency.', phase: 3, inputs: 'A PDF', outputs: 'Flattened PDF'),
  ToolEntry(number: 49, group: 'D', verb: 'Dedupe', description: 'Duplicate font and image removal with a before and after size chart.', phase: 3, inputs: 'A PDF', outputs: 'Smaller PDF and chart'),
  ToolEntry(number: 50, group: 'D', verb: 'Recipes', description: 'One-tap recipes for email, print, screen and archive with a size estimate before committing.', phase: 3, inputs: 'A PDF', outputs: 'Recipe PDF'),
  // E · Security, privacy & redaction (Phase 3)
  ToolEntry(number: 51, group: 'E', verb: 'Protect', description: 'AES-256 passwords plus granular permissions: print, copy, edit, annotate, accessibility, form fill, assembly.', phase: 3, inputs: 'A PDF and a password', outputs: 'Encrypted PDF'),
  ToolEntry(number: 52, group: 'E', verb: 'Unlock', description: 'Remove a password the user supplies, for documents they own and can already open.', phase: 3, inputs: 'A PDF and its password', outputs: 'Unlocked PDF'),
  ToolEntry(number: 53, group: 'E', verb: 'Re-encrypt', description: 'Change or upgrade encryption and remove owner restrictions with authority.', phase: 3, inputs: 'A PDF', outputs: 'Re-encrypted PDF'),
  ToolEntry(number: 54, group: 'E', verb: 'Redact', description: 'True redaction: drawn boxes remove text, object content and image pixels; redact-by-search; metadata and hidden-layer scrub; a verification pass proving the text is gone.', phase: 3, inputs: 'A PDF and redactions', outputs: 'Redacted PDF and verification'),
  ToolEntry(number: 55, group: 'E', verb: 'Redact presets', description: 'Presets for emails, phones, IBAN and cards, national IDs, dates and URLs, with regex preview.', phase: 3, inputs: 'A PDF', outputs: 'Redacted PDF'),
  ToolEntry(number: 56, group: 'E', verb: 'Metadata', description: 'Metadata editor and full wipe.', phase: 3, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 57, group: 'E', verb: 'Sign', description: 'PAdES and PKCS#7 signing with an imported certificate, visible appearance, and signature verification with clear states: valid, invalid, expired, modified after signing.', phase: 3, inputs: 'A PDF and a certificate', outputs: 'Signed PDF'),
  ToolEntry(number: 58, group: 'E', verb: 'Timestamps', description: 'Honest offline limits for timestamps and long-term validation.', phase: 3, inputs: 'A signed PDF', outputs: 'Timestamp note'),
  ToolEntry(number: 59, group: 'E', verb: 'Fingerprint', description: 'SHA-256 document integrity fingerprint.', phase: 3, inputs: 'A PDF', outputs: 'Fingerprint'),
  ToolEntry(number: 60, group: 'E', verb: 'Keystore vault', description: 'Keystore-encrypted vault.', phase: 3, inputs: 'Secrets', outputs: 'Encrypted vault'),
  ToolEntry(number: 61, group: 'E', verb: 'Privacy', description: 'Privacy panel with a plain-language data statement and a network kill switch.', phase: 3, inputs: 'Device state', outputs: 'Privacy controls'),
  // F · Editing & annotation (Phase 5)
  ToolEntry(number: 62, group: 'F', verb: 'Edit text', description: 'Add and edit text with full font, size, colour and alignment control and honest font-substitution warnings; white-out and retype.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 63, group: 'F', verb: 'Edit images', description: 'Image insert, move, scale, rotate, crop, opacity and z-order.', phase: 5, inputs: 'A PDF and images', outputs: 'Edited PDF'),
  ToolEntry(number: 64, group: 'F', verb: 'Shapes', description: 'Shapes and lines with fill, stroke, dash and snapping and alignment.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 65, group: 'F', verb: 'Ink', description: 'Pressure-aware ink with eraser and ink-to-shape.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 66, group: 'F', verb: 'Highlight', description: 'Highlight, underline, strikethrough and squiggly in eight colours, with a text-precision mode.', phase: 5, inputs: 'A PDF', outputs: 'Annotated PDF'),
  ToolEntry(number: 67, group: 'F', verb: 'Comment', description: 'Sticky notes, threaded comments, replies, and comment-summary export to PDF, text and CSV.', phase: 5, inputs: 'A PDF', outputs: 'Annotated PDF and summary'),
  ToolEntry(number: 68, group: 'F', verb: 'Stamp', description: 'Stamps: built-in set plus custom stamps and placement presets.', phase: 5, inputs: 'A PDF', outputs: 'Stamped PDF'),
  ToolEntry(number: 69, group: 'F', verb: 'Callouts', description: 'Callouts and labelled arrows.', phase: 5, inputs: 'A PDF', outputs: 'Annotated PDF'),
  ToolEntry(number: 70, group: 'F', verb: 'Measure', description: 'Calibrated measurement tools: distance, perimeter, area, angle.', phase: 5, inputs: 'A PDF', outputs: 'Measurements'),
  ToolEntry(number: 71, group: 'F', verb: 'Watermark', description: 'Watermark, text and image, tiled, position, rotation, opacity, odd, even and ranges; and removal of app-created or simple owned overlays.', phase: 5, inputs: 'A PDF', outputs: 'Watermarked PDF'),
  ToolEntry(number: 72, group: 'F', verb: 'Headers and footers', description: 'Headers and footers with page, pages, date and filename tokens, odd and even variants and cover exclusion.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 73, group: 'F', verb: 'Number pages', description: 'Page numbering and Bates numbering.', phase: 5, inputs: 'A PDF', outputs: 'Numbered PDF'),
  ToolEntry(number: 74, group: 'F', verb: 'Backgrounds', description: 'Backgrounds and borders.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 75, group: 'F', verb: 'Links', description: 'Hyperlink add, edit and remove plus URL auto-detection.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 76, group: 'F', verb: 'Attachments', description: 'Attach and extract embedded files, replace document icon.', phase: 5, inputs: 'A PDF and files', outputs: 'Edited PDF'),
  ToolEntry(number: 77, group: 'F', verb: 'Layers', description: 'Layer (OCG) show, hide, rename, delete, flatten, export layers.', phase: 5, inputs: 'A PDF', outputs: 'Edited PDF'),
  ToolEntry(number: 78, group: 'F', verb: 'Undo', description: 'Undo and redo, 50 steps minimum, with session restore.', phase: 5, inputs: 'Editing session', outputs: 'Restored state'),
  // G · Forms (Phase 5)
  ToolEntry(number: 79, group: 'G', verb: 'Fill forms', description: 'Fill AcroForm fields: text, checkbox, radio, dropdown, list, date, signature, with tab-through flow, autosave and required-field highlighting.', phase: 5, inputs: 'A form PDF', outputs: 'Filled PDF'),
  ToolEntry(number: 80, group: 'G', verb: 'Create fields', description: 'Create fields visually with names, tooltips, required flags, validation (number, email, date, regex) and simple calculations.', phase: 5, inputs: 'A PDF', outputs: 'Form PDF'),
  ToolEntry(number: 81, group: 'G', verb: 'Flatten forms', description: 'Flatten forms; export and import form data (FDF, XFDF, JSON, CSV).', phase: 5, inputs: 'A form PDF', outputs: 'Flattened PDF and data'),
  ToolEntry(number: 82, group: 'G', verb: 'Detect fields', description: 'Auto-detect likely field positions for confirmation.', phase: 5, inputs: 'A PDF', outputs: 'Field suggestions'),
  ToolEntry(number: 83, group: 'G', verb: 'Sign forms', description: 'Sign forms with reusable encrypted signatures: draw, type, import.', phase: 5, inputs: 'A form PDF', outputs: 'Signed PDF'),
  // H · Convert into PDF (Phase 4)
  ToolEntry(number: 84, group: 'H', verb: 'Images to PDF', description: 'Images to PDF (JPG, PNG, WebP, GIF, BMP, TIFF multi-page, HEIC) with one-per-page or N-up, fit, fill, DPI, margins, quality, sort order.', phase: 4, inputs: 'Images', outputs: 'PDF'),
  ToolEntry(number: 85, group: 'H', verb: 'Text to PDF', description: 'Text, Markdown, HTML and RTF to PDF with real typography including RTL.', phase: 4, inputs: 'Text files', outputs: 'PDF'),
  ToolEntry(number: 86, group: 'H', verb: 'Office to PDF', description: 'DOCX, XLSX and PPTX to PDF with best-possible on-device fidelity and an honest fidelity warning.', phase: 4, inputs: 'Office files', outputs: 'PDF'),
  ToolEntry(number: 87, group: 'H', verb: 'Scan to PDF', description: 'Camera scan to PDF.', phase: 4, inputs: 'Camera', outputs: 'PDF'),
  ToolEntry(number: 88, group: 'H', verb: 'Clipboard to PDF', description: 'Clipboard to PDF and share-target to PDF.', phase: 4, inputs: 'Clipboard or share', outputs: 'PDF'),
  ToolEntry(number: 89, group: 'H', verb: 'Web to PDF', description: 'Web page to PDF via offline reader capture, with an optional labelled online fallback.', phase: 4, inputs: 'A URL', outputs: 'PDF'),
  ToolEntry(number: 90, group: 'H', verb: 'Drive to PDF', description: 'Google Docs, Sheets and Slides to PDF through the Drive picker.', phase: 4, inputs: 'Drive files', outputs: 'PDF'),
  ToolEntry(number: 91, group: 'H', verb: 'Stationery', description: 'Generated stationery (ruled, grid, dot, checklist, meeting notes, invoice, receipt) as real printable PDFs.', phase: 4, inputs: 'A template', outputs: 'PDF'),
  ToolEntry(number: 92, group: 'H', verb: 'Template to PDF', description: 'Template plus CSV or Excel to one PDF per row or one merged PDF.', phase: 4, inputs: 'Template and data', outputs: 'PDFs'),
  // I · Convert out of PDF (Phase 4)
  ToolEntry(number: 93, group: 'I', verb: 'PDF to images', description: 'PDF to images (PNG, JPG, WebP, TIFF, BMP) at 72-600 DPI, single or ZIP of all pages, transparent background option.', phase: 4, inputs: 'A PDF', outputs: 'Images'),
  ToolEntry(number: 94, group: 'I', verb: 'PDF to text', description: 'PDF to text, Markdown, HTML and CSV.', phase: 4, inputs: 'A PDF', outputs: 'Text files'),
  ToolEntry(number: 95, group: 'I', verb: 'PDF to DOCX', description: 'PDF to DOCX with reconstructed paragraphs, headings, lists, tables and images.', phase: 4, inputs: 'A PDF', outputs: 'DOCX'),
  ToolEntry(number: 96, group: 'I', verb: 'PDF to XLSX', description: 'PDF to XLSX with table detection and merged cells.', phase: 4, inputs: 'A PDF', outputs: 'XLSX'),
  ToolEntry(number: 97, group: 'I', verb: 'PDF to PPTX', description: 'PDF to PPTX with one slide per page.', phase: 4, inputs: 'A PDF', outputs: 'PPTX'),
  ToolEntry(number: 98, group: 'I', verb: 'PDF to EPUB', description: 'PDF to EPUB and PDF to structured JSON.', phase: 4, inputs: 'A PDF', outputs: 'EPUB or JSON'),
  ToolEntry(number: 99, group: 'I', verb: 'PDF to SVG', description: 'PDF to SVG.', phase: 4, inputs: 'A PDF', outputs: 'SVG'),
  ToolEntry(number: 100, group: 'I', verb: 'Extract', description: 'Extract embedded images, fonts (respecting embedding flags), attachments, link list, bookmarks and outline.', phase: 4, inputs: 'A PDF', outputs: 'Extracted files'),
  ToolEntry(number: 101, group: 'I', verb: 'Extract region', description: 'Extract text by drawn region and build a searchable companion file.', phase: 4, inputs: 'A PDF and a region', outputs: 'Text and companion'),
  // J · OCR & scanning (Phase 4)
  ToolEntry(number: 102, group: 'J', verb: 'OCR', description: 'On-device Tesseract OCR in 100+ languages, multi-language per pass, auto orientation, deskew, output as searchable PDF, text, hOCR or DOCX with an invisible text layer over the original scan.', phase: 4, inputs: 'A PDF or image', outputs: 'Searchable PDF or text'),
  ToolEntry(number: 103, group: 'J', verb: 'OCR pages', description: 'OCR selected pages only, confidence highlighting, before and after preview.', phase: 4, inputs: 'A PDF', outputs: 'Searchable PDF'),
  ToolEntry(number: 104, group: 'J', verb: 'Scan', description: 'Document scanner: live edge detection, perspective correction (manual multi-point too), shadow removal, colour modes (auto, B&W, grayscale, colour, photo, text-sharpen), auto-capture, batch with auto-split and blank page removal, per-page crop, rotate and reorder.', phase: 4, inputs: 'Camera', outputs: 'Scanned PDF'),
  ToolEntry(number: 105, group: 'J', verb: 'Enhance gallery', description: 'Import gallery images into the same enhancement pipeline.', phase: 4, inputs: 'Gallery images', outputs: 'Enhanced PDF'),
  ToolEntry(number: 106, group: 'J', verb: 'ID presets', description: 'ID card, passport and receipt presets with real-dimension layouts.', phase: 4, inputs: 'Camera', outputs: 'Preset PDF'),
  ToolEntry(number: 107, group: 'J', verb: 'Capture signature', description: 'Signature capture from paper with background removal.', phase: 4, inputs: 'Camera', outputs: 'Signature image'),
  ToolEntry(number: 108, group: 'J', verb: 'Auto-enhance', description: 'Batch auto-rotate, deskew and crop.', phase: 4, inputs: 'Images', outputs: 'Enhanced images'),
  // K · Compare & review (Phase 6)
  ToolEntry(number: 109, group: 'K', verb: 'Compare', description: 'Compare two PDFs: text diff and visual overlay (pixel, side-by-side, onion-skin) with synchronised scrolling, change list and exportable report.', phase: 6, inputs: 'Two PDFs', outputs: 'Comparison report'),
  ToolEntry(number: 110, group: 'K', verb: 'Find duplicate pages', description: 'Compare pages within a document to find duplicates and near-duplicates.', phase: 6, inputs: 'A PDF', outputs: 'Duplicate list'),
  ToolEntry(number: 111, group: 'K', verb: 'Find duplicate files', description: 'Find duplicate files by content hash.', phase: 6, inputs: 'A folder', outputs: 'Duplicate list'),
  // L · Automation & power tools (Phase 6)
  ToolEntry(number: 112, group: 'L', verb: 'Recipes', description: 'Recipes: chained, named, re-runnable pipelines (scan, OCR, compress, watermark, save) applied to one file or a batch, with background queue, progress and cancel.', phase: 6, inputs: 'Files and a recipe', outputs: 'Processed files'),
  ToolEntry(number: 113, group: 'L', verb: 'Batch queue', description: 'Batch queue with per-file status, retry, background execution and a completion summary.', phase: 6, inputs: 'Files', outputs: 'Processed files'),
  ToolEntry(number: 114, group: 'L', verb: 'Presets', description: 'Save any tool settings as a named preset.', phase: 6, inputs: 'Tool settings', outputs: 'Preset'),
  ToolEntry(number: 115, group: 'L', verb: 'Quick actions', description: 'Home-screen quick actions (scanner, merge, compress, recents).', phase: 6, inputs: 'Device', outputs: 'Shortcuts'),
  ToolEntry(number: 116, group: 'L', verb: 'Widget', description: 'Home-screen widget.', phase: 6, inputs: 'Device', outputs: 'Widget'),
  ToolEntry(number: 117, group: 'L', verb: 'Open with', description: 'Share-target and open-with registration for PDFs and images.', phase: 6, inputs: 'Device', outputs: 'Registration'),
  ToolEntry(number: 118, group: 'L', verb: 'Settings JSON', description: 'Export and import settings and presets as JSON.', phase: 6, inputs: 'Settings', outputs: 'JSON'),
  // M · Meta & quality of life (Phase 6, onboarding in Phase 0)
  ToolEntry(number: 119, group: 'M', verb: 'No limits', description: 'No counters or limits anywhere in the UI.', phase: 0, inputs: 'UI', outputs: 'Unlimited use'),
  ToolEntry(number: 120, group: 'M', verb: 'Keyboard and stylus', description: 'Keyboard and stylus support (DeX and tablet): arrow navigation, ctrl+z and y, ctrl+f, stylus ink.', phase: 6, inputs: 'Keyboard or stylus', outputs: 'Input'),
  ToolEntry(number: 121, group: 'M', verb: 'Accessibility', description: 'Accessibility: TalkBack labelling, focus order, 48 dp targets, AA contrast in both themes, 200% text, no colour-only meaning, reduced-motion respected.', phase: 6, inputs: 'UI', outputs: 'Accessible UI'),
  ToolEntry(number: 122, group: 'M', verb: 'Help', description: 'Per-tool help (one paragraph and one capture) searchable in EN and FA.', phase: 6, inputs: 'Query', outputs: 'Help entry'),
  ToolEntry(number: 123, group: 'M', verb: 'Changelog', description: 'Changelog and feedback that opens email or the channel, no tracking.', phase: 6, inputs: 'Device', outputs: 'Changelog'),
  ToolEntry(number: 124, group: 'M', verb: 'Onboarding', description: 'Onboarding: three quiet, skippable screens plus an optional first-success-in-15-seconds flow.', phase: 0, inputs: 'First launch', outputs: 'Onboarded user'),
  // N · Optional online extras (Phase 6, off by default)
  ToolEntry(number: 125, group: 'N', verb: 'Online extras', description: 'Useful network add-ons sourced from public-apis, each with a visible uses-internet label and graceful offline degradation: translation, dictionary, URL to PDF fallback, language detection, font discovery, conversion fallback, holiday calendars, QR and barcode fallback. No API keys shipped; nothing sent without a per-action confirmation; every call cancellable, cached and logged.', phase: 6, inputs: 'Opt-in actions', outputs: 'Online results'),
  ToolEntry(number: 126, group: 'N', verb: 'Off by default', description: 'All of the above disabled unless the user enables them.', phase: 6, inputs: 'Settings', outputs: 'Offline default'),
];

/// Group metadata: letter, title key, phase.
const Map<String, (String, int)> kToolGroups = {
  'A': ('toolkitGroupA', 2),
  'B': ('toolkitGroupB', 2),
  'C': ('toolkitGroupC', 1),
  'D': ('toolkitGroupD', 3),
  'E': ('toolkitGroupE', 3),
  'F': ('toolkitGroupF', 5),
  'G': ('toolkitGroupG', 5),
  'H': ('toolkitGroupH', 4),
  'I': ('toolkitGroupI', 4),
  'J': ('toolkitGroupJ', 4),
  'K': ('toolkitGroupK', 6),
  'L': ('toolkitGroupL', 6),
  'M': ('toolkitGroupM', 6),
  'N': ('toolkitGroupN', 6),
};
