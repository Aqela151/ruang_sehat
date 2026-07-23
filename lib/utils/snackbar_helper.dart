import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class SnackbarHelper {
  static void show(
    BuildContext context, {
    required String message,
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isError ? AppColors.error : AppColors.success,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        duration: const Duration(seconds: 2), // sedikit lebih lama biar sempat kebaca
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        content: Row(
          children: [
            Icon(
              isError ? Icons.error : Icons.check_circle,
              color: Colors.white,
            ), // Icon
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ), // Text
            ), // Expanded
          ],
        ), // Row
      ), // SnackBar
    );
  }
}