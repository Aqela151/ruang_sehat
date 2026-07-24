import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  static const routeName = '/detail-article';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Image article
            Image(
              image: NetworkImage("assets/images/artikel.png"),
              width: double.infinity,
              height: 500,
              fit: BoxFit.cover,
            ), // Image
            // Back button
            Positioned(
              top: 25,
              left: 25,
              right: 25,
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.text.withValues(alpha: 0.3),
                    ), // BoxDecoration
                    child: Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.secondary,
                          size: 25,
                        ), // Icon
                      ), // IconButton
                    ), // Padding
                  ), // Container
                ],
              ), // Row
            ), // Positioned
          ],
        ), // Stack
      ), // SafeArea
    ); // Scaffold
  }
}