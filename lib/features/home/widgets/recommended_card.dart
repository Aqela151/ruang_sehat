import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:ruang_sehat/theme/app_colors.dart';
import 'package:ruang_sehat/features/articles/providers/articles_provider.dart';
import 'package:ruang_sehat/features/articles/presentation/screens/detail_screen.dart';

class RecommendedCard extends StatelessWidget {
  const RecommendedCard({super.key});

  static final String baseUrl = dotenv.env['BASE_URL']!;

  @override
  Widget build(BuildContext context) {
    return Consumer<ArticleProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.articles.isEmpty) {
          return const Center(child: Text("Tidak ada artikel"));
        }

        return Column(
          children: [
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: provider.articles.length,
              separatorBuilder: (_, __) => const SizedBox(height: 7),
              itemBuilder: (context, index) {
                final article = provider.articles[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      DetailScreen.routeName,
                      arguments: {'id': article.id},
                    );
                  },
                  child: Card(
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
                                image: NetworkImage("$baseUrl/${article.image}"),
                                fit: BoxFit.cover,
                                alignment: Alignment.topCenter,
                              ), // DecorationImage
                            ), // BoxDecoration
                          ), // Container
                          // Article Title
                          Expanded(
                            child: Padding(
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
                                            article.category,
                                            style: TextStyle(
                                              color: AppColors.primary,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w500,
                                            ), // TextStyle
                                          ), // Text
                                        ), // Center
                                      ), // Container
                                      Text(
                                        article.date,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColors.hintText,
                                          fontWeight: FontWeight.w500,
                                        ), // TextStyle
                                      ), // Text
                                    ],
                                  ), // Row
                                  Text(
                                    article.title,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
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
                      ), // Row
                    ), // Padding
                  ), // Card
                ); // GestureDetector
              },
            ), // ListView.separated
            // Loading indicator saat load more
            if (provider.isFetchingMore)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              ), // Padding
          ],
        ); // Column
      },
    ); // Consumer
  }
}