// import 'package:flutter/material.dart';

// class AppTheme {
//   static ThemeData darkTheme = ThemeData(
//     brightness: Brightness.dark,
//     scaffoldBackgroundColor: const Color(0xFF0F0F1A),

//     colorScheme: const ColorScheme.dark(
//       primary: Color(0xFF8B5CF6),
//       secondary: Color(0xFF3B82F6),
//     ),

//     appBarTheme: const AppBarTheme(
//       backgroundColor: Colors.transparent,
//       elevation: 0,
//       centerTitle: true,
//     ),
//   );
// }






import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0B0B12),

    colorScheme: const ColorScheme.dark(
      primary: Colors.purpleAccent,
      secondary: Colors.blueAccent,
    ),

    useMaterial3: true,
  );
}