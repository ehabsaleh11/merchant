class UserModel {
  final String id;
  final String name;
  final String phone;
  final String storeName;
  final String store_address;
  final String storeImage;
  final String category_name;
  final double rating;
  final double location_lat;
  final double location_lng;

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.storeName,
    required this.category_name,
    required this.store_address,
    required this.storeImage,
    required this.rating,
    required this.location_lat,
    required this.location_lng,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    id: map['id'],
    name: map['name'],
    phone: map['phone'],
    storeName: map['store_name'],
    category_name: map['category_name'],
    storeImage: map['storeImage']??"",
    store_address: map['store_address'],
    rating: map['rating']?.toDouble() ?? 0.0,
    location_lat: map['location_lat']?.toDouble() ?? 0.0,
    location_lng: map['location_lng']?.toDouble() ?? 0.0,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'phone': phone,
    'store_name': storeName,
    'category_name': category_name,
    'storeImage': storeImage,
    'store_address': store_address,
    'rating': rating,
    'location_lat': location_lat,
    'location_lng': location_lng,
  };
}
