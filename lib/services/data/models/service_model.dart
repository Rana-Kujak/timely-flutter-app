class ServiceModel {
  final int id;
  final String uid;
  final String name;
  final double price;
  final bool isActive;
  final int? typeServiceId;
  final int departmentId;
  final String? description;

  ServiceModel({
    required this.id,
    required this.uid,
    required this.name,
    required this.price,
    required this.isActive,
    this.typeServiceId,
    required this.departmentId,
    this.description,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
        id: json['id'] ?? 0,
        uid: json['uid'] ?? '',
        name: json['name'] ?? '',
        price: (json['price'] ?? 0).toDouble(),
        isActive: json['isActive'] ?? false,
        typeServiceId: json['typeServiceId'],
        departmentId: json['departmentId'] ?? 0,
        description: json['description'],
    );
  }
}
