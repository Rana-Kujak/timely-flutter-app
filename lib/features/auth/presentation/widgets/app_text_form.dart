import 'package:flutter/material.dart';

class AppTextForm extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final Icon? icon;
  final String? Function(String?)? validator;
  final bool obscure;
  final TextInputType? keyboardType;
  final bool enabled;

  const AppTextForm({
    super.key,
    required this.controller,
    required this.label,
    this.icon,
    this.validator,
    this.obscure = false,
    this.keyboardType,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF00ACC1); // اللون التركوازي

    return TextFormField(
      keyboardType: keyboardType,
      controller: controller,
      obscureText: obscure,
      enabled: enabled,
      textAlign: TextAlign.right, // محاذاة النص لليمين
      validator: validator ??
              (value) {
            if (value == null || value.trim().isEmpty) {
              return 'هذا الحقل مطلوب';
            }
            return null;
          },
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: icon,
        // الحواف الافتراضية (نفس شكل حقل الجنسية)
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        // الحواف عندما يكون الحقل مفعلاً وغير مضغوط
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        // الحواف عندما تضغط على الحقل للكتابة (تتحول للتركوازي)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        // الحواف في حالة وجود خطأ في الإدخال
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}