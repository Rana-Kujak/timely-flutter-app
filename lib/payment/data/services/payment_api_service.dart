import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../config/api_config.dart';
import '../models/payment_model.dart';

class PaymentApiService {
  // جلب جميع المدفوعات
  Future<List<PaymentModel>> getPayments() async {
    final uri = Uri.parse(ApiConfig.paymentByIdEndpoint);
    final res = await http.get(uri, headers: {
      'Accept': 'application/json',
    });

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data is List) {
        return data.map((e) => PaymentModel.fromJson(e)).toList();
      }
      // لو الـ API بترجع {data:[...]}
      if (data is Map && data['data'] is List) {
        return (data['data'] as List)
            .map((e) => PaymentModel.fromJson(e))
            .toList();
      }
      throw Exception('Unexpected response shape');
    } else {
      final msg = res.body.isNotEmpty ? res.body : 'Failed to load payments';
      throw Exception('❌ $msg');
    }
  }

  // جلب دفعة بواسطة ID
  Future<PaymentModel> getPaymentById(int id) async {
    final uri = Uri.parse('${ApiConfig.paymentByIdEndpoint}/$id');
    final res = await http.get(uri, headers: {'Accept': 'application/json'});

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return PaymentModel.fromJson(data);
    } else {
      final msg = res.body.isNotEmpty ? res.body : 'Failed to load payment';
      throw Exception('❌ $msg');
    }
  }
}
