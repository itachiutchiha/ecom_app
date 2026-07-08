part of 'home_page_cubit.dart';

abstract class HomePageState {}

class HomePageInitial extends HomePageState {}

class HomePageLoadingState extends HomePageState {}

class HomePageLoadedState extends HomePageState {
  final List<ProductModel> discountProductsList;
  final List<ProductModel> newProductsList;

  HomePageLoadedState({
    required this.discountProductsList,
    required this.newProductsList,
  });
}

class HomePageFailureState extends HomePageState {
  final String errorMessage;

  HomePageFailureState({required this.errorMessage});
}
