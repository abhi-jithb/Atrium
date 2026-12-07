import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color background = Color(0xFF101114);
  static const Color surface = Color(0xFF1B1C20);
  static const Color primary = Color(0xFFE5E5E5);
  static const Color secondary = Color(0xFF92949C);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      surface: surface,
      onSurface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardColor: surface,
  );
}
