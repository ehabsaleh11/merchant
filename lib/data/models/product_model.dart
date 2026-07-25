class ProductModel {
  final String id;
  final String vendor_id;
  final String store_name;
  final String name;
  final String description;
  final double price;
  final int quantity;
  final double rating;
  final String category;
  final List<String> images;

  ProductModel({
    required this.id,
    required this.vendor_id,
    required this.store_name,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.rating,
    required this.category,
    required this.images,
  });

  // ----------- fromMap -----------
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] ?? '',
      vendor_id: map['vendor_id'] ?? '',
      store_name: map['store_name'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      quantity: map['quantity'] ?? 0,
      rating: (map['rating'] ?? 0).toDouble(),
      category: map['category'] ?? '',
      images: List<String>.from(map['images'] ?? []),
    );
  }

  // ----------- toMap -----------
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'vendor_id': vendor_id,
      'store_name': store_name,
      'name': name,
      'description': description,
      'price': price,
      'quantity': quantity,
      'rating': rating,
      'category': category,
      'images': images,
    };
  }

  // ----------- copyWith -----------
  ProductModel copyWith({
    String? id,
    String? userId,
    String? store_name,
    String? name,
    String? description,
    double? price,
    int? quantity,
    double? rating,
    String? category,
    List<String>? images,
  }) {
    return ProductModel(
      id: id ?? this.id,
      vendor_id: userId ?? this.vendor_id,
      store_name: store_name ?? this.store_name,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      images: images ?? this.images,
    );
  }

  // ----------- empty object -----------
  factory ProductModel.empty() {
    return ProductModel(
      id: '',
      vendor_id: '',
      store_name: '',
      name: '',
      description: '',
      price: 0,
      quantity: 0,
      rating: 0,
      category: '',
      images: const [],
    );
  }
}
