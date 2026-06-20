import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesPageView extends StatelessWidget {
  const FavoritesPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(top: 30),
        child: Column(
          children: [
            Text(
              'Favorites',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
            ),
            BlocBuilder<FavoritesCubit, FavoritesState>(
              builder: ((context, state) {
                if (state is FavoritesLoadedState) {
                  if (state.favoritesProducts.isEmpty) {
                    return Expanded(
                      child: Center(child: Text('There is No Products')),
                    );
                  }
                  return Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.favoritesProducts.length,
                      itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.productDetailsPageRoute,
                            arguments: state.favoritesProducts[index],
                          );
                        },
                        child: ProductCard(
                          product: state.favoritesProducts[index],
                        ),
                      ),
                    ),
                  );
                }
                if (state is FavoritesLoadingState) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is FavoritesFailureState) {
                  return Center(child: Text(state.errorMessage));
                }
                return SizedBox();
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final discountedPrice = product.price * (1 - product.discount / 100);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // image
          Stack(
            children: [
              // AspectRatio(
              //   aspectRatio: 1,
              //   child: ClipRRect(
              //     borderRadius: const BorderRadius.vertical(
              //       top: Radius.circular(12),
              //     ),
              //     child: Image.network(
              //       product.imageUrl,
              //       fit: BoxFit.cover,
              //       errorBuilder: (_, __, ___) => Container(
              //         color: Colors.grey[100],
              //         child: const Icon(
              //           Icons.image_outlined,
              //           color: Colors.grey,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              CachedNetworkImage(
                imageUrl: product.imageUrl,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // discount badge
              if (product.discount > 0)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1F5EE),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '-${product.discount}%',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF085041),
                      ),
                    ),
                  ),
                ),

              // favorite button
            ],
          ),

          // body
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // category
                Text(
                  product.category,
                  style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                ),
                const SizedBox(height: 2),

                // title
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 6),

                // price
                Row(
                  children: [
                    Text(
                      '\$${discountedPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (product.discount > 0) ...[
                      const SizedBox(width: 6),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[400],
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 5),

                // stars
                Row(
                  children: [
                    ...List.generate(
                      5,
                      (i) => Icon(
                        i < product.rating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 14,
                        color: i < product.rating
                            ? const Color(0xFFBA7517)
                            : Colors.grey[300],
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${product.rating}.0',
                      style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // add to cart button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1D9E75),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'Add to cart',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
