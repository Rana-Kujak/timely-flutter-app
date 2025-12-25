import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:timely/department/data/models/department_model.dart';
import '../../../../config/api_config.dart';

class DepartmentApiService {
  Future<List<DepartmentModel>> getDepartments() async {
    final uri = Uri.parse(ApiConfig.departmentByIdEndpoint);
    final res = await http.get(uri, headers: {
      'Accept': 'application/json',
    });

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      // متوقع Array من الأقسام (Departments)
      final list = (data as List)
          .map((e) => DepartmentModel.fromJson(e))
          .toList();

      return list;
    } else {
      final msg = res.body.isNotEmpty ? res.body : 'Failed to load departments';
      throw Exception('❌ $msg');
    }
  }
}