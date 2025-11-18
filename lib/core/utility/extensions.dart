import 'package:flutter/material.dart';

extension UiThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get cs => theme.colorScheme;
}

extension CapitalizeExtension on String {
  String capitalize() {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1);
  }
}