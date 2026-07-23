import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ruang_sehat/features/auth/presentation/screens/auth_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash-screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _iconController;
  late AnimationController _textController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _textAnimation;

  @override
  void initState() {
    super.initState();

    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    ); // AnimationController

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    ); // AnimationController

    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(0, -10),
          end: const Offset(0, -0.5),
        ).animate(
          // Tween
          CurvedAnimation(parent: _iconController, curve: Curves.bounceOut),
        );

    _textAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _textController, curve: Curves.easeOut));

    _iconController.forward();

    _iconController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _textController.forward();
      }
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AuthScreen.routeName);
    });
  }

  @override
  void dispose() {
    _iconController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SlideTransition(
              position: _slideAnimation,
              child: SvgPicture.asset('assets/icons/logo.svg', width: 60),
            ), // SlideTransition

            const SizedBox(height: 12),

            AnimatedBuilder(
              animation: _textAnimation,
              builder: (context, child) {
                return ClipRect(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    widthFactor: _textAnimation.value,
                    child: child,
                  ), // Align
                ); // ClipRect
              },
              child: const Text(
                'Ruang Sehat',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ), // TextStyle
              ), // Text
            ), // AnimatedBuilder
          ],
        ),
      ),
    );
  }
}