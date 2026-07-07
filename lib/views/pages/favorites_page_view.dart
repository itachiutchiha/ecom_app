import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/controller/cubit/my_cart_item_cubit.dart';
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
                  // return Expanded(
                  //   child: ListView.builder(
                  //     padding: const EdgeInsets.all(16),
                  //     itemCount: state.favoritesProducts.length,
                  //     itemBuilder: (context, index) => InkWell(
                  //       onTap: () {
                  //         Navigator.pushNamed(
                  //           context,
                  //           AppRoutes.productDetailsPageRoute,
                  //           arguments: state.favoritesProducts[index],
                  //         );
                  //       },
                  //       child: ProductCard(
                  //         product: state.favoritesProducts[index],
                  //       ),
                  //     ),
                  //   ),
                  // );
                  final favorites = state.favoritesProducts;
                  return Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 20,
                        mainAxisExtent:
                            300, // fixed height — adjust if your text wraps differently
                      ),
                      itemCount: favorites.length,
                      itemBuilder: (context, index) => InkWell(
                        onTap: () => Navigator.of(context, rootNavigator: true)
                            .pushNamed(
                              AppRoutes.productDetailsPageRoute,
                              arguments: state.favoritesProducts[index],
                            ),
                        child: FavoriteProductCard(
                          product: favorites[index],
                          onRemove: () => context
                              .read<FavoritesCubit>()
                              .toggleFavorite(favorites[index]),
                          onAddToCart: () => context
                              .read<MyCartItemCubit>()
                              .addToCart(favorites[index], 1, "M"),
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

//---------------------------------------------------------------

class FavoriteProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onRemove;
  final VoidCallback onAddToCart;

  const FavoriteProductCard({
    required this.product,
    required this.onRemove,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // image with overlays
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: 1,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[200],
                    child: const Icon(Icons.image_outlined, color: Colors.grey),
                  ),
                ),
              ),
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
                    color: const Color(0xFFDB3022),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '-${product.discount}%',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

            // remove (x) button
            Positioned(
              top: 6,
              right: 6,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, size: 14, color: Colors.grey),
                ),
              ),
            ),

            // add to cart / sold out
            if (false) //if (!product.inStock)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  color: Colors.black.withOpacity(0.75),
                  child: const Text(
                    'Sorry, this item is currently sold out',
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              )
            else
              Positioned(
                bottom: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onAddToCart,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Color(0xFFDB3022),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 6),

        // rating — fixed height row, never wraps
        SizedBox(
          height: 16,
          child: Row(
            children: [
              ...List.generate(
                5,
                (i) => Icon(
                  i < product.rating ? Icons.star : Icons.star_border,
                  size: 14,
                  color: i < product.rating ? Colors.amber : Colors.grey[300],
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '("hmmmm)', // (${product.reviewCount})
                style: TextStyle(fontSize: 11, color: Colors.grey[400]),
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        Text(
          "Itachi", // product.brand
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: Colors.grey[500]),
        ),
        const SizedBox(height: 2),
        Text(
          product.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 4),

        Text(
          'Color: green   Size: "XLL', //'Color: ${product.color}   Size: ${product.size}'
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 11, color: Colors.grey[500]),
        ),

        const SizedBox(height: 4),

        // price row — handles discount or not
        Row(
          children: [
            if (product.discount > 0) ...[
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                '\$${(product.price * (1 - product.discount / 100)).toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFDB3022),
                ),
              ),
            ] else
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
