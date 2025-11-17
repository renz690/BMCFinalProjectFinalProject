import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:my_app/screens/auth_wrapper.dart';
import 'package:my_app/screens/home_screen.dart';
import 'package:my_app/screens/cart_screen.dart';
import 'package:my_app/screens/order_success_screen.dart';
import 'package:provider/provider.dart';
import 'package:my_app/providers/cart_provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Luxury Elegance Theme Colors
const kLuxuryPurple = Color(0xFF4C1D95); // Deep purple for elegance
const kCreamBackground = Color(0xFFFFFBF7); // Soft cream for luxury feel
const kGoldAccent = Color(0xFFD4AF37); // Gold for beauty and precision
const kWhite = Colors.white;

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );

  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fragrances and Perfume Store',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kLuxuryPurple,
          brightness: Brightness.light,
          primary: kLuxuryPurple,
          onPrimary: kWhite,
          secondary: kGoldAccent,
          onSecondary: kWhite,
          background: kCreamBackground,
          onBackground: Colors.black,
        ),
        textTheme: GoogleFonts.playfairDisplayTextTheme(), // Elegant serif font for luxury
        scaffoldBackgroundColor: kCreamBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: kLuxuryPurple,
          foregroundColor: kWhite,
          centerTitle: true,
          elevation: 4, // Higher for depth
          titleTextStyle: TextStyle(
            color: kWhite,
            fontWeight: FontWeight.bold,
            fontSize: 22, // Larger for elegance
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kGoldAccent,
            foregroundColor: kWhite,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)), // More rounded for beauty
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            shadowColor: kGoldAccent.withOpacity(0.3), // Subtle glow
            elevation: 4,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kWhite,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: kLuxuryPurple, width: 2),
          ),
        ),
        cardTheme: CardThemeData(
          color: kWhite,
          elevation: 4, // Higher for luxury depth
          margin: const EdgeInsets.all(10),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)), // More rounded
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