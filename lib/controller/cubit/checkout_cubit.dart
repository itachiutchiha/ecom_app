import 'package:ecommerce_app/models/bag_item_model.Dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  ProductService productService;
  CheckoutCubit(this.productService) : super(CheckoutInitialState());

  Future<void> placeOrder(
    List<CartItemModel> cartItems,
    double totalPrice,
    String address,
    String paymentMethod,
  ) async {
    emit(CheckoutLoadingState());
    await Future.delayed(Duration(seconds: 2));
    String orderId = await productService.placeOrder(
      cartItems,
      totalPrice,
      address,
      paymentMethod,
    );
    emit(CheckoutLoadedState(orderId));
  }
}
