import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetailsPageView extends StatefulWidget {
  final ProductModel product;
  const ProductDetailsPageView(this.product, {super.key});

  @override
  State<ProductDetailsPageView> createState() => _ProductDetailsPageViewState();
}

class _ProductDetailsPageViewState extends State<ProductDetailsPageView> {
  String? _selectedSize;
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 150,
                        child: SizeDropdown(
                          sizes: ["S", "M", "L", "XL", "XXL"],
                          onSelected: (value) {},
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: SizeDropdown(
                          sizes: ["Black", "Red", "Green", "Yellow", "Blue"],
                          onSelected: (value) {},
                        ),
                      ),
                      InkWell(
                        onTap: () => setState(() {
                          isLiked = !isLiked;
                        }),
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white,
                          child: isLiked
                              ? Icon(Icons.favorite, color: Colors.red)
                              : Icon(Icons.favorite_border),
                        ),
                      ),
                    ],
                  ),
                ],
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
      value: _selectedSize,
      hint: const Text('Select size'),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1D9E75)),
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
