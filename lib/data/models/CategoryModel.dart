class CategoryModel {
  final String id;
  final String vendor_id;
  final String category_name;
  final String? icon;

  CategoryModel({
    required this.id,
    required this.vendor_id,
    required this.category_name,
    this.icon,
  });

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'],
      vendor_id: map['vendor_id'],
      category_name: map['category_name'],
      icon: map['icon'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'vendor_id': vendor_id,
      'category_name': category_name,
      'icon': icon,
    };
  }
}
