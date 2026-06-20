part of 'favorites_cubit.dart';

abstract class FavoritesState {}

class FavoritesInitialState extends FavoritesState {}

class FavoritesLoadedState extends FavoritesState {
  final List<ProductModel> favoritesProducts;

  FavoritesLoadedState({required this.favoritesProducts});

  bool isFavorite(String productId) =>
      favoritesProducts.any((product) => product.id == productId);
}

class FavoritesLoadingState extends FavoritesState {}

class FavoritesFailureState extends FavoritesState {
  final String errorMessage;

  FavoritesFailureState({required this.errorMessage});
}
