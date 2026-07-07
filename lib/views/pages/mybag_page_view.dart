import 'package:cached_network_image/cached_network_image.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/controller/cubit/checkout_cubit.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/controller/cubit/home_page_cubit.dart';
import 'package:ecommerce_app/controller/cubit/my_cart_item_cubit.dart';
import 'package:ecommerce_app/controller/cubit/order_cubit.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:ecommerce_app/utils/helpers/show_app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// class BagPageView extends StatelessWidget {
//   const BagPageView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const SingleChildScrollView(child: Column());
//   }
// }

class MyBagScreen extends StatelessWidget {
  const MyBagScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckoutCubit(ProductServiceimpl()),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Search Icon Row
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.search, size: 28),
                  onPressed: () {},
                ),
              ),
              // Page Title
              const Text(
                'My Bag',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 24),
              // Items List
              BlocBuilder<MyCartItemCubit, MyCartItemState>(
                builder: (context, state) {
                  if (state is MyCartItemLoadedState) {
                    final cartItems = state.cartItems;
                    if (cartItems.isEmpty) {
                      return Expanded(
                        child: Center(
                          child: Text(
                            'Empty Cart List',
                            style: TextStyle(
                              fontSize: 20,
                              color: const Color(0XFF222222),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    }
                    return Expanded(
                      child: ListView.builder(
                        itemCount: cartItems.length,
                        itemBuilder: (context, index) {
                          final cartitem = cartItems[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 24),
                            height: 130,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Product Image
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(8),
                                  ),
                                  child: CachedNetworkImage(
                                    imageUrl: cartitem.imageUrl,
                                    width: 100,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                // Product Details
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              cartitem.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            // const Icon(
                                            //   Icons.more_vert,
                                            //   color: Colors.grey,
                                            // ),
                                            PopupMenuButton<String>(
                                              // Remove default internal padding around the three-dot trigger icon
                                              padding: EdgeInsets.zero,
                                              constraints:
                                                  const BoxConstraints(),
                                              icon: const Icon(
                                                Icons.more_vert,
                                                color: Colors.grey,
                                              ),

                                              // Clean, modern floating menu styling
                                              elevation: 3,
                                              color: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(
                                                  8,
                                                ), // Rounded edges matching the picture
                                              ), // Standard downward flow
                                              offset: const Offset(
                                                -40,
                                                -30,
                                              ), // Fine-tunes positioning

                                              onSelected: (String value) {
                                                ProductModel? product = context
                                                    .read<HomePageCubit>()
                                                    .getProductById(
                                                      cartitem.productId,
                                                    );
                                                if (product == null) return;
                                                if (value == 'favorites') {
                                                  context
                                                      .read<FavoritesCubit>()
                                                      .addProductToFavorite(
                                                        product,
                                                      );
                                                } else if (value == 'delete') {
                                                  context
                                                      .read<MyCartItemCubit>()
                                                      .deleteProductFromCart(
                                                        cartitem,
                                                      );
                                                }
                                              },
                                              itemBuilder:
                                                  (
                                                    BuildContext context,
                                                  ) => <PopupMenuEntry<String>>[
                                                    PopupMenuItem<String>(
                                                      value: 'favorites',

                                                      height:
                                                          48, // Tight constraint matching the screenshot height
                                                      child: const Center(
                                                        child: Text(
                                                          'Add to favorites',
                                                          style: TextStyle(
                                                            color: Color(
                                                              0XFF222222,
                                                            ),
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    PopupMenuDivider(
                                                      height: 0.5,
                                                      color: Colors.grey[200]!,
                                                    ), // The faint separation line visible in the shot
                                                    PopupMenuItem<String>(
                                                      value: 'delete',
                                                      height: 48,
                                                      child: const Center(
                                                        child: Text(
                                                          'Delete from the list',
                                                          style: TextStyle(
                                                            color: Color(
                                                              0XFF222222,
                                                            ),
                                                            fontSize: 13,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              'Color: ',
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 12,
                                              ),
                                            ),
                                            Text(
                                              'Black',
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 12,
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Text(
                                              'Size: ',
                                              style: TextStyle(
                                                color: Colors.grey[600],
                                                fontSize: 12,
                                              ),
                                            ),
                                            Text(
                                              cartitem.size,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                quantityButton(
                                                  icon: Icons.remove,
                                                  onTap: () => context
                                                      .read<MyCartItemCubit>()
                                                      .DiscountQuantity(
                                                        cartitem,
                                                      ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 12.0,
                                                  ),
                                                  child: Text(
                                                    '${cartitem.quantity}',
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                ),
                                                quantityButton(
                                                  icon: Icons.add,
                                                  onTap: () => context
                                                      .read<MyCartItemCubit>()
                                                      .addQuantity(cartitem),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              '${cartitem.totalPrice.toStringAsFixed(2)}\$',
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is MyCartItemLoadingState) {
                    return Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return SizedBox();
                },
              ),
              const SizedBox(height: 24),
              // Total Amount Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total amount:',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  BlocBuilder<MyCartItemCubit, MyCartItemState>(
                    builder: (context, state) {
                      if (state is! MyCartItemLoadedState) return SizedBox();
                      return Text(
                        '${state.getTotalAmount().toStringAsFixed(2)}\$',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Checkout Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: BlocConsumer<CheckoutCubit, CheckoutState>(
                  listener: (context, state) {
                    if (state is CheckoutLoadedState) {
                      // showSuccessSnackBar(context, "order has been submitted");
                      CherryToast.success(
                        title: Text(
                          'order has been submitted',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        action: Text('check the order page'),
                        displayCloseButton: true,
                        toastDuration: const Duration(seconds: 2),
                        // This locks it to the top right of the viewport
                        toastPosition: Position.top,
                        animationType: AnimationType.fromRight,
                      ).show(context);
                    }
                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: () async {
                        final cartState = context.read<MyCartItemCubit>().state;
                        if (cartState is! MyCartItemLoadedState) return;
                        if (state is CheckoutLoadingState) return;
                        await context.read<CheckoutCubit>().placeOrder(
                          cartState.cartItems,
                          cartState.getTotalAmount(),
                          "test",
                          "Card",
                        );
                        await context.read<OrderCubit>().refreshOrders();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFFDB3022,
                        ), // Red brand color
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        elevation: 2,
                      ),
                      child: state is CheckoutLoadingState
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'CHECK OUT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                letterSpacing: 0.4,
                              ),
                            ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for minus/plus buttons
  Widget _buildQuantityButton(IconData icon) {
    return GestureDetector(
      // onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: Colors.grey),
      ),
    );
  }
}

class quantityButton extends StatelessWidget {
  final IconData icon;
  final void Function()? onTap;
  const quantityButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: Colors.grey),
      ),
    );
  }
}
