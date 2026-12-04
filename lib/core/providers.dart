import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'engine/fake_pdf_engine.dart';
import 'engine/pdf_engine.dart';

/// App settings. Persisted in Phase 2 (Drift); held in memory in Phase 0.
enum ThemeChoice { system, light, dark }

enum NumeralChoice { latin, persian }

class SettingsState {
  const SettingsState({
    this.locale = const Locale('en'),
    this.theme = ThemeChoice.system,
    this.numerals = NumeralChoice.latin,
    this.onboarded = false,
  });

  final Locale locale;
  final ThemeChoice theme;
  final NumeralChoice numerals;
  final bool onboarded;

  bool get persianNumerals => numerals == NumeralChoice.persian;

  SettingsState copyWith({
    Locale? locale,
    ThemeChoice? theme,
    NumeralChoice? numerals,
    bool? onboarded,
  }) =>
      SettingsState(
        locale: locale ?? this.locale,
        theme: theme ?? this.theme,
        numerals: numerals ?? this.numerals,
        onboarded: onboarded ?? this.onboarded,
      );
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  SettingsNotifier() : super(const SettingsState());

  void setLocale(Locale locale) => state = state.copyWith(locale: locale);
  void setTheme(ThemeChoice theme) => state = state.copyWith(theme: theme);
  void setNumerals(NumeralChoice numerals) => state = state.copyWith(numerals: numerals);
  void setOnboarded() => state = state.copyWith(onboarded: true);
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>(
  (ref) => SettingsNotifier(),
);

/// The engine. Phase 0: fake. Phase 1+: PDFium-backed, same interface.
final engineProvider = Provider<PdfEngine>((ref) => FakePdfEngine());

/// Library documents (Phase 0: fixture corpus).
final libraryProvider = Provider<List<PdfDocument>>((ref) {
  final engine = ref.watch(engineProvider);
  if (engine is FakePdfEngine) return engine.documents;
  return const [];
});

/// Library view mode.
enum LibraryViewMode { grid, list }

class LibraryViewNotifier extends StateNotifier<LibraryViewMode> {
  LibraryViewNotifier() : super(LibraryViewMode.grid);
  void toggle() => state = state == LibraryViewMode.grid ? LibraryViewMode.list : LibraryViewMode.grid;
  void set(LibraryViewMode mode) => state = mode;
}

final libraryViewProvider = StateNotifierProvider<LibraryViewNotifier, LibraryViewMode>(
  (ref) => LibraryViewNotifier(),
);

/// Library sort.
enum LibrarySort { name, date, size }

class LibrarySortNotifier extends StateNotifier<LibrarySort> {
  LibrarySortNotifier() : super(LibrarySort.date);
  void set(LibrarySort sort) => state = sort;
}

final librarySortProvider = StateNotifierProvider<LibrarySortNotifier, LibrarySort>(
  (ref) => LibrarySortNotifier(),
);

/// Library search query.
class LibraryQueryNotifier extends StateNotifier<String> {
  LibraryQueryNotifier() : super('');
  void set(String q) => state = q;
}

final libraryQueryProvider = StateNotifierProvider<LibraryQueryNotifier, String>(
  (ref) => LibraryQueryNotifier(),
);

/// Filtered + sorted library documents.
final visibleDocumentsProvider = Provider<List<PdfDocument>>((ref) {
  final docs = ref.watch(libraryProvider);
  final query = ref.watch(libraryQueryProvider).trim().toLowerCase();
  final sort = ref.watch(librarySortProvider);
  var out = query.isEmpty
      ? List<PdfDocument>.from(docs)
      : docs.where((d) => d.title.toLowerCase().contains(query) || d.author.toLowerCase().contains(query)).toList();
  switch (sort) {
    case LibrarySort.name:
      out.sort((a, b) => a.title.compareTo(b.title));
      break;
    case LibrarySort.date:
      out.sort((a, b) => b.modified.compareTo(a.modified));
      break;
    case LibrarySort.size:
      out.sort((a, b) => b.sizeBytes.compareTo(a.sizeBytes));
      break;
  }
  return out;
});

/// Documents with a resume position ("continue where you left off").
final resumeProvider = Provider<List<PdfDocument>>((ref) {
  final docs = ref.watch(libraryProvider);
  return docs.where((d) => d.lastPage > 0).toList();
});
