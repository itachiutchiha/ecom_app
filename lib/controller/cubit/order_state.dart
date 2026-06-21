part of 'order_cubit.dart';

abstract class OrderState {}

class OrderInitialState extends OrderState {}

class OrderLoadingState extends OrderState {}

class OrderLoadedState extends OrderState {
  final List<OrderModel> orders;
  final String orderStatus;

  OrderLoadedState(this.orders, {this.orderStatus = "All"});

  List<OrderModel> get filterdOrders {
    if (orderStatus == 'All') return orders;
    return orders.where((order) => order.status == orderStatus).toList();
  }
}

class OrderFailurelState extends OrderState {
  final String errorMessage;

  OrderFailurelState(this.errorMessage);
}
