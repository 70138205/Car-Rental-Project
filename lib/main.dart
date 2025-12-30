// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';
// import '/features/auth/presentation/providers/car_provider.dart';
// import '/features/auth/presentation/pages/screens/login_screen.dart';
// import '/features/auth/presentation/pages/screens/signup_screen.dart';
// import '/features/auth/presentation/pages/screens/mainscreen_wrapper.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   SystemChrome.setSystemUIOverlayStyle(
//     const SystemUiOverlayStyle(
//       statusBarColor: Colors.transparent,
//       statusBarIconBrightness: Brightness.light,
//     ),
//   );

//   runApp(
//     ChangeNotifierProvider(
//       create: (context) => CarProvider(),
//       child: const CarRentalApp(),
//     ),
//   );
// }

// class CarRentalApp extends StatelessWidget {
//   const CarRentalApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Car Rental UI',
//       theme: ThemeData(
//         primaryColor: const Color(0xFF0D6EFD),
//         scaffoldBackgroundColor: Colors.white,
//         fontFamily: 'Montserrat',
//         useMaterial3: true,
//       ),
//       home: const LoginScreen(),
//       routes: {
//         '/login': (context) => const LoginScreen(),
//         '/signup': (context) => const SignUpScreen(),
//         '/home': (context) => const MainScreenWrapper(),
//       },
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

// --- Import your color constants file ---
import '/features/auth/presentation/theme/color.dart';

// --- Import your feature screens & providers ---
import '/features/auth/presentation/providers/car_provider.dart';
import '/features/auth/presentation/pages/screens/login_screen.dart';
import '/features/auth/presentation/pages/screens/signup_screen.dart';
import '/features/auth/presentation/pages/screens/mainscreen_wrapper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => CarProvider(),
      child: const CarRentalApp(),
    ),
  );
}

class CarRentalApp extends StatelessWidget {
  const CarRentalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Car Rental App',
      theme: ThemeData(
        fontFamily: 'Montserrat',
        useMaterial3: true,

        // --- Global App Colors ---
        primaryColor: burgundy,
        scaffoldBackgroundColor: cream,
        cardColor: white,

        // --- Color Scheme ---
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: burgundy,
          secondary: cream,
          background: cream,
          error: errorRed,
        ),

        // --- AppBar Theme ---
        appBarTheme: const AppBarTheme(
          backgroundColor: burgundy,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // --- Text Theme ---
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: black),
          bodyLarge: TextStyle(color: black),
          titleLarge: TextStyle(color: black, fontWeight: FontWeight.w600),
        ),

        // --- Button Theme ---
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: burgundy,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
        ),
      ),

      // --- Screens & Routes ---
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/home': (context) => const MainScreenWrapper(),
      },
    );
  }
}
