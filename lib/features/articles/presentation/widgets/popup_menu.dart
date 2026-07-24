import 'package:flutter/material.dart';
import 'package:ruang_sehat/features/articles/presentation/screens/form_article_screen.dart';

class PopupMenu extends StatelessWidget {
  final String articleId;

  const PopupMenu({super.key, required this.articleId});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: const Icon(Icons.edit, color: Colors.white),
        title: const Text(
          'Edit Article',
          style: TextStyle(color: Colors.white),
        ),
        onTap: () {
          Navigator.pushNamed(
            context,
            FormArticleScreen.routeName,
            arguments: {'isEdit': true, 'articleId': articleId},
          );
        },
      ),
    );
  }
}