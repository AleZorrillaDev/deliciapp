class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final bool available;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.available,
  });

  Map<String, dynamic> toMap() => {
        "name": name,
        "description": description,
        "price": price,
        "imageUrl": imageUrl,
        "available": available,
      };

  factory Product.fromMap(String id, Map<String, dynamic> map) => Product(
        id: id,
        name: map["name"],
        description: map["description"],
        price: (map["price"] as num).toDouble(),
        imageUrl: map["imageUrl"],
        available: map["available"] ?? true,
      );
}
