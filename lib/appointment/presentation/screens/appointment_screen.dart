import 'package:flutter/material.dart';
import 'package:timely/payment/presentation/screens/payment_screen.dart';

// نموذج البيانات المتوافق مع C#
class ServiceModel {
  final int id;
  final String name;
  final int price;
  ServiceModel({required this.id, required this.name, required this.price});
}

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  ServiceModel? selectedService;
  String? selectedDoctor;
  String? selectedVisitType;

  // قيم -1 لضمان إجبارية الاختيار
  int selectedDate = -1;
  int selectedTime = -1;

  // الألوان المطلوبة
  final Color primaryColor = const Color(0xFF0095B4); // التركوازي الصريح
  final Color cardBgColor = const Color(0xFFF0FBFC); // السماوي الفاتح (بدل الرمادي)
  final Color background = const Color(0xFFF8FAFC);

  final List<String> times = ["09:00 ص", "11:00 ص", "02:00 م", "04:00 م"];
  final List<String> days = ["20", "21", "22", "23", "24"];

  final List<ServiceModel> servicesList = [
    ServiceModel(id: 1, name: 'الأطفال', price: 150),
    ServiceModel(id: 2, name: 'الأسنان', price: 400),
    ServiceModel(id: 3, name: 'الأعصاب', price: 400),
    ServiceModel(id: 4, name: 'الأذن والحنجرة', price: 150),
  ];

  @override
  Widget build(BuildContext context) {
    // التحقق من اكتمال كافة البيانات بما فيها التاريخ والوقت
    bool isReady = selectedService != null &&
        selectedDoctor != null &&
        selectedVisitType != null &&
        selectedDate != -1 &&
        selectedTime != -1;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        appBar: AppBar(
          backgroundColor: background,
          elevation: 0,
          centerTitle: true,
          title: const Text("بيانات الحجز", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel("التخصص"),
              _buildModernContainer(
                child: DropdownButtonFormField<ServiceModel>(
                  value: selectedService,
                  dropdownColor: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  icon: Icon(Icons.expand_more_rounded, color: primaryColor),
                  hint: const Text("اختر التخصص"),
                  decoration: const InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.symmetric(horizontal: 20)),
                  items: servicesList.map((s) => DropdownMenuItem(value: s, child: Text(s.name))).toList(),
                  onChanged: (val) => setState(() => selectedService = val),
                ),
              ),
              const SizedBox(height: 20),
              _buildLabel("نوع الخدمة"),
              _buildModernContainer(
                child: DropdownButtonFormField<String>(
                  value: selectedVisitType,
                  dropdownColor: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  icon: Icon(Icons.expand_more_rounded, color: primaryColor),
                  hint: const Text("اختر نوع الخدمة"),
                  decoration: InputDecoration(prefixIcon: Icon(Icons.assignment_outlined, color: primaryColor), border: InputBorder.none),
                  items: ['معاينة', 'استشارة', 'متابعة'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                  onChanged: (val) => setState(() => selectedVisitType = val),
                ),
              ),
              const SizedBox(height: 20),
              _buildLabel("الطبيب المعالج"),
              _buildModernContainer(
                child: DropdownButtonFormField<String>(
                  value: selectedDoctor,
                  dropdownColor: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  icon: Icon(Icons.expand_more_rounded, color: primaryColor),
                  hint: const Text("اختر الطبيب"),
                  decoration: InputDecoration(prefixIcon: Icon(Icons.person_pin_outlined, color: primaryColor), border: InputBorder.none),
                  items: ["د. غيث أيمن", "د. سارة محمود"].map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                  onChanged: (val) => setState(() => selectedDoctor = val),
                ),
              ),
              const SizedBox(height: 30),
              _buildLabel("تحديد الموعد (إجباري)"),
              _buildDateTimePanel(),
              const SizedBox(height: 30),
              // بطاقة تفاصيل الموعد تظهر فقط عند اكتمال البيانات
              if (isReady) _buildImageStyleSummaryCard(),
              const SizedBox(height: 120),
            ],
          ),
        ),
        bottomSheet: _buildBottomConfirmPanel(isReady),
      ),
    );
  }

  Widget _buildImageStyleSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: primaryColor.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: primaryColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "موعد $selectedVisitType عند $selectedDoctor في ${days[selectedDate]} ديسمبر، ${times[selectedTime]}",
              style: TextStyle(color: primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBottomConfirmPanel(bool isReady) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF1F5F9)))),
      child: Row(
        children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("الإجمالي",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(
                      selectedService != null
                          ? "${selectedService!.price} ريال"
                          : "--",
                      style: TextStyle(
                          color: primaryColor,
                          fontSize: 22,
                          fontWeight: FontWeight.w900)),
                ]),
          ),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isReady ? primaryColor : cardBgColor,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                  side: BorderSide(color: primaryColor.withOpacity(0.2)),
                ),
                elevation: isReady ? 3 : 0,
              ),
              onPressed: () {
                if (isReady) {
                  // 1. تجميع البيانات المختارة بدقة
                  final Map<String, dynamic> dataToSend = {
                    "Title": selectedService!.name,
                    "Description": "نوع الخدمة: $selectedVisitType - الطبيب: $selectedDoctor",
                    "AppointmentDateTime": "${days[selectedDate]} ديسمبر 2024 ${times[selectedTime]}",
                    "Status": "Pending",
                    "Price": selectedService!.price,
                  };
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Payment(appointmentData: dataToSend),
                    ),
                  );
                } else {
                  // إظهار تنبيه إذا حاول الضغط والبيانات لم تكتمل
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("يرجى اختيار الموعد وكافة البيانات أولاً"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              child: Text(
                isReady ? "تأكيد الحجز" : "أكمل البيانات",
                style: TextStyle(
                    color: isReady ? Colors.white : primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildLabel(String text) => Padding(padding: const EdgeInsets.only(bottom: 10, right: 5), child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold,
      color: Color(0xFF334155))));
  Widget _buildModernContainer({required Widget child}) => Container(alignment: Alignment.center, height: 60, decoration: BoxDecoration(color: Colors.white,
      borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15,
      offset: const Offset(0, 8))]), child: child);

  Widget _buildDateTimePanel() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 8))]),
      child: Column(
        children: [
          SizedBox(
            height: 65,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedDate == index;
                return GestureDetector(
                  onTap: () => setState(() => selectedDate = index),
                  child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 55,
                      margin: const EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          color: isSelected ? primaryColor : background,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isSelected ? primaryColor : Colors.transparent)
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(days[index], style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.black)),
                        Text("ديسمبر", style: TextStyle(fontSize: 10, color: isSelected ? Colors.white70 : Colors.grey))
                      ])
                  ),
                );
              },
            ),
          ),
          const Divider(height: 30),
          Wrap(spacing: 10, runSpacing: 10, children: times.map((time) {
            int index = times.indexOf(time);
            bool isSelected = selectedTime == index;
            return GestureDetector(
                onTap: () => setState(() => selectedTime = index),
                child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                        color: isSelected ? primaryColor : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: isSelected ? primaryColor : Colors.grey.shade200)
                    ),
                    child: Text(time, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontSize: 12, fontWeight: FontWeight.bold))
                )
            );
          }).toList())
        ],
      ),
    );
  }
}