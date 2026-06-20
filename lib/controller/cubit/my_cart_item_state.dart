part of 'my_cart_item_cubit.dart';

abstract class MyCartItemState {}

class MyCartItemInitialState extends MyCartItemState {}

class MyCartItemLoadedState extends MyCartItemState {
  final List<CartItemModel> cartItems;

  MyCartItemLoadedState(this.cartItems);

  bool isProductInCart(String id) =>
      cartItems.any((product) => product.productId == id);

  double getTotalAmount() {
    double sum = 0.0;
    for (final cartItem in cartItems) {
      sum += (cartItem.price * cartItem.quantity);
    }
    return sum;
  }
}

class MyCartItemLoadingState extends MyCartItemState {}

class cartItemLoadedState extends MyCartItemState {}

class MyCartItemFailureState extends MyCartItemState {
  final String errorMessage;

  MyCartItemFailureState(this.errorMessage);
}
