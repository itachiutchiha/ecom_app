import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/bag_item_model.Dart';

class OrderModel {
  final String id;
  final String userId;
  final List<CartItemModel> items;
  final double totalPrice;
  final String status; // pending, processing, shipped, delivered, cancelled
  final String paymentMethod; // "cash_on_delivery", "card"
  final String address;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.status,
    required this.paymentMethod,
    required this.address,
    required this.createdAt,
  });

  factory OrderModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return OrderModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      items: (data['items'] as List)
          .map((item) => CartItemModel.fromMap(item))
          .toList(),
      totalPrice: (data['totalPrice'] ?? 0).toDouble(),
      status: data['status'] ?? 'pending',
      paymentMethod: data['paymentMethod'] ?? 'cash_on_delivery',
      address: data['address'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() => {
    'userId': userId,
    'items': items.map((item) => item.toMap()).toList(),
    'totalPrice': totalPrice,
    'status': status,
    'paymentMethod': paymentMethod,
    'address': address,
    'createdAt': FieldValue.serverTimestamp(),
  };
}
