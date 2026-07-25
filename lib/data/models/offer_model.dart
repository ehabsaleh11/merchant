class OfferModel {
  final String id;
  final String productId;
  final String vendor_id; // لو انت عايز تحفظ صاحب العرض
  final String imageUrl;
  final String description;

  OfferModel({
    required this.id,
    required this.productId,
    required this.vendor_id,
    required this.imageUrl,
    required this.description,
  });

  factory OfferModel.fromMap(Map<String, dynamic> map) => OfferModel(
    id: map['id'] as String,
    productId: map['product_id'] as String,
    vendor_id: map['vendor_id'] as String,
    imageUrl: map['image_url'] as String,
    description: map['description'] as String,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'product_id': productId,
    'vendor_id': vendor_id,
    'image_url': imageUrl,
    'description': description,
  };
}
