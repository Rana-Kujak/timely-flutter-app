import 'package:flutter/material.dart';

class ClientProfile extends StatefulWidget {
  final String? userName;
  final String? userEmail;

  const ClientProfile({super.key, this.userName, this.userEmail});

  @override
  State<ClientProfile> createState() => _ClientProfileState();
}

class _ClientProfileState extends State<ClientProfile> {
  bool _isDarkMode = false;
  late String currentUserName;
  late String currentUserEmail;

  final Color primaryDark = const Color(0xFF0F3443);
  final Color accentColor = const Color(0xFF00B4D8);
  final Color primaryLight = const Color(0xFF34E89E);
  final Color darkBg = const Color(0xFF0B0E11);
  final Color lightBg = const Color(0xFFF8FAFC);

  @override
  void initState() {
    super.initState();
    currentUserName = widget.userName ?? " مستخدم جديد";
    currentUserEmail = widget.userEmail ?? "user@gmail.com";
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _isDarkMode ? darkBg : lightBg;
    final cardColor = _isDarkMode ? const Color(0xFF161B22) : Colors.white;
    final textColor = _isDarkMode ? const Color(0xFFE6EDF3) : const Color(0xFF1E293B);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bgColor,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              _buildModernHeader(context),
              Transform.translate(
                offset: const Offset(0, -50),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      _buildEnhancedUserInfoCard(cardColor, textColor),
                      const SizedBox(height: 30),
                      _buildSectionLabel("إدارة الحساب", textColor),
                      _buildGlassCard(cardColor, [
                        _buildMenuTile(Icons.person_outline_rounded, "تعديل الملف الشخصي", accentColor, textColor, () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditProfilePage(
                                name: currentUserName,
                                email: currentUserEmail,
                                isDark: _isDarkMode,
                              ),
                            ),
                          );
                          if (result != null && result is Map<String, String>) {
                            setState(() {
                              currentUserName = result['name']!;
                              currentUserEmail = result['email']!;
                            });
                          }
                        }),
                        _buildMenuTile(Icons.calendar_month_outlined, "مواعيدي",
                            Colors.orange, textColor, () {}),
                      ]),
                      const SizedBox(height: 25),
                      _buildSectionLabel("التفضيلات", textColor),
                      _buildGlassCard(cardColor, [
                        _buildThemeSwitcher(textColor),
                        _buildMenuTile(Icons.logout_rounded, "تسجيل الخروج",
                            Colors.redAccent, textColor, () {}),
                      ]),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- الهيدر الاحترافي مع زر الرجوع ---
  Widget _buildModernHeader(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryDark, accentColor],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(60)),
      ),
      child: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 15,
              right: 20,
              child: InkWell(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
                ),
              ),
            ),
            Positioned(
              left: -30,
              top: -30,
              child: CircleAvatar(radius: 70, backgroundColor: Colors.white.withOpacity(0.05)),
            ),
          ],
        ),
      ),
    );
  }

  // --- بطاقة المستخدم وتنسيق الأيقونة الجديد ---
  Widget _buildEnhancedUserInfoCard(Color cardColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(_isDarkMode ? 0.4 : 0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(colors: [primaryLight, accentColor]),
            ),
            child: CircleAvatar(
              radius: 46,
              backgroundColor: cardColor,
              child: Icon(Icons.person_rounded, size: 55, color: accentColor.withOpacity(0.8)),
            ),
          ),
          const SizedBox(height: 16),
          Text(currentUserName, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: textColor)),
          const SizedBox(height: 4),
          Text(currentUserEmail, style: TextStyle(fontSize: 14, color: textColor.withOpacity(0.5))),
        ],
      ),
    );
  }

  Widget _buildMenuTile(IconData icon, String title, Color iconColor, Color textColor, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textColor)),
      trailing: Icon(Icons.chevron_left_rounded, color: textColor.withOpacity(0.3)),
      onTap: onTap,
    );
  }

  Widget _buildThemeSwitcher(Color textColor) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.blueGrey.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
        child: Icon(_isDarkMode ? Icons.nightlight_round : Icons.wb_sunny_rounded, color: Colors.blueGrey),
      ),
      title: Text("الوضع الليلي", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: textColor)),
      trailing: Switch.adaptive(
        value: _isDarkMode,
        activeColor: accentColor,
        onChanged: (v) => setState(() => _isDarkMode = v),
      ),
    );
  }

  Widget _buildGlassCard(Color cardColor, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: _isDarkMode ? Colors.white10 : Colors.black.withOpacity(0.01)),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildSectionLabel(String label, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(right: 15, bottom: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: textColor.withOpacity(0.4), letterSpacing: 0.5)),
      ),
    );
  }
}

// --- صفحة التعديل الاحترافية بنسق موحد ---
class EditProfilePage extends StatefulWidget {
  final String name;
  final String email;
  final bool isDark;
  const EditProfilePage({super.key, required this.name, required this.email, required this.isDark});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _nController;
  late TextEditingController _eController;

  @override
  void initState() {
    super.initState();
    _nController = TextEditingController(text: widget.name);
    _eController = TextEditingController(text: widget.email);
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldBg = widget.isDark ? const Color(0xFF0B0E11) : const Color(0xFFF8FAFC);
    final inputBg = widget.isDark ? const Color(0xFF161B22) : Colors.white;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: scaffoldBg,
        appBar: AppBar(
          title: const Text("تعديل البيانات", style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: const Color(0xFF0F3443),
          elevation: 0,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              CircleAvatar(
                radius: 50,
                backgroundColor: const Color(0xFF00B4D8).withOpacity(0.1),
                child: const Icon(Icons.camera_alt_outlined, size: 35, color: Color(0xFF00B4D8)),
              ),
              const SizedBox(height: 40),
              _buildField("الاسم الكامل", _nController, inputBg, widget.isDark),
              const SizedBox(height: 20),
              _buildField("البريد الإلكتروني", _eController, inputBg, widget.isDark),
              const SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00B4D8),
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  elevation: 5,
                ),
                onPressed: () => Navigator.pop(context, {'name': _nController.text, 'email': _eController.text}),
                child: const Text("حفظ التغييرات", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, Color bg, bool isDark) {
    return TextField(
      controller: controller,
      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDark ? Colors.white60 : Colors.black45),
        filled: true,
        fillColor: bg,
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: const BorderSide(color: Color(0xFF00B4D8), width: 2)),
      ),
    );
  }
}