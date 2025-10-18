import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {

  var isDarkMode = false.obs;


  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }


  Color get backgroundColor =>
      isDarkMode.value ? const Color(0xFF111827) : const Color(0xFFF9FAFB);

  Color get textColor =>
      isDarkMode.value ? Colors.white : const Color(0xFF111827);

  Color get subtextColor =>
      isDarkMode.value ? const Color(0xFFD1D5DB) : const Color(0xFF6B7280);

  Color get cardColor =>
      isDarkMode.value ? const Color(0xFF1F2937) : Colors.white;

  Color get inputBorderColor =>
      isDarkMode.value ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
}