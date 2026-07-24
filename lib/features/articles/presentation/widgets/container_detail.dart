import 'package:flutter/material.dart';
import 'package:ruang_sehat/features/articles/data/articles_model.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class ContainerDetail extends StatelessWidget {
  final ArticlesModel article;

  const ContainerDetail({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).size.height * 0.35,
        ), // EdgeInsets.only
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -5),
              ), // BoxShadow
            ],
          ), // BoxDecoration
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Label Category
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ), // EdgeInsets.symmetric
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(99),
                ), // BoxDecoration
                child: Text(
                  article.category,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ), // TextStyle
                ), // Text
              ), // Container
              // Title
              const SizedBox(height: 12),
              Text(
                article.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ), // TextStyle
              ), // Text
              // Date
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    article.name,
                    style: TextStyle(fontSize: 12, color: AppColors.hintText),
                  ), // Text
                  const SizedBox(width: 12),
                  Text(
                    article.date,
                    style: TextStyle(fontSize: 12, color: AppColors.hintText),
                  ), // Text
                ],
              ), // Row
              // Garis pemisah
              const SizedBox(height: 8),
              const Divider(),
              // Description
              const SizedBox(height: 8),
              Text(
                article.description,
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 16),
              ), // Text
            ],
          ), // Column
        ), // Container
      ), // Padding
    ); // SingleChildScrollView
  }
}