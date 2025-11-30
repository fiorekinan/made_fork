import 'package:flutter/material.dart';
import 'package:madefork_app/auth/components/auth_wrapper.dart';
import 'package:madefork_app/utils/app_colors.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  Route _fadeToAuth() {
    return PageRouteBuilder(
      transitionDuration: Duration(milliseconds: 400),
      pageBuilder: (context, animation, secondaryAnimation) => AuthWrapper(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               SizedBox(height: 40),
              Align(
                alignment: Alignment.topLeft,
                child: Image.asset("assets/images/logo.png", height: 60),
              ),
               SizedBox(height: 40),
               Text(
                "Food for\nEveryone",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 30),
              Expanded(
                child: Center(
                  child: Image.asset(
                    "assets/images/icon_onboarding.png",
                    width: 600,
                    height: 600,
                  ),
                ),
              ),
               SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(_fadeToAuth());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    padding:  EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Get started",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

               SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
