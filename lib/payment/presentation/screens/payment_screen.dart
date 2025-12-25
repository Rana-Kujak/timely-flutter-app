import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

class Payment extends StatefulWidget {
    // استقبال البيانات المرسلة من صفحة الحجز (AppointmentScreen)
    final Map<String, dynamic> appointmentData;
    const Payment({super.key, required this.appointmentData});

    @override
    State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
    String selectedMethod = 'visa';

    @override
    void initState() {
        super.initState();
        // تهيئة اللغة العربية للتواريخ
        initializeDateFormatting('ar_SA');
    }

    @override
    Widget build(BuildContext context) {
        // 1. استخراج البيانات الخام
        final String title = widget.appointmentData['Title'] ?? "تخصص عام";
        final String description = widget.appointmentData['Description'] ?? "";
        final String fullDateTime = widget.appointmentData['AppointmentDateTime'] ?? "";
        final int price = widget.appointmentData['Price'] ?? 0;

        // 2. معالجة النص لعرض التاريخ والوقت في المربعات بشكل منفصل
        String dateOnly = "";
        String timeOnly = "";

        // محاولة تقسيم النص (مثلاً: 20 ديسمبر 2024 09:00 ص)
        if (fullDateTime.contains(' 2024 ')) {
            List<String> parts = fullDateTime.split(' 2024 ');
            dateOnly = "${parts[0]} 2024";
            timeOnly = parts.length > 1 ? parts[1] : "";
        } else {
            dateOnly = fullDateTime;
            timeOnly = "لم يحدد";
        }

        return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                    backgroundColor: Colors.white,
                    elevation: 0,
                    centerTitle: true,
                    title: const Text('مراجعة الدفع',
                        style: TextStyle(color: Color(0xFF0095B4), fontWeight: FontWeight.bold)),
                    leading: IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
                        onPressed: () => Navigator.pop(context),
                    ),
                    actions: [
                        IconButton(
                            icon: const Icon(Icons.share_outlined, color: Colors.black, size: 20),
                            onPressed: () {},
                        )
                    ],
                ),
                body: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            // كارت الطبيب (يستخرج اسم الطبيب من الوصف ديناميكياً)
                            _buildDoctorCard(description, title),

                            const SizedBox(height: 32),

                            // مربعات معلومات الموعد (تاريخ ووقت)
                            Row(
                                children: [
                                    Expanded(child: _buildInfoBox("تاريخ الموعد", dateOnly, Icons.event_available)),
                                    const SizedBox(width: 16),
                                    Expanded(child: _buildInfoBox("وقت الموعد", timeOnly, Icons.alarm)),
                                ],
                            ),

                            const SizedBox(height: 30),
                            const Padding(
                                padding: EdgeInsets.only(top: 32, bottom: 11), // مسافة علوية كبيرة وسفلية متوسطة
                                child: Text(
                                    'تفاصيل الدفع',
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                            ),                            _buildBillSection(price),

                            const SizedBox(height: 15),
                            const Text('طريقة الدفع', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),

                            // خيارات الدفع
                            _buildMethodItem('mada', 'بطاقة مدى', Icons.credit_card, Colors.blueAccent),
                            const SizedBox(height: 12),
                            _buildMethodItem('visa', 'بطاقة ائتمان / مدى', FontAwesomeIcons.ccVisa, const Color(0xFF1A1F71)),
                            const SizedBox(height: 12),
                            _buildMethodItem('apple', 'Apple Pay', FontAwesomeIcons.applePay, Colors.black),

                            const SizedBox(height: 48),
                            _buildPayButton(),
                            const SizedBox(height: 20),
                        ]
                    ),
                ),
            ),
        );
    }

    Widget _buildDoctorCard(String desc, String service) {
        String doctorName = desc.contains("الطبيب:") ? desc.split("الطبيب:")[1].trim() : "طبيب المركز";

        return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: const Color(0xFFD9F4FF),
                borderRadius: BorderRadius.circular(20)
            ),
            child: Row(
                children: [
                    const CircleAvatar(
                        radius: 37,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/Doctor.png')
                    ),
                    const SizedBox(width: 19),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                Text(doctorName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                Text('تخصص $service', style: const TextStyle(color: Colors.black54, fontSize: 13)),
                            ]
                        ),
                    ),
                ],
            ),
        );
    }

    Widget _buildInfoBox(String label, String value, IconData icon) {
        return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
            ),
            child: Column(
                children: [
                    Icon(icon, size: 22, color: const Color(0xFF0095B4)),
                    const SizedBox(height: 8),
                    Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center),
                ],
            ),
        );
    }

    Widget _buildBillSection(int price) {
        double vat = price * 0.15; // حساب ضريبة 15%
        double total = price + vat;

        return Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(16)),
            child: Column(
                children: [
                    _buildRow("السعر الأساسي", "$price.00 ريال"),
                    _buildRow("القيمة المضافة (15%)", "${vat.toStringAsFixed(2)} ريال"),
                    const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider()),
                    _buildRow("المجموع النهائي", "${total.toStringAsFixed(2)} ريال", isBold: true),
                ],
            ),
        );
    }

    Widget _buildRow(String label, String value, {bool isBold = false}) {
        return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                    Text(label, style: TextStyle(
                        color: isBold ? Colors.black : Colors.black.withOpacity(0.6),
                        fontWeight: isBold ? FontWeight.bold : FontWeight.normal
                    )),
                    Text(value, style: TextStyle(
                        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                        color: isBold ? const Color(0xFF0095B4) : Colors.black
                    )),
                ],
            ),
        );
    }

    Widget _buildMethodItem(String id, String title, IconData icon, Color iconColor) {
        bool isSelected = selectedMethod == id;
        return InkWell(
            onTap: () => setState(() => selectedMethod = id),
            borderRadius: BorderRadius.circular(15),
            child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFF0FAFD) : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                        color: isSelected ? const Color(0xFF0095B4) : Colors.grey.shade200,
                        width: isSelected ? 2 : 1
                    ),
                ),
                child: Row(
                    children: [
                        FaIcon(icon, color: iconColor, size: 24),
                        const SizedBox(width: 12),
                        Text(title, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                        const Spacer(),
                        Icon(isSelected ? Icons.check_circle : Icons.radio_button_off,
                            color: isSelected ? const Color(0xFF0095B4) : Colors.grey)
                    ],
                ),
            ),
        );
    }

    Widget _buildPayButton() {
        return SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
                onPressed: () {
                    // هنا يتم ربط الـ API لإرسال widget.appointmentData إلى السيرفر
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('جاري تأكيد حجزك...'), backgroundColor: Color(
                            0xFF011D22)),
                    );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0095B4),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 0,
                ),
                child: const Text('تأكيد وحجز الموعد',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
        );
    }
}