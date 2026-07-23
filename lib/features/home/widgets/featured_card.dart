import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class FeaturedCard extends StatelessWidget {
  const FeaturedCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 260,
            child: Card(
              color: AppColors.secondary,
              clipBehavior: Clip.antiAlias, // WAJIB
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ), // RoundedRectangleBorder
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Column(
                  children: [
                    // Image articles
                    Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 196,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: DecorationImage(
                              image: AssetImage("assets/images/artikel.png"),
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                            ), // DecorationImage
                          ), // BoxDecoration
                        ), // Container
                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 8,
                            ), // EdgeInsets.symmetric
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(99),
                            ), // BoxDecoration
                            child: Text(
                              'Healthy Tips',
                              style: TextStyle(
                                color: AppColors.secondary,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ), // TextStyle
                            ), // Text
                          ), // Container
                        ), // Positioned
                      ],
                    ), // Stack
                    // Article Title
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  '🔥 Trending no.1',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.hintText,
                                    fontWeight: FontWeight.w500,
                                  ), // TextStyle
                                ), // Text
                                Text(
                                  '3 days ago',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.hintText,
                                    fontWeight: FontWeight.w500,
                                  ), // TextStyle
                                ), // Text
                              ],
                            ), // Row
                            Text(
                              'The Benefits of Running and Tips to Get Started',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ), // TextStyle
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ), // Text
                          ],
                        ), // Column
                      ), // Padding
                    ), // Expanded
                  ],
                ), // Column
              ), // Padding
            ), // Card
          ); // SizedBox
        },
      ), // ListView.separated
    ); // SizedBox
  }
}