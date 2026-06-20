import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:ecommerce_app/utils/helpers/uuid_helper.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/bag_item_model.Dart';

part 'my_cart_item_state.dart';

class MyCartItemCubit extends Cubit<MyCartItemState> {
  final ProductService productService;
  MyCartItemCubit(this.productService) : super(MyCartItemInitialState());

  void getCartItems() async {
    emit(MyCartItemLoadingState());

    final cartItems = await productService.getCartItem();
    emit(MyCartItemLoadedState(cartItems));
  }

  void addToCart(ProductModel product, int quantity, String size) async {
    if (state is! MyCartItemLoadedState) return;
    final currentState = (state as MyCartItemLoadedState);
    if (currentState.isProductInCart(product.id)) {
      emit(MyCartItemFailureState('Product Already Added to Cart'));
      emit(MyCartItemLoadedState(currentState.cartItems));
      return;
    }
    emit(MyCartItemLoadingState());
    CartItemModel cartItem = CartItemModel(
      id: uuid.v4(),
      productId: product.id,
      title: product.title,
      price: product.price,
      imageUrl: product.imageUrl,
      quantity: quantity,
      size: size,
      addedAt: DateTime.now(),
    );
    final newCartItems = [...currentState.cartItems, cartItem];
    emit(cartItemLoadedState());
    emit(MyCartItemLoadedState(newCartItems));
    await productService.addToCart(cartItem);
  }

  void DiscountQuantity(CartItemModel cartItem) {
    if (state is! MyCartItemLoadedState) return;
    final currentState = state as MyCartItemLoadedState;
    print(cartItem.quantity - 1);
    final updatedItems = currentState.cartItems.map((item) {
      if (item.id == cartItem.id)
        return cartItem.copyWith(quantity: cartItem.quantity - 1);
      return item;
    }).toList();
    emit(MyCartItemLoadedState(updatedItems));
    productService.updateProductSize(cartItem.id, cartItem.quantity - 1);
  }

  void addQuantity(CartItemModel cartItem) {
    if (state is! MyCartItemLoadedState) return;
    final currentState = state as MyCartItemLoadedState;
    print(cartItem.quantity + 1);
    final updatedItems = currentState.cartItems.map((item) {
      if (item.id == cartItem.id) {
        return cartItem.copyWith(quantity: cartItem.quantity + 1);
      }
      return item;
    }).toList();
    emit(MyCartItemLoadedState(updatedItems));
    productService.updateProductSize(cartItem.id, cartItem.quantity + 1);
  }

  void deleteProductFromCart(CartItemModel cartItem) async {
    if (state is! MyCartItemLoadedState) return;
    final currentState = state as MyCartItemLoadedState;
    currentState.cartItems.remove(cartItem);
    emit(MyCartItemLoadedState(currentState.cartItems));
    await productService.deleteFromProductCart(cartItem.id);
  }
}
