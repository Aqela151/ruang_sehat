import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';
import 'package:ruang_sehat/features/auth/presentation/widget/headline_text.dart';
import 'package:ruang_sehat/features/auth/presentation/widget/auth_form.dart';

class AuthScreen extends StatefulWidget {
  static const String routeName = '/auth-screen';

  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    final bottomHeight = MediaQuery.of(context).size.height / 4.2 * 3;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          HeadlineText(isLogin: isLogin, bottomHeight: bottomHeight),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: bottomHeight,
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ), // BorderRadius.only
              ), // BoxDecoration
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ), // EdgeInsets.symmetric
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Toggle Button for Login/Register
                      Container(
                        padding: const EdgeInsets.all(4),
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(12),
                        ), // BoxDecoration
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isLogin = true;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ), // EdgeInsets.symmetric
                                  decoration: BoxDecoration(
                                    color: isLogin
                                        ? AppColors.secondary
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ), // BoxDecoration
                                  child: const Center(
                                    child: Text(
                                      'Login',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ), // TextStyle
                                    ), // Text
                                  ), // Center
                                ), // Container
                              ), // GestureDetector
                            ), // Expanded
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isLogin = false;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                  ), // EdgeInsets.symmetric
                                  decoration: BoxDecoration(
                                    color: !isLogin
                                        ? AppColors.secondary
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ), // BoxDecoration
                                  child: const Center(
                                    child: Text(
                                      'Register',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ), // TextStyle
                                    ), // Text
                                  ), // Center
                                ), // Container
                              ), // GestureDetector
                            ), // Expanded
                          ],
                        ), // Row
                      ), // Container

                      const SizedBox(height: 24),

                      // Form Authentication
                      AuthForm(
                        isLogin: isLogin,
                        onSwitchToLogin: () {
                          setState(() {
                            isLogin = true;
                          });
                        },
                      ), // AuthForm
                    ],
                  ), // Column
                ), // SingleChildScrollView
              ), // Padding
            ), // Container
          ),
        ],
      ),
    );
  }
}