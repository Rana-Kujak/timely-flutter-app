import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timely/appointment/presentation/screens/appointment_screen.dart' hide ServiceModel;

import '../../data/models/service_model.dart';
class ServiceDetailsScreen extends StatelessWidget {
  final ServiceModel service;
  const ServiceDetailsScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("تفاصيل الخدمة"), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(color: Colors.blue[50], shape: BoxShape.circle),
                      child: Icon(Icons.health_and_safety, size: 80, color:  Color(0xFF0487A3),),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(service.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("${service.price} SAR", style: const TextStyle(fontSize: 20, color: Color(0xFF0487A3), fontWeight: FontWeight.bold)),
                  const Divider(height: 40),
                  const Text("الوصف", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    service.description ?? "لا يوجد وصف متاح حالياً.",
                    style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: service.isActive ? Color(0xFF0487A3) : Colors.grey,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                onPressed: service.isActive
                    ? () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const AppointmentScreen()),
                  );
                }
                    : null, // تعطيل الزر إذا كانت الخدمة غير نشطة
                child: const Text(
                  "احجز موعد الآن",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}