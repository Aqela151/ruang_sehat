import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class RecommendedCard extends StatelessWidget {
  const RecommendedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      separatorBuilder: (_, __) => const SizedBox(height: 7),
      itemBuilder: (context, index) {
        return Card(
          color: AppColors.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ), // RoundedRectangleBorder
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Row(
              children: [
                // Image Article
                Container(
                  width: 75,
                  height: 75,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage("assets/images/artikel.png"),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ), // DecorationImage
                  ), // BoxDecoration
                ), // Container
                // Article Title
                Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ), // EdgeInsets.symmetric
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.3),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(99),
                              ), // BorderRadius.all
                            ), // BoxDecoration
                            child: Center(
                              child: Text(
                                "Healthy Tips",
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ), // TextStyle
                              ), // Text
                            ), // Center
                          ), // Container
                        ],
                      ), // Row
                    ],
                  ), // Column
                ), // Padding
              ],
            ), // Row
          ), // Padding
        ); // Card
      },
    ); // ListView.separated
  }
}