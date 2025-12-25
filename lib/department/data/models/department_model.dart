class DepartmentModel {
  final int id;
  final String name;
  final String? imageUrl;
  final String? description;

  DepartmentModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.description,
  });

  factory DepartmentModel.fromJson(Map<String, dynamic> json) {
    return DepartmentModel(
      id: json['id'] is String
          ? int.tryParse(json['id']) ?? 0
          : (json['id'] ?? 0),
      name: json['name'] ?? json['nameAr'] ?? json['title'] ?? '',
      imageUrl: json['imageUrl'] ?? json['image'] ?? json['iconUrl'],
      description: json['Description'] ?? json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'description': description,
    };
  }
}