class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final String category;
  final String imageUrl;
  final bool isFeatured;
  final int reviewCount;
  final bool isLocalAsset;  // ← MUST HAVE THIS

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.imageUrl,
    required this.isFeatured,
    required this.reviewCount,
    this.isLocalAsset = false,  // ← MUST HAVE THIS
  });

  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      rating: (map['rating'] ?? 0).toDouble(),
      category: map['category'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      isFeatured: map['isFeatured'] ?? false,
      reviewCount: map['reviewCount'] ?? 0,
      isLocalAsset: map['isLocalAsset'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'rating': rating,
      'category': category,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
      'reviewCount': reviewCount,
      'isLocalAsset': isLocalAsset,
    };
  }
}

class ProductCategory {
  static const String men = 'Men';
  static const String women = 'Woman';
  static const String all = 'All';
  
  static List<String> get categories => [all, men, women];
}