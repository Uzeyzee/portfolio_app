import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';
import '../components/custom_text_field.dart';
import '../components/social_button.dart';
import '../components/skill_chip.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({Key? key}) : super(key: key);

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  final ThemeController themeController = Get.put(ThemeController());
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  bool isSubmitted = false;

  final List<String> skills = [
    'UI/UX Design',
    'React',
    'Figma',
    'Web Development',
    'Dart(Flutter)',
  ];

  void handleSubmit() {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        messageController.text.isNotEmpty) {
      setState(() {
        isSubmitted = true;
      });

      Get.snackbar(
        'Success',
        'Your message has been sent!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            isSubmitted = false;
            nameController.clear();
            emailController.clear();
            messageController.clear();
          });
        }
      });
    } else {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      backgroundColor: themeController.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildHeader(),
              const SizedBox(height: 48),
              _buildProfileSection(),
              const SizedBox(height: 48),
              _buildSkillsSection(),
              const SizedBox(height: 48),
              _buildContactSection(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    ));
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Favour Uzezi Okpako',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: themeController.textColor,
          ),
        ),
        Row(
          children: [
            Icon(
              Icons.wb_sunny,
              size: 20,
              color: themeController.isDarkMode.value ? Colors.grey : Colors.amber,
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: themeController.toggleTheme,
              child: Container(
                width: 56,
                height: 28,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: themeController.isDarkMode.value
                      ? Colors.blue
                      : Colors.grey[300],
                ),
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 300),
                  alignment: themeController.isDarkMode.value
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.nightlight_round,
              size: 20,
              color: themeController.isDarkMode.value ? Colors.blue[300] : Colors.grey,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Column(
      children: [
        Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.grey[400]!, Colors.grey[600]!],
            ),
          ),
          child: ClipOval(
            child: Image.asset(
              'asset/profile.jpeg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[400],
                  child: const Icon(Icons.person, size: 80),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'About Me',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: themeController.textColor,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'A passionate and creative professional with a knack for crafting beautiful and functional user experiences. I thrive on turning complex problems into simple, elegant solutions.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            height: 1.6,
            color: themeController.subtextColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Skills',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: themeController.textColor,
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: skills
              .map((skill) => SkillChip(
            skill: skill,
            cardColor: themeController.cardColor,
            textColor: themeController.textColor,
            isDarkMode: themeController.isDarkMode.value,
          ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildContactSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get in Touch',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: themeController.textColor,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SocialButton(
              icon: Icons.person,
              cardColor: themeController.cardColor,
              isDarkMode: themeController.isDarkMode.value,
              onTap: () => Get.snackbar('LinkedIn', 'Opening LinkedIn...'),
            ),
            const SizedBox(width: 16),
            SocialButton(
              icon: Icons.code,
              cardColor: themeController.cardColor,
              isDarkMode: themeController.isDarkMode.value,
              onTap: () => Get.snackbar('GitHub', 'Opening GitHub...'),
            ),
            const SizedBox(width: 16),
            SocialButton(
              icon: Icons.alternate_email,
              cardColor: themeController.cardColor,
              isDarkMode: themeController.isDarkMode.value,
              onTap: () => Get.snackbar('Email', 'Opening Email...'),
            ),
          ],
        ),
        const SizedBox(height: 32),
        CustomTextField(
          controller: nameController,
          hint: 'Name',
          cardColor: themeController.cardColor,
          borderColor: themeController.inputBorderColor,
          textColor: themeController.textColor,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: emailController,
          hint: 'Email',
          cardColor: themeController.cardColor,
          borderColor: themeController.inputBorderColor,
          textColor: themeController.textColor,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: messageController,
          hint: 'Message',
          cardColor: themeController.cardColor,
          borderColor: themeController.inputBorderColor,
          textColor: themeController.textColor,
          maxLines: 5,
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isSubmitted ? null : handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[500],
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isSubmitted ? 'Message Sent!' : 'Send Message',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                if (!isSubmitted) ...[
                  const SizedBox(width: 8),
                  const Icon(Icons.send, size: 20, color: Colors.white),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}