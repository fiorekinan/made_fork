import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:madefork_app/auth/components/auth_wrapper.dart';
import 'package:madefork_app/cart/cart_screen.dart';
import 'package:madefork_app/check out/delivery_screen.dart';
import 'package:madefork_app/check out/payment_screen.dart';
import 'package:madefork_app/data/product_data.dart';
import 'package:madefork_app/home/components/main_navigation.dart';
import 'package:madefork_app/onboarding/on_boarding_screen.dart';
import 'package:madefork_app/profile/profile_screen.dart';
import 'package:madefork_app/splashScreen/splash_screen.dart';
import 'package:madefork_app/wishlist/wishlist_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAyrCfVKy-iD5yRJ6zcsG8G8---Gnz1v_c",
      appId: "1:1094457568830:android:720df3de35bdc970f5ab6f",
      messagingSenderId: "1094457568830",
      projectId: "madefork-app",
    ),
  );
  runApp(MadeForkApp());
}

class MadeForkApp extends StatelessWidget {
  const MadeForkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Sf Pro Display',
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnBoardingScreen(),
        '/auth': (context) => const AuthWrapper(),
        '/main': (context) => const MainNavigation(),
        '/cart': (context) => CartScreen(products: products),
        '/wishlist': (context) => WishlistScreen(products: products),
        '/delivery': (context) => const DeliveryScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
