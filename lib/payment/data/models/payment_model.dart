class PaymentModel {
  final int id;
  final double amount;
  final String paymentMethod;
  final String appointmentId;
  final String clientId;
  final String? status;

  PaymentModel({
    required this.id,
    required this.amount,
    required this.paymentMethod,
    required this.appointmentId,
    required this.clientId,
    this.status,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] is String ? int.tryParse(json['id']) ?? 0 : (json['id'] ?? 0),
      amount: json['amount'] is String ? double.tryParse(json['amount']) ?? 0.0 : (json['amount'] ?? 0.0),
      paymentMethod: json['PaymentMethod'] ?? json['paymentMethod'] ?? '',
      appointmentId: json['AppointmentId'] ?? json['appointmentId'] ?? '',
      clientId: json['ClientId'] ?? json['clientId'] ?? '',
      status: json['Status'] ?? json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'PaymentMethod': paymentMethod,
      'AppointmentId': appointmentId,
      'ClientId': clientId,
      'Status': status,
    };
  }
}