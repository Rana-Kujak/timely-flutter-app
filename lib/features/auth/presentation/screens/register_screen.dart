import 'package:flutter/material.dart';
import 'package:timely/features/auth/presentation/screens/login_screen.dart';
import '../../data/models/register_request.dart';
import '../../data/services/auth_api_service.dart';
import '../widgets/app_text_form.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controllers
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _birthDateCtrl = TextEditingController();
  final _api = AuthApiService();

  bool _acceptedPolicy = false;
  bool _loading = false;
  String? _gender;
  DateTime? _birthDate;
  String? _country;

  static const List<String> _countries = [
    'المملكة العربية السعودية', 'مصر', 'الإمارات', 'الكويت', 'قطر',
    'البحرين', 'عمان', 'الأردن', 'العراق', 'لبنان', 'سوريا', 'اليمن',
    'المغرب', 'الجزائر', 'تونس', 'ليبيا', 'السودان', 'تركيا',
  ];

  @override
  void dispose() {
    _fullName.dispose(); _email.dispose(); _password.dispose();
    _confirmPassword.dispose(); _birthDateCtrl.dispose(); _phone.dispose();
    super.dispose();
  }

  void _openPrivacyPolicy() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
              const SizedBox(height: 20),
              const Text('سياسة الخصوصية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              const Text('نحن في تطبيق Timely ملتزمون بحماية خصوصيتك وضمان سرية بياناتك.', textAlign: TextAlign.center),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      initialDate: _birthDate ?? DateTime(2000),
    );
    if (picked != null) {
      setState(() {
        _birthDate = picked;
        _birthDateCtrl.text = '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _onRegister() async {
    if (_gender == null || _country == null || _birthDate == null) {
      _showSnackBar('❌ من فضلك أكمل كافة البيانات');
      return;
    }
    if (_password.text.trim() != _confirmPassword.text.trim()) {
      _showSnackBar('❌ تأكيد كلمة المرور لا يطابق');
      return;
    }
    if (!_acceptedPolicy) {
      _showSnackBar('❌ رجاءً وافق على سياسة الخصوصية');
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);
    try {
      final req = RegisterRequest(
        fullName: _fullName.text.trim(),
        gender: _gender!,
        birthDate: _birthDate!,
        email: _email.text.trim(),
        password: _password.text.trim(),
        confirmPassword: _confirmPassword.text.trim(),
        country: _country!,
        phone: _phone.text.trim(),
      );
      await _api.register(req);
      if (!mounted) return;
      _showSnackBar('✅ تم إنشاء الحساب بنجاح');
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    } catch (e) {
      if (!mounted) return;
      _showSnackBar('❌ $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showSnackBar(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m), behavior: SnackBarBehavior.floating));

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF00ACC1);
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade300),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 45,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const Text('إنشاء حساب جديد',
                      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF2D3142))),
                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppTextForm(controller: _fullName, label: 'الاسم كامل', icon: const Icon(Icons.person_outline, color: primaryColor)),
                        const SizedBox(height: 12),
                        AppTextForm(controller: _email, label: 'البريد الإلكتروني', icon: const Icon(Icons.email_outlined, color: primaryColor)),
                        const SizedBox(height: 12),

                        // Gender Option
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(color: const Color(0xFFF0F2F5), borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              _genderOption('male', 'ذكر', primaryColor),
                              _genderOption('female', 'أنثى', primaryColor),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _birthDateCtrl,
                                readOnly: true,
                                onTap: _pickBirthDate,
                                style: const TextStyle(fontSize: 13),
                                decoration: InputDecoration(
                                  labelText: 'تاريخ الميلاد',
                                  prefixIcon: const Icon(Icons.calendar_month_outlined, color: primaryColor, size: 18),
                                  border: inputBorder,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                value: _country,
                                isExpanded: true, // يمنع تمدد النص خارج الصندوق
                                items: _countries.map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Text(c, style: const TextStyle(fontSize: 12), overflow: TextOverflow.ellipsis)
                                )).toList(),
                                onChanged: (v) => setState(() => _country = v),
                                decoration: InputDecoration(
                                  labelText: 'الجنسية',
                                  prefixIcon: const Icon(Icons.public_outlined, color: primaryColor, size: 18),
                                  border: inputBorder,
                                  contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        AppTextForm(controller: _phone, label: 'رقم الهاتف', icon: const Icon(Icons.phone_android_outlined, color: primaryColor)),
                        const SizedBox(height: 12),
                        AppTextForm(controller: _password, label: 'كلمة المرور', obscure: true, icon: const Icon(Icons.lock_outline, color: primaryColor)),
                        const SizedBox(height: 12),
                        AppTextForm(controller: _confirmPassword, label: 'تأكيد كلمة المرور', obscure: true, icon: const Icon(Icons.lock_clock_outlined, color: primaryColor)),

                        const SizedBox(height: 10),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            SizedBox(
                              height: 24,
                              width: 24,
                              child: Checkbox(
                                value: _acceptedPolicy,
                                activeColor: primaryColor,
                                onChanged: (v) => setState(() => _acceptedPolicy = v ?? false),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: InkWell(
                                onTap: _openPrivacyPolicy,
                                splashColor: primaryColor.withOpacity(0.1),
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 8.0),
                                  child: Text(
                                    'أوافق على سياسة الخصوصية',
                                    style: TextStyle(
                                        fontSize: 13,
                                        decoration: TextDecoration.underline,
                                        color: Colors.blueGrey
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        PrimaryButton(text: 'موافق', loading: _loading, onPressed: _onRegister),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  TextButton(
                    onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(color: Colors.black87, fontSize: 14),
                        children: [
                          TextSpan(text: 'لديك حساب بالفعل؟ '),
                          TextSpan(text: 'تسجيل دخول', style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _genderOption(String value, String label, Color color) {
    bool isSelected = _gender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 13, color: isSelected ? color : Colors.grey, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        ),
      ),
    );
  }
}