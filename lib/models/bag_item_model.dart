import 'package:cloud_firestore/cloud_firestore.dart';

class CartItemModel {
  final String id;
  final String productId;
  final String productName;
  final String productImage;
  final double productPrice;
  final int quantity;
  final int size;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.productPrice,
    required this.quantity,
    required this.size,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'productPrice': productPrice,
      'quantity': quantity,
      'size': size,
    };
  }

  factory CartItemModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CartItemModel(
      id: data['id'] as String,
      productId: data['productId'] as String,
      productName: data['productName'] as String,
      productImage: data['productImage'] as String,
      productPrice: (data['productPrice'] as num).toDouble(),
      quantity: data['quantity'] as int,
      size: data['size'] as int,
    );
  }
}
