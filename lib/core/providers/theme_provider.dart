import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local_storage_provider.dart';

final themeModeProvider =
NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    // initial state
    return ThemeMode.light;
  }

  Future<void> init() async {
    final prefs = await ref.read(sharedPrefProvider.future);
    final index = prefs.getInt('theme_mode') ?? ThemeMode.light.index;
    state = _themeFromIndex(index);
  }

  ThemeMode _themeFromIndex(int index) {
    return ThemeMode.values.firstWhere(
          (m) => m.index == index,
      orElse: () => ThemeMode.light,
    );
  }

  Future<void> toggleTheme(Ref ref) async {
    final newMode =
    state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    state = newMode;
    final prefs = await ref.read(sharedPrefProvider.future);
    await prefs.setInt('theme_mode', newMode.index);
  }
}
