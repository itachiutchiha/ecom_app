part of 'order_cubit.dart';

abstract class OrderState {}

class OrderInitialState extends OrderState {}

class OrderLoadingState extends OrderState {}

class OrderLoadedState extends OrderState {
  final List<OrderModel> orders;

  OrderLoadedState(this.orders);
}

class OrderFailurelState extends OrderState {
  final String errorMessage;

  OrderFailurelState(this.errorMessage);
}
