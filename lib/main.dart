import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart'; // Note: You might want to rename this package to something like 'smart_home_app' later for clarity
import 'package:ecommerce_app/screens/home_screen.dart';
import 'package:ecommerce_app/screens/cart_screen.dart';
import 'package:ecommerce_app/screens/order_success_screen.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:google_fonts/google_fonts.dart';

// ✅ App theme colors - Changed to Smart Blue Modern theme
const kSmartBlue = Color(0xFF1E3A8A); // Deep blue for primary
const kLightBlue = Color(0xFFE0F2FE); // Light blue for backgrounds
const kAccentBlue = Color(0xFF3B82F6); // Accent blue for buttons/highlights
const kWhite = Colors.white;

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Preserve splash until Firebase initialization is complete
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Run app with Provider
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );

  // Remove splash after everything is ready
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Home Devices Store', // Changed title to reflect the app's focus on smart home devices
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kSmartBlue, // Using smart blue as seed for modern look
          brightness: Brightness.light,
          primary: kSmartBlue,
          onPrimary: kWhite,
          secondary: kAccentBlue,
          onSecondary: kWhite,
          background: kLightBlue, // Light blue background for a fresh, modern feel
          onBackground: Colors.black,
        ),
        textTheme: GoogleFonts.latoTextTheme(), // Keeping Lato for clean readability
        scaffoldBackgroundColor: kLightBlue, // Consistent light blue background
        appBarTheme: const AppBarTheme(
          backgroundColor: kSmartBlue, // Smart blue app bar for a professional look
          foregroundColor: kWhite,
          centerTitle: true,
          elevation: 2, // Slight elevation for depth
          titleTextStyle: TextStyle(
            color: kWhite,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kAccentBlue, // Accent blue for buttons
            foregroundColor: kWhite,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)), // Kept rounded for modern design
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kWhite, // White inputs on light blue background
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: kSmartBlue, width: 2), // Deeper blue on focus
          ),
        ),
        cardTheme: CardThemeData(
          color: kWhite, // White cards for contrast
          elevation: 3, // Higher elevation for a lifted, modern look
          margin: const EdgeInsets.all(8),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)), // Rounded for softness
          ),
        ),
      ),
      routes: {
        '/': (context) => const AuthWrapper(),
        '/home': (context) => const HomeScreen(),
        '/cart': (context) => const CartScreen(),
        '/order-success': (context) => const OrderSuccessScreen(),
      },
      initialRoute: '/',
    );
  }
}