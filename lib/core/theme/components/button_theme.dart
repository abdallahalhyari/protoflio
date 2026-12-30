import 'package:flutter/material.dart';
import 'package:profile/core/theme/tokens.dart';

class AppButtonTheme {
  AppButtonTheme._();

  static final WidgetStatePropertyAll<OutlinedBorder> _shape =
      WidgetStatePropertyAll(
    RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.control),
    ),
  );

  static WidgetStateProperty<Color?> _overlay(ColorScheme scheme) {
    return WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.pressed)) {
        return scheme.primary.withValues(alpha: 0.24);
      }
      if (states.contains(WidgetState.hovered) ||
          states.contains(WidgetState.focused)) {
        return scheme.primary.withValues(alpha: 0.12);
      }
      return null;
    });
  }

  static WidgetStateProperty<BorderSide?> _focusBorder(Color color) {
    return WidgetStateProperty.resolveWith<BorderSide?>((states) {
      if (states.contains(WidgetState.focused)) {
        return BorderSide(color: color, width: 2);
      }
      return null;
    });
  }

  static ButtonStyle style(ColorScheme scheme) {
    return ButtonStyle(
      side: _focusBorder(scheme.primary),
      overlayColor: _overlay(scheme),
      shape: _shape,
    );
  }

  static ButtonStyle filledStyle(ColorScheme scheme) {
    return ButtonStyle(
      elevation: const WidgetStatePropertyAll(0),
      shape: _shape,
      side: _focusBorder(scheme.onSurface),
    );
  }

  static IconButtonThemeData iconTheme(ColorScheme scheme) {
    return IconButtonThemeData(
      style: ButtonStyle(
        overlayColor: _overlay(scheme),
        side: _focusBorder(scheme.primary),
      ),
    );
  }
}
