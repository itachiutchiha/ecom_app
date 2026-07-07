class ProductModel {
  final String id;
  final double price;
  final String imageUrl;
  final int discount;
  final int rating;
  final String category;
  final String title;
  ProductModel({
    required this.id,
    required this.price,
    required this.imageUrl,
    required this.discount,
    required this.rating,
    required this.category,
    required this.title,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json, String id) {
    return ProductModel(
      id: id,
      price: json['price'] is int ? 45.45 : json['price'],
      imageUrl: json['imageUrl'],
      discount: json['discount'],
      rating: json['rating'],
      category: json['category'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'price': price,
      'imageUrl': imageUrl,
      'discount': discount,
      'rating': rating,
      'category': category,
      'title': title,
    };
  }
}
