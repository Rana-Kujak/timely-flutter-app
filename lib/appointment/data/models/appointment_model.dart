class AppointmentModel {
  final int id;
  final String title;
  final String? description;
  final DateTime? appointmentDateTime;
  final String? status;
  final String? updatedAt;
  final String? clientId;
  final String? employeeId;

  AppointmentModel({
    required this.id,
    required this.title,
    this.description,
    this.appointmentDateTime,
    this.status,
    this.updatedAt,
    this.clientId,
    this.employeeId,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] is String
          ? int.tryParse(json['id']) ?? 0
          : (json['id'] ?? 0),
      title: json['Title'] ?? json['titleAr'] ?? json['title'] ?? '',
      description: json['Description'] ?? json['description'],
      appointmentDateTime: json['AppointmentDateTime'] != null
          ? DateTime.tryParse(json['AppointmentDateTime'])
          : null,
      status: json['Status'] ?? json['status'],
      updatedAt: json['UpdatedAt'] ?? json['updatedAt'],
      clientId: json['ClientId'] ?? json['clientId'],
      employeeId: json['EmployeeId'] ?? json['employeeId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'Title': title,
      'Description': description,
      'AppointmentDateTime': appointmentDateTime?.toIso8601String(),
      'Status': status,
      'UpdatedAt': updatedAt,
      'ClientId': clientId,
      'EmployeeId': employeeId,
    };
  }
}