import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/bag_item_model.Dart';
import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/utils/helpers/uuid_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class ProductService {
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getNewProducts();
  Future<List<ProductModel>> getDiscountedProducts();
  Future<void> addProductToFavorites(ProductModel product);
  Future<List<ProductModel>> getFavotitesProducts();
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

class ProductServiceimpl extends ProductService {
  final db = FirebaseFirestore.instance;

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final snapshot = await db.collection('products').get();
    final products = snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();
    return products;
  }

  @override
  Future<List<ProductModel>> getDiscountedProducts() async {
    final snapshot = await db
        .collection('products')
        .where('discount', isNotEqualTo: 0)
        .get();
    final products = snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();

    return products;
  }

  @override
  Future<List<ProductModel>> getNewProducts() async {
    final snapshot = await db
        .collection('products')
        .where('discount', isEqualTo: 0)
        .get();
    final products = snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();
    return products;
  }

  @override
  Future<List<ProductModel>> getFavotitesProducts() async {
    final favoritesRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('favorites');
    final snapshot = await favoritesRefernce.get();
    return snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> addProductToFavorites(ProductModel product) async {
    final favoritesRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('favorites');
    await favoritesRefernce.doc(product.id).set(product.toJson());
  }

  @override
  Future<void> deleteFromFavorites(String id) async {
    final favoritesRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('favorites');
    await favoritesRefernce.doc(id).delete();
  }

  @override
  Future<void> addToCart(CartItemModel cartItem) async {
    final cartRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('Cart');
    // await cartRefernce.add(cartItem.toMap());
    await cartRefernce.doc(cartItem.id).set(cartItem.toMap());
  }

  @override
  Future<List<CartItemModel>> getCartItem() async {
    final cartRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('Cart');
    final snapshot = await cartRefernce.get();
    return snapshot.docs.map((doc) => CartItemModel.fromDoc(doc)).toList();
  }

  @override
  Future<void> updateProductSize(String cartItemId, int newSize) async {
    print('cartItemID ->  $cartItemId');
    final cartRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('Cart');
    await cartRefernce.doc(cartItemId).update({'quantity': newSize});
  }

  @override
  Future<void> deleteFromProductCart(String id) async {
    final cartRefernce = db
        .collection('users')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection('Cart');
    await cartRefernce.doc(id).delete();
  }

  @override
  Future<String> placeOrder(
    List<CartItemModel> cartItems,
    double totalPrice,
    String address,
    String paymentMethod,
  ) async {
    final cartRefernce = db.collection('orders');
    String orderId = uuid.v4();
    OrderModel orderModel = OrderModel(
      id: orderId,
      userId: FirebaseAuth.instance.currentUser!.uid,
      items: cartItems,
      totalPrice: totalPrice,
      status: 'Processing',
      paymentMethod: paymentMethod,
      address: address,
      createdAt: DateTime.now(),
    );
    await cartRefernce.doc(orderId).set(orderModel.toMap());
    return orderId;
  }

  @override
  Future<List<OrderModel>> getAllOrders() async {
    final snapshot = await db
        .collection('orders')
        .where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((order) => OrderModel.fromDoc(order)).toList();
  }
}
