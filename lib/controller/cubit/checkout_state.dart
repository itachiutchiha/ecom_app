part of 'checkout_cubit.dart';

abstract class CheckoutState {}

class CheckoutInitialState extends CheckoutState {}

class CheckoutLoadingState extends CheckoutState {}

class CheckoutLoadedState extends CheckoutState {
  final String itemId;

  CheckoutLoadedState(this.itemId);
}

class CheckoutFailureState extends CheckoutState {
  final String errorMessage;

  CheckoutFailureState(this.errorMessage);
}
