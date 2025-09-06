import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:money_manager_app/presentation/screens/splash.dart';
import 'package:money_manager_app/service/hive_service/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveCacheManager().init();
  runApp(const ProviderScope(child: MoneyTrackerApp()));
}

class MoneyTrackerApp extends ConsumerWidget {
  const MoneyTrackerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GetMaterialApp(
      title: 'Money Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0, // No shadow for a flat look
          titleTextStyle: TextStyle(
            color: Colors.black, // Dark text for app bar title
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.black), // Dark icons for app bar
        ),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF116D6E),
          // The teal from your balance card
          unselectedItemColor: Colors.grey.shade600,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: const Color(0xFF116D6E), // Matches the card color
          foregroundColor: Colors.white, // White icon on FAB
          shape: const CircleBorder(), // Circular FAB
        ),

        cardTheme: const CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        ),

        textTheme: GoogleFonts.robotoCondensedTextTheme(),
        dividerColor: Colors.grey.shade300,

        // Light grey dividers
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal).copyWith(
          secondary: const Color(0xFF116D6E),
          background: const Color(0xFFF0F2F5),
          onSurface: Colors.black87,
          surface: Colors.white,
        ),
      ),
      home: const PreScreen(),
    );
  }
}
