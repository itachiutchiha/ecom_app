part of 'home_page_cubit.dart';

@immutable
abstract class HomePageState {}

final class HomePageInitial extends HomePageState {}

final class HomePageLoadingState extends HomePageState {}

final class HomePageLoadedState extends HomePageState {
  final List<ProductModel> discountProductsList;
  final List<ProductModel> NewProductsList;

  HomePageLoadedState({
    required this.discountProductsList,
    required this.NewProductsList,
  });
}

final class HomePageFailureState extends HomePageState {
  final String errorMessage;

  HomePageFailureState({required this.errorMessage});
}
