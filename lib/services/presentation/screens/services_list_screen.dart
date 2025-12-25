import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import 'package:timely/services/presentation/screens/service_details_screen.dart';
import '../../data/models/service_model.dart';

class ServicesListScreen extends StatefulWidget {
  const ServicesListScreen({super.key});

  @override
  State<ServicesListScreen> createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends State<ServicesListScreen> {
  static final List<ServiceModel> staticServices = [
    ServiceModel(id: 1, uid: '1', name: 'الأطفال', price: 150, isActive: true, departmentId: 16, description: ''),
    ServiceModel(id: 2, uid: '2', name: 'الأسنان', price: 400, isActive: true, departmentId: 17, description: ''),
    ServiceModel(id: 3, uid: '3', name: 'الأعصاب', price: 400, isActive: true, departmentId: 22, description: ''),
    ServiceModel(id: 4, uid: '4', name: ' الأذن و حنجرة', price: 150, isActive: true, departmentId: 14, description: ''),
    ServiceModel(id: 5, uid: '5', name: 'الجراحة', price: 100, isActive: true, departmentId: 24, description: ''),
    ServiceModel(id: 6, uid: '6', name: 'الباطنية', price: 150, isActive: true, departmentId: 13, description: ''),
    ServiceModel(id: 7, uid: '7', name: 'القلب', price: 450, isActive: true, departmentId: 15, description: ''),
    ServiceModel(id: 8, uid: '8', name: 'العيون', price: 300, isActive: true, departmentId: 29, description: ''),
    ServiceModel(id: 9, uid: '9', name: 'العظام', price: 200, isActive: true, departmentId: 27, description: ''),
    ServiceModel(id: 10, uid: '10', name: 'جلدية', price: 200, isActive: true, departmentId: 18, description: ''),
    ServiceModel(id: 11, uid: '11', name: 'أشعة', price: 2500, isActive: true, departmentId: 23, description: ''),
    ServiceModel(id: 12, uid: '12', name: 'مختبرات', price: 850, isActive: true, departmentId: 26, description: ''),
  ];

  List<ServiceModel> filteredServices = [];

  @override
  void initState() {
    super.initState();
    filteredServices = staticServices;
  }

  void _runFilter(String enteredKeyword) {
    List<ServiceModel> results = [];
    if (enteredKeyword.isEmpty) {
      results = staticServices;
    } else {
      results = staticServices
          .where((service) =>
          service.name.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      filteredServices = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF9FBFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Remix.arrow_right_s_line, color: Color(0xFF212E42), size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "إختر التخصص",
            style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 19),
          ),
        ),
        body: Column(
          children: [
            _buildSearchBar(),
            Expanded(
              child: filteredServices.isNotEmpty
                  ? GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: filteredServices.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  return KhadamatCard(
                    service: filteredServices[index],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ServiceDetailsScreen(service: filteredServices[index])),
                    ),
                  );
                },
              )
                  : const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Remix.search_eye_line, size: 50, color: Colors.grey),
                    SizedBox(height: 10),
                    Text("لا يوجد تخصص بهذا الاسم", style: TextStyle(fontSize: 16, color: Colors.grey)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(color: Colors.greenAccent.withOpacity(0.07), blurRadius: 15, offset: const Offset(0, 5)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              margin: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF0487A3), Color(0xFF5BDFDF)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Icon(Remix.search_2_line, color: Colors.white, size: 20),
              ),
            ),
            Expanded(
              child: TextField(
                textAlign: TextAlign.right,
                onChanged: (value) => _runFilter(value),
                decoration: const InputDecoration(
                  hintText: "ابحث عن التخصص",
                  hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class KhadamatCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onTap;

  const KhadamatCard({super.key, required this.service, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD2EAEC).withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة Remix مع التدرج اللوني
            ShaderMask(
              shaderCallback: (Rect bounds) {
                return const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF0487A3), Color(0xFF5BDFDF)],
                ).createShader(bounds);
              },
              child: Icon(
                _getRemixIcon(service.departmentId),
                size: 55,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              service.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getRemixIcon(int id) {
    switch (id) {
      case 16: return Remix.user_heart_line;        // أطفال
      case 17: return Remix.shield_cross_line;   // أسنان
      case 22: return Remix.psychotherapy_line;    // أعصاب/دماغ
      case 14: return Remix.mic_line;              // أذن وحنجرة
      case 24: return Remix.stethoscope_line;      // جراحة
      case 13: return Remix.user_heart_line;       // باطنية
      case 15: return Remix.heart_pulse_line;      // قلب
      case 29: return Remix.eye_line;              // عيون
      case 27: return Remix.body_scan_line;        // عظام
      case 18: return Remix.capsule_line;          // جلدية
      case 23: return Remix.radio_button_line;     // أشعة
      case 26: return Remix.flask_line;            // مختبرات
      default: return Remix.hospital_line;
    }
  }
}