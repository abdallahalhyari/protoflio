import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:profile/core/bloc/theme/theme_bloc.dart';
import 'package:profile/core/bloc/theme/theme_event.dart';
import 'package:profile/core/services/cv_service.dart';
import 'package:profile/core/services/sound_service.dart';

class DesktopKeyboardNav extends StatelessWidget {
  final Widget child;
  final FocusNode focusNode;
  final int pageCount;
  final VoidCallback onNext;
  final VoidCallback onPrev;
  final void Function(int) onGoTo;
  final VoidCallback onShowHelp;
  final VoidCallback? onShowCommandPalette;

  /// Optional edge-aware inner scroll callback. Returns `true` when the active
  /// page still had scrollable content in the requested direction and consumed
  /// the key; returns `false` at the edge so keyboard navigation turns the page.
  final bool Function(bool forward, double pageFraction)? onTryScrollActivePage;

  const DesktopKeyboardNav({
    super.key,
    required this.child,
    required this.focusNode,
    required this.pageCount,
    required this.onNext,
    required this.onPrev,
    required this.onGoTo,
    required this.onShowHelp,
    this.onShowCommandPalette,
    this.onTryScrollActivePage,
  });

  /// True when `Cmd+K` (macOS) or `Ctrl+K` (Windows/Linux) is pressed
  /// without `Alt`. Shared cleanly by [DesktopKeyboardNav] and case studies.
  static bool isCommandPaletteShortcut(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    final keys = HardwareKeyboard.instance;
    return event.logicalKey == LogicalKeyboardKey.keyK &&
        (keys.isMetaPressed || keys.isControlPressed) &&
        !keys.isAltPressed;
  }

  /// True when text input currently owns focus.
  static bool isTypingInField() {
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused == null) return false;
    return focused.widget is EditableText ||
        focused.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  /// True when Control, Meta, or Alt is held alongside another key.
  static bool hasModifierKey() {
    final keys = HardwareKeyboard.instance;
    return keys.isControlPressed || keys.isMetaPressed || keys.isAltPressed;
  }

  KeyEventResult _handleKey(BuildContext context, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final modalRoute = ModalRoute.of(context);
    if (modalRoute != null && !modalRoute.isCurrent) {
      return KeyEventResult.ignored;
    }
    if (isCommandPaletteShortcut(event) && onShowCommandPalette != null) {
      onShowCommandPalette!();
      return KeyEventResult.handled;
    }
    // Typing belongs to the text field: "5" in the skills search jumped to
    // Engineering, Space paged down. Modified keys stay the browser's
    // (Ctrl+1 switches tabs).
    if (isTypingInField() || hasModifierKey()) return KeyEventResult.ignored;
    final k = event.logicalKey;

    // Hotkey: T toggles theme (Light / Dark)
    if (k == LogicalKeyboardKey.keyT) {
      SoundService.instance.playClick();
      context.read<ThemeBloc>().add(const ThemeModeToggled());
      return KeyEventResult.handled;
    }

    // Hotkey: M toggles sound effects on / off
    if (k == LogicalKeyboardKey.keyM) {
      SoundService.instance.toggle();
      return KeyEventResult.handled;
    }

    // Hotkey: R downloads / opens CV dossier
    if (k == LogicalKeyboardKey.keyR) {
      SoundService.instance.playClick();
      CvService.open(context);
      return KeyEventResult.handled;
    }

    // Section mnemonic hotkeys follow the desktop navigation order.
    if (k == LogicalKeyboardKey.keyW && pageCount > 1) {
      onGoTo(1); // Selected Work / Projects
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyE && pageCount > 4) {
      onGoTo(4); // Engineering
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyX && pageCount > 2) {
      onGoTo(2); // Experience
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyS && pageCount > 3) {
      onGoTo(3); // Skills & Stack
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyA && pageCount > 5) {
      onGoTo(5); // About & Contact
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyC && pageCount > 5) {
      onGoTo(pageCount > 6 ? 6 : 5); // Contact
      return KeyEventResult.handled;
    }

    if (k == LogicalKeyboardKey.pageDown || k == LogicalKeyboardKey.space) {
      if (k == LogicalKeyboardKey.space && _focusedControlActive()) {
        return KeyEventResult.ignored;
      }
      if (onTryScrollActivePage?.call(true, 0.72) ?? false) {
        return KeyEventResult.handled;
      }
      onNext();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.pageUp) {
      if (onTryScrollActivePage?.call(false, 0.72) ?? false) {
        return KeyEventResult.handled;
      }
      onPrev();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowDown) {
      if (onTryScrollActivePage?.call(true, 0.12) ?? false) {
        return KeyEventResult.handled;
      }
      onNext();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowUp) {
      if (onTryScrollActivePage?.call(false, 0.12) ?? false) {
        return KeyEventResult.handled;
      }
      onPrev();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.home) {
      onGoTo(0);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.end) {
      onGoTo(pageCount - 1);
      return KeyEventResult.handled;
    }
    final digit = _digitKeyToIndex(k);
    if (digit != null) {
      onGoTo(digit);
      return KeyEventResult.handled;
    }
    // "?" (Shift+/) or Slash — open the keyboard shortcut modal so
    // discoverability isn't limited to the tiny bottom-right hint chip.
    if (k == LogicalKeyboardKey.question || k == LogicalKeyboardKey.slash) {
      onShowHelp();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  bool _focusedControlActive() {
    final primary = FocusManager.instance.primaryFocus;
    return primary != null && primary != focusNode && primary.context != null;
  }

  int? _digitKeyToIndex(LogicalKeyboardKey k) {
    final id = k.keyId;
    final digitBase = LogicalKeyboardKey.digit1.keyId;
    if (id >= digitBase && id < digitBase + pageCount) return id - digitBase;
    final numBase = LogicalKeyboardKey.numpad1.keyId;
    if (id >= numBase && id < numBase + pageCount) return id - numBase;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      autofocus: true,
      onKeyEvent: (node, event) => _handleKey(context, event),
      child: child,
    );
  }
}
