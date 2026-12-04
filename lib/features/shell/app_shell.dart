import 'package:flutter/material.dart' hide Ink;
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens.dart';
import '../../design/widgets.dart';
import 'command_palette.dart';

/// App shell: custom bottom bar on phones, fixed left rail at >=840 dp.
/// Long-press search (or a deliberate top-edge pull) opens the command
/// palette. Not Material's NavigationBar.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    (Ink.library, 'navLibrary'),
    (Ink.toolkit, 'navToolkit'),
    (Ink.recents, 'navRecents'),
    (Ink.settings, 'navSettings'),
  ];

  void _onTap(int index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context) {
    final destinations = [
      for (final (icon, key) in _destinations) (icon, context.tr(key)),
    ];
    final wide = MediaQuery.sizeOf(context).width >= 840;
    final index = navigationShell.currentIndex;

    final body = wide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Rail(destinations: destinations, selectedIndex: index, onTap: _onTap),
              Expanded(child: navigationShell),
            ],
          )
        : navigationShell;

    return Scaffold(
      backgroundColor: context.palette.bg,
      body: GestureDetector(
        onLongPress: () => showCommandPalette(context),
        child: wide
            ? body
            : Column(
                children: [
                  Expanded(child: body),
                  BottomBar(destinations: destinations, selectedIndex: index, onTap: _onTap),
                ],
              ),
      ),
    );
  }
}
