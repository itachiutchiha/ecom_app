import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/controller/cubit/my_cart_item_cubit.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/utils/helpers/show_app_snack_bar.dart';
import 'package:ecommerce_app/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsPageView extends StatefulWidget {
  final ProductModel product;
  const ProductDetailsPageView(this.product, {super.key});

  @override
  State<ProductDetailsPageView> createState() => _ProductDetailsPageViewState();
}

class _ProductDetailsPageViewState extends State<ProductDetailsPageView> {
  String? _selectedSize;
  String? _selectedColor;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 16),
        title: Text(
          widget.product.title,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w400,
            color: Color(0xFF222222),
          ),
        ),
        actions: [Icon(Icons.share, size: 24)],
        centerTitle: true,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<MyCartItemCubit, MyCartItemState>(
            listener: (context, state) {
              if (state is cartItemLoadedState) {
                showSuccessSnackBar(context, 'Product Added To Cart Succeffly');
              }
              if (state is MyCartItemFailureState) {
                showErrorSnackBar(context, state.errorMessage);
              }
            },
            builder: (context, state) {
              return BlocBuilder<MyCartItemCubit, MyCartItemState>(
                builder: (context, state) {
                  if (state is MyCartItemLoadedState) {
                    return CustomButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          context.read<MyCartItemCubit>().addToCart(
                            widget.product,
                            1,
                            _selectedSize ?? "S",
                          );
                        }
                      },
                      title: 'ADD TO CART',
                    );
                  } else if (state is MyCartItemLoadingState) {
                    return SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFDB3022),
                        ),
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      ),
                    );
                  }
                  return SizedBox();
                },
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: widget.product.imageUrl,
              height: MediaQuery.of(context).size.height * 0.5,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 15),
            Padding(
              padding: EdgeInsetsGeometry.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 150,
                          child: SizeDropdown(
                            sizes: ["S", "M", "L", "XL", "XXL"],
                            onSelected: (value) {
                              _selectedSize = value;
                            },
                          ),
                        ),
                        SizedBox(
                          width: 150,
                          child: SizeDropdown(
                            sizes: ["Black", "Red", "Green", "Yellow", "Blue"],
                            onSelected: (value) {
                              _selectedColor = value;
                            },
                          ),
                        ),
                        BlocBuilder<FavoritesCubit, FavoritesState>(
                          builder: (context, state) {
                            if (state is FavoritesLoadedState) {
                              final isFavorite = state.isFavorite(
                                widget.product.id,
                              );
                              return GestureDetector(
                                onTap: () => setState(() {
                                  context.read<FavoritesCubit>().toggleFavorite(
                                    widget.product,
                                  );
                                }),
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: CircleAvatar(
                                    radius: 22,
                                    backgroundColor: Colors.white,
                                    child: isFavorite
                                        ? Icon(
                                            Icons.favorite,
                                            color: Colors.red,
                                          )
                                        : Icon(Icons.favorite_border),
                                  ),
                                ),
                              );
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: CircleAvatar(
                                radius: 22,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.favorite_border),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.product.category,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF222222),
                          ),
                        ),
                        Text(
                          '\$${widget.product.price.toString()}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF222222),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      widget.product.title,
                      style: TextStyle(fontSize: 13, color: Color(0xFF9B9B9B)),
                    ),
                    Row(
                      children: List.generate(5, (int index) {
                        return Icon(Icons.star, color: Colors.amber, size: 16);
                      }),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Short dress in soft cotton jersey with decorative buttons down the front and a wide, frill-trimmed square neckline with concealed elastication. Elasticated seam under the bust and short puff sleeves with a small frill trim.',
                    ),
                    // CustomButton(onPressed: () {}, title: 'ADD TO CART'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SizeDropdown extends StatefulWidget {
  final List<String> sizes;
  final Function(String) onSelected;

  const SizeDropdown({required this.sizes, required this.onSelected});

  @override
  State<SizeDropdown> createState() => _SizeDropdownState();
}

class _SizeDropdownState extends State<SizeDropdown> {
  String? _selectedSize;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: _selectedSize,
      hint: const Text('Select size'),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "";
        }
        return null;
      },
      decoration: InputDecoration(
        helperText: '',
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        // labelText: "size",
        // prefixIcon: const Icon(Icons.straighten),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _selectedSize != null
                ? const Color(0xFF1D9E75) // green — value selected
                : Colors.grey[300]!, // grey — nothing selected
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: _selectedSize != null
                ? const Color(0xFF1D9E75) // stays green when focused too
                : Colors.grey[300]!, // green when focused even if empty
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
      items: widget.sizes.map((size) {
        return DropdownMenuItem(value: size, child: Text(size));
      }).toList(),
      onChanged: (value) {
        if (value == null) return;
        setState(() => _selectedSize = value);
        widget.onSelected(value);
      },
    );
  }
}
