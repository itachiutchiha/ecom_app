import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/product_model.dart';

abstract class ProductService {
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> getNewProducts();
  Future<List<ProductModel>> getDiscountedProducts();
}

class ProductServiceimpl extends ProductService {
  final db = FirebaseFirestore.instance;

  @override
  Future<List<ProductModel>> getAllProducts() async {
    final snapshot = await db.collection('products').get();
    final products = snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data()))
        .toList();
    return products;
  }

  @override
  Future<List<ProductModel>> getDiscountedProducts() async {
    // final List<Map<String, dynamic>> list = [
    //   {
    //     'id': "",
    //     'price': 28.5,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47F239G_YAF_alternate1?wid=440&hei=580&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 12,
    //     'rating': 3,
    //     'category': 'sport',
    //     'title': 'T-shit',
    //   },
    //   {
    //     'id': "",
    //     'price': 55.25,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47F266G_P74_alternate1?wid=440&hei=580&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 25,
    //     'rating': 4,
    //     'category': 'womens',
    //     'title': 'T-shit',
    //   },
    //   {
    //     'id': "",
    //     'price': 12.25,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47F322G_YAS_main?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 8,
    //     'rating': 4,
    //     'category': 'womens',
    //     'title': 'Woven Monologo',
    //   },
    //   {
    //     'id': "",
    //     'price': 22.25,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47A209G_P74_alternate3?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 18,
    //     'rating': 2,
    //     'category': 'womens',
    //     'title': 'Archive Logo',
    //   },
    //   {
    //     'id': "",
    //     'price': 65.75,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/44F153G_GNA_main?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 28,
    //     'rating': 5,
    //     'category': 'womens',
    //     'title': 'Linen Blend Classic Shirt',
    //   },
    //   {
    //     'id': "",
    //     'price': 35.99,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47G784G_1WV_alternate3?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 15,
    //     'rating': 5,
    //     'category': 'womens',
    //     'title': 'Washed Chambray Romper',
    //   },
    //   {
    //     'id': "",
    //     'price': 19.59,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47G203G_4TJ_alternate3?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 50,
    //     'rating': 4,
    //     'category': 'womens',
    //     'title': 'Monologo Terry Cropped Hoodie',
    //   },
    //   {
    //     'id': "",
    //     'price': 29.5,
    //     'imageUrl':
    //         "https://calvinklein.scene7.com/is/image/CalvinKlein/47D214G_PEZ_alternate3?wid=1728&qlt=80%2C0&resMode=sharp2&op_usm=0.9%2C1.0%2C8%2C0&iccEmbed=0&fmt=webp",
    //     'discount': 30,
    //     'rating': 5,
    //     'category': 'womens',
    //     'title': 'Monologo Rib Polo Mini Dress',
    //   },
    // ];
    // for (final product in list) {
    //   db.collection('products').add(product);
    // }
    final snapshot = await db
        .collection('products')
        .where('discount', isNotEqualTo: 0)
        .get();
    final products = snapshot.docs
        .map((doc) => ProductModel.fromJson(doc.data()))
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
        .map((doc) => ProductModel.fromJson(doc.data()))
        .toList();
    return products;
  }
}
