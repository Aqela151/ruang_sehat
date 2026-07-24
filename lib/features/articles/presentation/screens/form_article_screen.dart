import 'package:flutter/material.dart';
import 'package:ruang_sehat/theme/app_colors.dart';
import 'package:ruang_sehat/features/articles/presentation/widgets/image_input.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:ruang_sehat/features/articles/providers/articles_provider.dart';
import 'package:ruang_sehat/utils/snackbar_helper.dart';

class FormArticleScreen extends StatefulWidget {
  const FormArticleScreen({super.key});

  static const routeName = '/form-articles';

  @override
  State<FormArticleScreen> createState() => _FormArticleScreenState();
}

class _FormArticleScreenState extends State<FormArticleScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController =
      TextEditingController();
  final TextEditingController catagoryController = TextEditingController();

  String? imagePath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        imagePath = pickedFile.path;
      });
    }
  }

  Future<void> handleSubmit(bool isEdit, String? articleId) async {
    final provider = context.read<ArticleProvider>();

    // validasi image hanya saat create
    if (!isEdit && imagePath == null) {
      SnackbarHelper.show(
        context,
        message: "Pilih gambar terlebih dahulu",
        isError: true,
      );
      return;
    }

    if (isEdit) {
      // validasi artikel id
      if (articleId == null) {
        SnackbarHelper.show(
          context,
          message: "ID artikel tidak ditemukan",
          isError: true,
        );
        return;
      }

      await provider.updateArticle(
        articleId,
        title: titleController.text,
        description: descriptionController.text,
        category: catagoryController.text,
        imagePath: imagePath,
      );
    } else {
      await provider.createArticle(
        titleController.text,
        descriptionController.text,
        catagoryController.text,
        imagePath!,
      );
    }

    if (!mounted) return;

    if (provider.errorMessage == null) {
      SnackbarHelper.show(
        context,
        message: provider.successMessage ?? 'Success',
        isError: false,
      );
      Navigator.pop(context);
    } else {
      SnackbarHelper.show(
        context,
        message: provider.errorMessage ?? 'Error',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;

    final bool isEdit = args['isEdit'] ?? false;
    final articleId = args['articleId'];

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            isEdit ? 'Update Artikel' : 'Create Article',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: AppColors.background,
          leading: IconButton(
            padding: const EdgeInsets.only(left: 20),
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// ================= IMAGE INPUT =================
                ImageInput(
                  onTap: _pickImage,
                  imagePath: imagePath,
                ),

                const SizedBox(height: 20),

                /// ================= TITLE =================
                const Text(
                  'Title',
                  style: TextStyle(
                    color: Color(0xFF464D77),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(
                    fillColor: AppColors.secondary,
                    filled: true,
                    hintText: 'Enter the Article Title',
                    hintStyle: const TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// ================= CATEGORY =================
                const Text(
                  'Category',
                  style: TextStyle(
                    color: Color(0xFF464D77),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                TextFormField(
                  controller: catagoryController,
                  decoration: InputDecoration(
                    fillColor: AppColors.secondary,
                    filled: true,
                    hintText: 'Enter the Article Category',
                    hintStyle: const TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 15,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// ================= DESCRIPTION =================
                const Text(
                  'Description',
                  style: TextStyle(
                    color: Color(0xFF464D77),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 5),

                TextFormField(
                  controller: descriptionController,
                  maxLines: 8,
                  minLines: 8,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    fillColor: AppColors.secondary,
                    filled: true,
                    hintText: 'Enter the Article Description',
                    hintStyle: const TextStyle(
                      color: AppColors.hintText,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: AppColors.border,
                        width: 2,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 15,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(20),
          child: ElevatedButton(
            onPressed: () async {
              handleSubmit(isEdit, isEdit ? articleId : null);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              minimumSize: const Size(double.infinity, 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              isEdit ? 'Update' : 'Create',
              style: const TextStyle(
                color: AppColors.secondary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}