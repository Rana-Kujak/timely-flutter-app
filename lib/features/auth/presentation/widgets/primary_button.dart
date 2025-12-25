import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; //  تقبل null لحالة التعطيل
  final bool loading;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF00ACC1); // اللون التركوازي الموحد

    return SizedBox(
      width: double.infinity,
      height: 52, // زيادة الارتفاع قليلاً ليعطي شعوراً بالفخامة
      child: ElevatedButton(
        // إذا كان يحمل أو الـ onPressed فارغ، يتم تعطيل الزر
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor, // الخلفية تركوازي
          foregroundColor: Colors.white, // لون النص أو تأثير الضغط
          disabledBackgroundColor: primaryColor.withOpacity(0.5), // لون باهت عند التحميل
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: loading
            ? const SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: Colors.white,
          ),
        )
            : Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}