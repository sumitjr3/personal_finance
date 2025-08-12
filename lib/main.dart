import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'nav/bottom_navigation_bar.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Personal Finance Dashboard',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF0D1B2A), // Deep Blue
        scaffoldBackgroundColor: const Color(0xFF0D1B2A), // Deep Blue
        cardColor: const Color(0xFF1B263B), // Slightly lighter blue for cards
        canvasColor: const Color(0xFF0D1B2A), // For drawers, dialogs, etc.

        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF0D1B2A), // Deep Blue
          secondary: Color(0xFF00AEEF), // Bright accent for income/actions
          surface: Color(0xFF1B263B), // For cards, sheets, dialogs
          background: Color(0xFF0D1B2A), // Background for the scaffold
          error: Color(0xFFCF6679), // Standard dark theme error color
          onPrimary: Color(0xFFEAEAEA), // Text on primary color
          onSecondary: Color(0xFFEAEAEA), // Text on secondary color
          onSurface: Color(0xFFEAEAEA), // Text on surface color
          onBackground: Color(0xFFEAEAEA), // Text on background color
          onError: Color(0xFF0D1B2A), // Text on error color
          brightness: Brightness.dark,
        ),

        // Typography
        fontFamily: 'Roboto', // Using Roboto as a common modern font
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: Color(0xFFEAEAEA)),
          titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w700, color: Color(0xFFEAEAEA)),
          titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500, color: Color(0xFFEAEAEA)),
          titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: Color(0xFFB0B0B0)),
          bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.normal, color: Color(0xFFEAEAEA)),
          bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.normal, color: Color(0xFFEAEAEA)),
          bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.normal, color: Color(0xFFB0B0B0)),
          labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: Color(0xFFEAEAEA)),
          labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.normal, color: Color(0xFFB0B0B0)),
          labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.normal, color: Color(0xFFB0B0B0)),
        ),

        // AppBar Styling
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D1B2A), // Deep Blue
          foregroundColor: Color(0xFFEAEAEA), // Off-White for title and icons
          elevation: 8.0, // Subtle shadow
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22.0,
            fontWeight: FontWeight.bold,
            color: Color(0xFFEAEAEA),
            fontFamily: 'Roboto',
          ),
          iconTheme: IconThemeData(color: Color(0xFFEAEAEA)),
        ),

        // Button Styling
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00AEEF), // Complementary bright blue
            foregroundColor: const Color(0xFFEAEAEA), // Off-White text
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0), // Rounded corners
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              fontFamily: 'Roboto',
            ),
            elevation: 5.0, // Subtle shadow
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF00AEEF), // Complementary bright blue
            textStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w500,
              fontFamily: 'Roboto',
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF00AEEF), // Complementary bright blue
            side: const BorderSide(color: Color(0xFF00AEEF), width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0), // Rounded corners
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              fontFamily: 'Roboto',
            ),
          ),
        ),

        // Card Styling
        cardTheme: CardTheme(
          color: const Color(0xFF1B263B), // Slightly lighter dark blue
          margin: const EdgeInsets.all(8.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0), // Rounded corners
          ),
          elevation: 8.0, // Subtle shadow
        ),

        // Input Field Styling
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1B263B), // Dark background
          contentPadding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none, // No border by default
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Color(0xFF00AEEF), width: 2.0), // Light border on focus
          ),
          labelStyle: const TextStyle(color: Color(0xFFB0B0B0)), // Muted light gray for labels
          hintStyle: TextStyle(color: const Color(0xFFB0B0B0).withOpacity(0.7)), // Muted light gray for hints
          prefixIconColor: const Color(0xFFB0B0B0),
          suffixIconColor: const Color(0xFFB0B0B0),
        ),

        // Icon Styling
        iconTheme: const IconThemeData(
          color: Color(0xFFEAEAEA), // Off-White for icons
          size: 24.0, // Consistent icon size
        ),

        // Dialog Theme
        dialogTheme: DialogTheme(
          backgroundColor: const Color(0xFF1B263B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          titleTextStyle: const TextStyle(
            color: Color(0xFFEAEAEA),
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
          ),
          contentTextStyle: const TextStyle(
            color: Color(0xFFB0B0B0),
            fontSize: 16.0,
          ),
        ),

        // Divider Theme
        dividerTheme: const DividerThemeData(
          color: Color(0xFF1B263B),
          thickness: 1.0,
          space: 16.0,
        ),

        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigateToHome();
  }

  void navigateToHome() {
    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.off(() => BottomNavigationBarScreen(),
          transition: Transition.fadeIn,
          duration: const Duration(milliseconds: 800));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(color: Theme.of(context).scaffoldBackgroundColor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.account_balance_wallet,
                size: 40,
                color: Color(0xFF00AEEF),
              ),
            ),
            const SizedBox(height: 15),
            Center(
              child: const Text(
                'Personal Finance Dashboard',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Manage Your Money Wisely',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 60),
            CircularProgressIndicator(
              strokeWidth: 3,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.onSurface),
            ),
            const SizedBox(height: 20),
            Text(
              'Loading...',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'nav/bottom_navigation_bar.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Finance Dashboard',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),
//       home: BottomNavigationBarScreen(),
//     );
//   }
// }
