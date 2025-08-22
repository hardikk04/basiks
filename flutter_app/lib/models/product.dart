class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? comparePrice;
  final String categoryId;
  final String categoryName;
  final List<String> images;
  final String? brand;
  final String? sku;
  final int stock;
  final double? weight;
  final Dimensions? dimensions;
  final List<String> tags;
  final bool isActive;
  final bool isFeatured;
  final double rating;
  final int numReviews;
  final List<Review> reviews;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.comparePrice,
    required this.categoryId,
    required this.categoryName,
    required this.images,
    this.brand,
    this.sku,
    required this.stock,
    this.weight,
    this.dimensions,
    required this.tags,
    required this.isActive,
    required this.isFeatured,
    required this.rating,
    required this.numReviews,
    required this.reviews,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      comparePrice: json['comparePrice']?.toDouble(),
      categoryId: json['category']['_id'] ?? json['category'],
      categoryName: json['category']['name'] ?? '',
      images: List<String>.from(json['images']),
      brand: json['brand'],
      sku: json['sku'],
      stock: json['stock'],
      weight: json['weight']?.toDouble(),
      dimensions: json['dimensions'] != null ? Dimensions.fromJson(json['dimensions']) : null,
      tags: List<String>.from(json['tags'] ?? []),
      isActive: json['isActive'],
      isFeatured: json['isFeatured'],
      rating: json['rating'].toDouble(),
      numReviews: json['numReviews'],
      reviews: json['reviews'] != null 
          ? List<Review>.from(json['reviews'].map((x) => Review.fromJson(x)))
          : [],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'description': description,
      'price': price,
      'comparePrice': comparePrice,
      'category': categoryId,
      'images': images,
      'brand': brand,
      'sku': sku,
      'stock': stock,
      'weight': weight,
      'dimensions': dimensions?.toJson(),
      'tags': tags,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'rating': rating,
      'numReviews': numReviews,
      'reviews': reviews.map((x) => x.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  bool get hasDiscount => comparePrice != null && comparePrice! > price;
  double get discountPercentage => hasDiscount ? ((comparePrice! - price) / comparePrice! * 100).roundToDouble() : 0;
}

class Dimensions {
  final double? length;
  final double? width;
  final double? height;

  Dimensions({
    this.length,
    this.width,
    this.height,
  });

  factory Dimensions.fromJson(Map<String, dynamic> json) {
    return Dimensions(
      length: json['length']?.toDouble(),
      width: json['width']?.toDouble(),
      height: json['height']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'length': length,
      'width': width,
      'height': height,
    };
  }
}

class Review {
  final String id;
  final String userId;
  final String userName;
  final String? userAvatar;
  final int rating;
  final String comment;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.userId,
    required this.userName,
    this.userAvatar,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['_id'],
      userId: json['user']['_id'] ?? json['user'],
      userName: json['user']['name'] ?? '',
      userAvatar: json['user']['avatar'],
      rating: json['rating'],
      comment: json['comment'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
    };
  }
} 