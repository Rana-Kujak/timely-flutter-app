import 'package:flutter/material.dart';
import '../../data/models/service_model.dart';
import '../../data/services/service_api_service.dart';
import '../screens/service_details_screen.dart';
import '../screens/services_list_screen.dart';

class ServicesListScreen extends StatefulWidget {
  const ServicesListScreen({super.key});

  @override
  State<ServicesListScreen> createState() => _ServicesListScreenState();
}

class _ServicesListScreenState extends State<ServicesListScreen> {
  final ServiceApiService _apiService = ServiceApiService();

  List<ServiceModel> _allServices = [];      // لتخزين البيانات القادمة من الـ API
  List<ServiceModel> _filteredServices = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  // جلب البيانات من الـ API
  Future<void> _fetchData() async {
    try {
      final data = await _apiService.getProducts();
      setState(() {
        _allServices = data;
        _filteredServices = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  // ميثود البحث الذكي بالعربي
  void _runFilter(String enteredKeyword) {
    String searchKey = _normalizeArabic(enteredKeyword);
    List<ServiceModel> results = [];

    if (searchKey.isEmpty) {
      results = _allServices;
    } else {
      results = _allServices.where((service) {
        return _normalizeArabic(service.name).contains(searchKey);
      }).toList();
    }

    setState(() {
      _filteredServices = results;
    });
  }

  // توحيد الحروف العربية لضمان دقة البحث
  String _normalizeArabic(String text) {
    return text
        .replaceAll(RegExp(r'[أإآا]'), 'ا')
        .replaceAll(RegExp(r'[ةه]'), 'ه')
        .replaceAll(RegExp(r'[ىي]'), 'ي')
        .trim()
        .toLowerCase();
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
          title: const Text("إختر التخصص",
              style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 19)),
        ),
        body: Column(
          children: [
            _buildSearchBar(),
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator()) // حالة التحميل
                  : _errorMessage.isNotEmpty
                  ? Center(child: Text(_errorMessage))
                  : _filteredServices.isNotEmpty
                  ? GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: _filteredServices.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  return KhadamatCard(
                    service: _filteredServices[index],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ServiceDetailsScreen(service: _filteredServices[index])),
                    ),
                  );
                },
              )
                  : const Center(child: Text("لا توجد نتائج مطابقة")),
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
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15)],
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              margin: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF0487A3), Color(0xFF5BDFDF)]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Text("بحث", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            ),
            Expanded(
              child: TextField(
                onChanged: _runFilter,
                decoration: const InputDecoration(
                  hintText: "ابحث عن التخصص...",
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