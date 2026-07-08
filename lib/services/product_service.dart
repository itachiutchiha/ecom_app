import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/bag_item_model.dart';
import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/utils/helpers/uuid_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

abstract class ProductService {
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getNewProducts();
  Future<List<ProductModel>> getDiscountedProducts();
  Future<void> addProductToFavorites(ProductModel product);
  Future<List<ProductModel>> getFavoriteProducts();
  Future<void> deleteFromFavorites(String id);
  Future<void> addToCart(CartItemModel cartItem);
  Future<List<CartItemModel>> getCartItem();
  Future<void> updateProductSize(String cartItemId, int newSize);
  Future<void> deleteFromProductCart(String id);
  Future<String> placeOrder(
    List<CartItemModel> cartItems,
    double totalPrice,
    String address,
    String paymentMethod,
  );
  Future<List<OrderModel>> getAllOrders();
}

class ProductServiceImpl extends ProductService {
  final db = FirebaseFirestore.instance;

  String? _getCurrentUserId() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      debugPrint('Error: User not authenticated');
    }
    return uid;
  }

  @override
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final snapshot = await db.collection('products').get();
      final products = snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
          .toList();
      return products;
    } catch (e) {
      debugPrint('Error fetching all products: $e');
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getDiscountedProducts() async {
    try {
      final snapshot = await db
          .collection('products')
          .where('discount', isNotEqualTo: 0)
          .get();
      final products = snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
          .toList();
      return products;
    } catch (e) {
      debugPrint('Error fetching discounted products: $e');
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getNewProducts() async {
    try {
      final snapshot = await db
          .collection('products')
          .where('discount', isEqualTo: 0)
          .get();
      final products = snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
          .toList();
      return products;
    } catch (e) {
      debugPrint('Error fetching new products: $e');
      rethrow;
    }
  }

  @override
  Future<List<ProductModel>> getFavoriteProducts() async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final favoritesReference = db
          .collection('users')
          .doc(uid)
          .collection('favorites');
      final snapshot = await favoritesReference.get();
      return snapshot.docs
          .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('Error fetching favorite products: $e');
      rethrow;
    }
  }

  @override
  Future<void> addProductToFavorites(ProductModel product) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final favoritesReference = db
          .collection('users')
          .doc(uid)
          .collection('favorites');
      await favoritesReference.doc(product.id).set(product.toJson());
      debugPrint('Product added to favorites: ${product.id}');
    } catch (e) {
      debugPrint('Error adding product to favorites: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteFromFavorites(String id) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final favoritesReference = db
          .collection('users')
          .doc(uid)
          .collection('favorites');
      await favoritesReference.doc(id).delete();
      debugPrint('Product removed from favorites: $id');
    } catch (e) {
      debugPrint('Error deleting from favorites: $e');
      rethrow;
    }
  }

  @override
  Future<void> addToCart(CartItemModel cartItem) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final cartReference = db
          .collection('users')
          .doc(uid)
          .collection('cart');
      await cartReference.doc(cartItem.id).set(cartItem.toMap());
      debugPrint('Item added to cart: ${cartItem.id}');
    } catch (e) {
      debugPrint('Error adding to cart: $e');
      rethrow;
    }
  }

  @override
  Future<List<CartItemModel>> getCartItem() async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final cartReference = db
          .collection('users')
          .doc(uid)
          .collection('cart');
      final snapshot = await cartReference.get();
      return snapshot.docs.map((doc) => CartItemModel.fromDoc(doc)).toList();
    } catch (e) {
      debugPrint('Error fetching cart items: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateProductSize(String cartItemId, int newSize) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final cartReference = db
          .collection('users')
          .doc(uid)
          .collection('cart');
      await cartReference.doc(cartItemId).update({'quantity': newSize});
      debugPrint('Cart item updated: $cartItemId, new quantity: $newSize');
    } catch (e) {
      debugPrint('Error updating product size: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteFromProductCart(String id) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final cartReference = db
          .collection('users')
          .doc(uid)
          .collection('cart');
      await cartReference.doc(id).delete();
      debugPrint('Item removed from cart: $id');
    } catch (e) {
      debugPrint('Error deleting from cart: $e');
      rethrow;
    }
  }

  @override
  Future<String> placeOrder(
    List<CartItemModel> cartItems,
    double totalPrice,
    String address,
    String paymentMethod,
  ) async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final ordersReference = db.collection('orders');
      String orderId = uuid.v4();
      OrderModel orderModel = OrderModel(
        id: orderId,
        userId: uid,
        items: cartItems,
        totalPrice: totalPrice,
        status: 'Processing',
        paymentMethod: paymentMethod,
        address: address,
        createdAt: DateTime.now(),
      );
      await ordersReference.doc(orderId).set(orderModel.toMap());
      debugPrint('Order placed successfully: $orderId');
      return orderId;
    } catch (e) {
      debugPrint('Error placing order: $e');
      rethrow;
    }
  }

  @override
  Future<List<OrderModel>> getAllOrders() async {
    try {
      final uid = _getCurrentUserId();
      if (uid == null) {
        throw Exception('User not authenticated');
      }

      final snapshot = await db
          .collection('orders')
          .where('userId', isEqualTo: uid)
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((order) => OrderModel.fromDoc(order)).toList();
    } catch (e) {
      debugPrint('Error fetching orders: $e');
      rethrow;
    }
  }
}
