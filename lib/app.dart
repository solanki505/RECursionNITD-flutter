import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'routing/app_router.dart';

class RecursionApp extends StatelessWidget {
  const RecursionApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter().router;

    return MaterialApp.router(
      title: 'RECursion NIT Durgapur',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1020),
        colorScheme:
            ColorScheme.fromSeed(
              seedColor: const Color(0xFF5CCBFF),
              brightness: Brightness.dark,
            ).copyWith(
              primary: const Color(0xFF5CCBFF),
              secondary: const Color(0xFF7C5CFF),
              surface: const Color(0xFF11162B),
            ),
        textTheme: GoogleFonts.spaceGroteskTextTheme(
          Theme.of(context).textTheme,
        ),
        // cardTheme: CardTheme(
        //   color: const Color(0xFF11162B),
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(24),
        //   ),
        //   elevation: 0,
        // ),
      ),
      routerConfig: router,
    );
  }
}
