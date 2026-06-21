import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  ProductService productService;
  OrderCubit(this.productService) : super(OrderInitialState());

  Future<void> getAllOrders() async {
    emit(OrderLoadingState());
    Future.delayed(Duration(seconds: 5));
    final List<OrderModel> orders = await productService.getAllOrders();
    emit(OrderLoadedState(orders));
  }

  Future<void> refreshOrders() async {
    // emit(OrderLoadingState());
    // Future.delayed(Duration(seconds: 5));
    final List<OrderModel> orders = await productService.getAllOrders();
    emit(OrderLoadedState(orders));
  }
}
