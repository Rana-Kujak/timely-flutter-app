import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:timely/appointment/data/models/appointment_model.dart';
import '../../../../config/api_config.dart';

class CategoryApiService {
  Future<List<AppointmentModel>> getAppointment() async {
    final uri = Uri.parse(ApiConfig.appointmentByIdEndpoint);
    final res = await http.get(uri, headers: {
      'Accept': 'application/json',
    });

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      // متوقع Array من التصنيفات (Appointments)
      final list = (data as List)
          .map((e) => AppointmentModel.fromJson(e))
          .toList();

      return list;
    } else {
      final msg = res.body.isNotEmpty ? res.body : 'Failed to load categories';
      throw Exception('❌ $msg');
    }
  }
}