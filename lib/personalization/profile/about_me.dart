import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app/utils/navigation_menu.dart'; // for NavigationController

class AboutMe extends StatefulWidget {
  const AboutMe({super.key});

  @override
  State<AboutMe> createState() => _AboutMeState();
}

class _AboutMeState extends State<AboutMe> {
  final _nameController = TextEditingController(text: "");
  final _emailController =
      TextEditingController(text: "");
  final _phoneController =
      TextEditingController(text: "");

  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _showNewPassword = false;

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<NavigationController>();

    return Scaffold(
      backgroundColor: const Color(0xFFEFEFEF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEFEFEF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          // Go back to last selected tab in bottom nav
          onPressed: () {
            navController.changeTab(navController.lastIndex.value);
          },
        ),
        centerTitle: true,
        title: const Text(
          "About me",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// PERSONAL DETAILS TITLE
              const Text(
                "Personal Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              /// NAME
              _buildInputBox(
                icon: Icons.person_outline,
                controller: _nameController,
                hint: "Name",
              ),
              const SizedBox(height: 10),

              /// EMAIL
              _buildInputBox(
                icon: Icons.email_outlined,
                controller: _emailController,
                hint: "Email",
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),

              /// PHONE
              _buildInputBox(
                icon: Icons.phone_outlined,
                controller: _phoneController,
                hint: "Phone",
                keyboardType: TextInputType.phone,
                prefixText: "🇰🇭 +855 ",
              ),

              const SizedBox(height: 30),

              /// CHANGE PASSWORD TITLE
              const Text(
                "Change Password",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              /// CURRENT PASSWORD
              _buildInputBox(
                icon: Icons.lock_outline,
                controller: _currentPasswordController,
                hint: "Current password",
                obscureText: true,
              ),
              const SizedBox(height: 10),

              /// NEW PASSWORD (WITH EYE ICON)
              _buildInputBox(
                icon: Icons.lock_outline,
                controller: _newPasswordController,
                hint: "New password",
                obscureText: !_showNewPassword,
                suffix: IconButton(
                  icon: Icon(
                    _showNewPassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _showNewPassword = !_showNewPassword;
                    });
                  },
                ),
              ),
              const SizedBox(height: 10),

              /// CONFIRM PASSWORD
              _buildInputBox(
                icon: Icons.lock_outline,
                controller: _confirmPasswordController,
                hint: "Confirm password",
                obscureText: true,
              ),

              const SizedBox(height: 40),

              /// SAVE SETTINGS BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Save profile + password logic
                    // For now:
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Settings saved"),
                      ),
                    );
                  },
                  child: const Text(
                    "Save settings",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// Reusable box for each input row
  Widget _buildInputBox({
    required IconData icon,
    required TextEditingController controller,
    required String hint,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    String? prefixText,
    Widget? suffix,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.black54),
          hintText: hint,
          prefixText: prefixText,
          prefixStyle: const TextStyle(
            color: Colors.black,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          suffixIcon: suffix,
        ),
      ),
    );
  }
}