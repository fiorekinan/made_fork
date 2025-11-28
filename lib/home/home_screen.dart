import 'package:flutter/material.dart';
import 'package:madefork_app/home/components/custom_app.dart';
import 'package:madefork_app/home/components/menu_section.dart';
import 'package:madefork_app/home/components/search_screen.dart';
import 'package:madefork_app/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              const CustomHomeAppBar(),
              const SizedBox(height: 15),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SearchScreen(),
                      SizedBox(height: 30),
                      MenuSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
