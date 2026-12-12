import 'package:flutter/material.dart';

/// Aurex Bank & Trade — "Crimson Pulse Obsidian" Design System
/// Default: Dark Mode (#07080D) | Full Light Mode Parity (#F6F7FB)
class AurexColors {
  AurexColors._();

  // Brand & Gradient Accents
  static const Color primary = Color(0xFFFF2A6D);
  static const Color primaryLight = Color(0xFFE11D5A);
  static const Color coral = Color(0xFFFF6B4A);
  static const Color violet = Color(0xFF6C4DFF);
  static const Color cyan = Color(0xFF00D2FF);
  static const Color emerald = Color(0xFF00E599);
  static const Color emeraldLight = Color(0xFF059669);
  static const Color amber = Color(0xFFF59E0B);
  static const Color crimson = Color(0xFFFF4D6D);
  static const Color crimsonLight = Color(0xFFE11D48);

  // Dark Mode (Default)
  static const Color darkCanvas = Color(0xFF07080D);
  static const Color darkSurface = Color(0xFF11131C);
  static const Color darkElevated = Color(0xFF1A1D2B);
  static const Color darkBorder = Color(0x14FFFFFF);
  static const Color darkText = Color(0xFFF8FAFC);
  static const Color darkMuted = Color(0xFF8B92A5);

  // Light Mode
  static const Color lightCanvas = Color(0xFFF6F7FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightElevated = Color(0xFFEEF0F7);
  static const Color lightBorder = Color(0x140B0E17);
  static const Color lightText = Color(0xFF0B0E17);
  static const Color lightMuted = Color(0xFF5A6275);

  static const LinearGradient balanceMeshGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [coral, primary, violet],
  );

  static const LinearGradient assetCyanGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0EA5E9), cyan, emerald],
  );

  static const RadialGradient splashGlowGradient = RadialGradient(
    center: Alignment(0.15, 0.35),
    radius: 0.95,
    colors: [Color(0xFF2563EB), Color(0xFF6C4DFF), primary, darkCanvas],
    stops: [0.0, 0.35, 0.65, 1.0],
  );
}

class AurexThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark; // Dark mode default
  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggle() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDark(bool dark) {
    final next = dark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode != next) {
      _themeMode = next;
      notifyListeners();
    }
  }
}

class AurexThemeScope extends InheritedNotifier<AurexThemeController> {
  const AurexThemeScope({
    super.key,
    required AurexThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static AurexThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AurexThemeScope>();
    return scope?.notifier ?? AurexThemeController();
  }
}

class AurexTheme {
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AurexColors.darkCanvas,
        cardColor: AurexColors.darkSurface,
        primaryColor: AurexColors.primary,
        colorScheme: const ColorScheme.dark(
          primary: AurexColors.primary,
          secondary: AurexColors.cyan,
          surface: AurexColors.darkSurface,
          error: AurexColors.crimson,
        ),
        fontFamily: 'Plus Jakarta Sans',
        dividerColor: AurexColors.darkBorder,
        useMaterial3: true,
      );

  static ThemeData get lightTheme => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AurexColors.lightCanvas,
        cardColor: AurexColors.lightSurface,
        primaryColor: AurexColors.primaryLight,
        colorScheme: const ColorScheme.light(
          primary: AurexColors.primaryLight,
          secondary: Color(0xFF0284C7),
          surface: AurexColors.lightSurface,
          error: AurexColors.crimsonLight,
        ),
        fontFamily: 'Plus Jakarta Sans',
        dividerColor: AurexColors.lightBorder,
        useMaterial3: true,
      );
}
