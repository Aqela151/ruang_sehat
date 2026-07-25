import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class ModalBottomSheet {
  static void show({
    required BuildContext context,
    required String label,
    required VoidCallback onConfirm,
    required bool isLogout,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ), // RoundedRectangleBorder
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(25),
              topRight: Radius.circular(25),
            ), // BorderRadius.only
          ), // BoxDecoration
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Container Icon
              Container(
                decoration: BoxDecoration(
                  color: AppColors.sheetError,
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ), // BoxDecoration
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Icon(
                    isLogout ? Icons.logout : Icons.delete_outline,
                    color: AppColors.error,
                    size: 30,
                  ), // Icon
                ), // Padding
              ), // Container
              SizedBox(height: 20),
              // Teks Label
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ), // Text
              // Teks untuk Logout
              if (isLogout)
                Text(
                  'You\'ll need to sign in again to access your account.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ), // Text
              SizedBox(height: 20),
              // Button Cancel
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  minimumSize: Size(double.infinity, 53),
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: AppColors.border, width: 1),
                    borderRadius: BorderRadius.circular(10),
                  ), // RoundedRectangleBorder
                ),
                child: Text(
                  'Cancel',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ), // TextStyle
                ), // Text
              ), // ElevatedButton
              SizedBox(height: 10),
              // Button Ok
              ElevatedButton(
                onPressed: () async {
                  onConfirm();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.error,
                  minimumSize: Size(double.infinity, 53),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ), // RoundedRectangleBorder
                ),
                child: Text(
                  isLogout ? 'Logout' : 'Delete',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ), // TextStyle
                ), // Text
              ), // ElevatedButton
            ],
          ), // Column
        ); // Container
      },
    );
  }
}