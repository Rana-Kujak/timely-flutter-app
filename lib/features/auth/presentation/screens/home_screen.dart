import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';
import 'package:timely/appointment/presentation/screens/appointment_screen.dart';
import 'package:timely/features/auth/presentation/screens/login_screen.dart';
import 'package:timely/features/auth/presentation/screens/profile_screen.dart';
import 'package:timely/features/auth/presentation/screens/welcome_screen.dart';
import 'package:timely/payment/presentation/screens/payment_screen.dart';
import 'package:timely/services/presentation/screens/services_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = "أهلاً بك ضيفنا العزيز";
  String? selectedSpecialty;

  List<BoxShadow> _buildDefaultShadow() {
    return [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 12,
        offset: const Offset(0, 5),
      ),
    ];
  }

  Widget _buildCircle(double left, double top) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: 516,
        height: 516,
        decoration: const ShapeDecoration(
          color: Color(0xFFEAEBF5),
          shape: OvalBorder(),
        ),
      ),
    );
  }

  Widget _buildSearchBar() => Container(
    width: 358,
    height: 48,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: _buildDefaultShadow(),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButtonFormField<String>(
        decoration: const InputDecoration(
          hintText: ' ...اختر التخصص ',
          hintStyle: TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 200),
        ),
        style: const TextStyle(color: Colors.black, fontSize: 18),
        icon: const Icon(Remix.arrow_down_s_line, color: Color(0xFF0095B4), size: 35,),
        isExpanded: true,
        value: selectedSpecialty,
        items: <String>['أسنان', 'أطفال', 'جلدية', 'عظام', 'عيون'].map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(value),
            ),
          );
        }).toList(),
        onChanged: (newValue) {
          setState(() {
            selectedSpecialty = newValue;
          });
          if (newValue != null) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ServicesListScreen()));
          }
        },
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      backgroundColor: Colors.white,
      body: Builder(
        builder: (context) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              color: const Color(0xFF0095B4),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
            child: Stack(
              children: [
                _buildCircle(-202, -84),
                _buildCircle(89, 607),
                Positioned(
                  right: 29,
                  top: 69,
                  child: IconButton(
                    icon: const Icon(Remix.menu_3_line, color: Colors.white, size: 30),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
                Positioned(
                  right: 39,
                  top: 120,
                  child: Text(userName,
                      style: const TextStyle(color: Color(0xFF434343), fontSize: 20, fontWeight: FontWeight.w700)),
                ),
                Positioned(
                  left: 35,
                  top: 75,
                  child: GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ClientProfile())),
                    child: Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: _buildDefaultShadow()),
                      child: const Center(child: Icon(Remix.user_3_line, size: 40, color: Color(0xFF0095B4))),
                    ),
                  ),
                ),
                Positioned(
                  top: 176,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      _buildSearchBar(),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: 358,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child: _buildCategoryBtn(context, "تسجيل دخول", Remix.login_box_line, const LoginScreen())),
                            const SizedBox(width: 15),
                            Expanded(child: _buildCategoryBtn(context, "اتصل بنا", Remix.customer_service_2_line, const ServicesListScreen())),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      _buildPromoCard(context),
                    ],
                  ),
                ),

                // كروت نخبة الأطباء والدفع الإلكتروني
                _buildDoctorCard(context, 35, 577, "الدفع الالكتروني", "سداد سريع وآمن", Remix.bank_card_line, const Payment(appointmentData: {})),
                _buildDoctorCard(context, 224, 577, "نخبة الأطباء", "أمهر المتخصصين", Remix.stethoscope_line, const ServicesListScreen()),

                Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomNav(context)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDoctorCard(BuildContext context, double left, double top, String name, String spec, IconData icon, Widget screen) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
        child: Container(
          width: 169,
          height: 185,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: _buildDefaultShadow()),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: const Color(0xFF0095B4).withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, size: 40, color: const Color(0xFF0095B4)),
              ),
              const SizedBox(height: 12),
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Text(spec, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, color: Colors.grey, height: 1.2)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Welcome())),
      child: Container(
        width: 359,
        height: 189,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: _buildDefaultShadow()),
        child: Stack(
          children: [
            _buildPromoDecoration(-60, 70, 178, 199),
            _buildPromoDecoration(60, 285, 168, 299),
            const Positioned(
              right: 50, top: 25,
              child: Text(' 🩺 Timely | رفيقك الصحي ', style: TextStyle(color: Color(0xFF0095B4), fontSize: 24, fontWeight: FontWeight.w900)),
            ),
            const Positioned(
              right: 18, top: 70,
              child: SizedBox(
                width: 280,
                child: Text('رعايتك الصحية تبدأ بضغطة زر احجز موعدك وتواصل مع أمهر الأطباء', style: TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w600, color: Colors.black54)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoDecoration(double top, double left, double width, double height) => Positioned(
    left: left, top: top,
    child: Container(
      transform: Matrix4.identity()..rotateZ(1),
      width: width, height: height,
      decoration: BoxDecoration(color: const Color(0x19242F9B), borderRadius: BorderRadius.circular(20)),
    ),
  );

  Widget _buildCategoryBtn(BuildContext context, String label, IconData icon, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
      child: Container(
        height: 48,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: _buildDefaultShadow()),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: const Color(0xFF0095B4)),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) => Drawer(
    child: Column(
      children: [
        const UserAccountsDrawerHeader(
          accountName: Text('Rana'),
          accountEmail: Text('rana@gmail.com'),
          currentAccountPicture: CircleAvatar(backgroundColor: Colors.white54, child: Text('R', style: TextStyle(fontSize: 40.0, color: Colors.blue))),
          decoration: BoxDecoration(color: Color(0xFF0095B4)),
        ),
        ListTile(leading: const Icon(Remix.global_line), title: const Text(' اللغة '), onTap: () {}),
        ListTile(leading: const Icon(Remix.logout_box_r_line), title: const Text('تسجيل خروج '), onTap: () {}),
      ],
    ),
  );

  Widget _buildBottomNav(BuildContext context) => Container(
    height: 90,
    decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(25)), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _navItem(context, Remix.home_heart_line, "الخدمات", const ServicesListScreen()),
        _navItem(context, Remix.calendar_check_line, "المواعيد", const AppointmentScreen()),
        _navItem(context, Remix.settings_4_line, "الاعدادات", const AppointmentScreen()),
        _navItem(context, Remix.user_smile_line, "الملف الشخصي ", const ClientProfile()),
      ],
    ),
  );

  Widget _navItem(BuildContext context, IconData icon, String label, Widget screen) => GestureDetector(
    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => screen)),
    child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, color: const Color(0xFF0095B4), size: 32), Text(label, style: const TextStyle(fontSize: 12))]),
  );
}