import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ruang_sehat/features/auth/providers/auth_provider.dart';
import 'package:ruang_sehat/theme/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const String routeName = '/profile';

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String oldName = '';
  String oldUsername = '';

  bool _isInit = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInit) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final provider = context.read<AuthProvider>();
        await provider.getProfile();

        if (provider.profile != null && mounted) {
          setState(() {
            oldName = provider.profile!.name;
            oldUsername = provider.profile!.username;
          });
        }
      });
      _isInit = true;
    }
  }

  Future<void> _handleSubmit() async {
    final provider = context.read<AuthProvider>();

    final name = nameController.text.isNotEmpty
        ? nameController.text
        : oldName;
    final username = usernameController.text.isNotEmpty
        ? usernameController.text
        : oldUsername;

    final success = await provider.updateProfile(
      name: name,
      username: username,
      password: passwordController.text,
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? (provider.successMessage ?? 'Berhasil')
              : (provider.errorMessage ?? 'Gagal'),
        ), // Text
        backgroundColor: success ? Colors.green : Colors.red,
      ), // SnackBar
    );

    if (success) {
      setState(() {
        oldName = name;
        oldUsername = username;
      });
      nameController.clear();
      usernameController.clear();
      passwordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header biru
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ), // BorderRadius.only
              ), // BoxDecoration
              child: Column(
                children: [
                  const Text(
                    'Edit Profil',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ), // TextStyle
                  ), // Text
                  const SizedBox(height: 16),
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/profile.png'),
                        fit: BoxFit.cover,
                      ), // DecorationImage
                    ), // BoxDecoration
                  ), // Container
                ],
              ), // Column
            ), // Container
            // Form
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Nama Lengkap',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ), // Text
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person_outline),
                      filled: true,
                      fillColor: AppColors.secondary,
                      hintText: oldName,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ), // OutlineInputBorder
                    ), // InputDecoration
                  ), // TextFormField
                  const SizedBox(height: 16),
                  const Text(
                    'Username',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ), // Text
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: usernameController,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.alternate_email),
                      filled: true,
                      fillColor: AppColors.secondary,
                      hintText: oldUsername,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ), // OutlineInputBorder
                    ), // InputDecoration
                  ), // TextFormField
                  const SizedBox(height: 16),
                  const Text(
                    'Kata Sandi Baru (Opsional)',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ), // Text
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_outline),
                      filled: true,
                      fillColor: AppColors.secondary,
                      hintText: '••••••••',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ), // OutlineInputBorder
                    ), // InputDecoration
                  ), // TextFormField
                  const SizedBox(height: 24),
                  Consumer<AuthProvider>(
                    builder: (context, provider, _) {
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: provider.isLoading ? null : _handleSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ), // RoundedRectangleBorder
                          ), // ElevatedButton.styleFrom
                          child: provider.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ), // CircularProgressIndicator
                                ) // SizedBox
                              : const Text(
                                  'Simpan Perubahan',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ), // TextStyle
                                ), // Text
                        ), // ElevatedButton
                      ); // SizedBox
                    },
                  ), // Consumer
                ],
              ), // Column
            ), // Padding
          ],
        ), // Column
      ), // SingleChildScrollView
    ); // Scaffold
  }
}