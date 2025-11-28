import 'package:flutter/material.dart';
import 'package:madefork_app/data/product_data.dart';
import 'package:madefork_app/home/home_screen.dart';
import 'package:madefork_app/wishlist/wishlist_screen.dart';
import 'package:madefork_app/cart/cart_screen.dart';
import 'package:madefork_app/profile/profile_screen.dart';
import 'package:madefork_app/home/components/bottom_nav_bar.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    WishlistScreen(products: products),
    CartScreen(products: products),
    const ProfileScreen(),
  ];

  void onTabSelected(int index) {
    setState(() => currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: onTabSelected,
      ),
    );
  }
}
