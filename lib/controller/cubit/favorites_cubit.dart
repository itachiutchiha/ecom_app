import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final ProductService productService;
  FavoritesCubit({required this.productService})
    : super(FavoritesInitialState());

  Future<void> getAllFavoritesProducts() async {
    emit(FavoritesLoadingState());
    try {
      final favoritesProducts = await productService.getFavotitesProducts();
      emit(FavoritesLoadedState(favoritesProducts: favoritesProducts));
    } on FirebaseException catch (e) {
      emit(FavoritesFailureState(errorMessage: e.toString()));
    }
  }

  Future<void> toggleFavorite(ProductModel product) async {
    final currentState = state;
    if (currentState is FavoritesLoadedState) {
      final isFavorite = currentState.isFavorite(product.id);

      if (isFavorite) {
        final newFavoritesList = currentState.favoritesProducts
            .where((element) => element.id != product.id)
            .toList();
        emit(FavoritesLoadedState(favoritesProducts: newFavoritesList));
        await productService.deleteFromFavorites(product.id);
      } else {
        final newFavoritesList = [...currentState.favoritesProducts, product];
        emit(FavoritesLoadedState(favoritesProducts: newFavoritesList));
        await productService.addProductToFavorites(product);
      }
    }
    return;
  }

  Future<void> addProductToFavorite(ProductModel product) async {
    // try {
    //   await productService.addProductToFavorites(product);
    //   await getAllFavoritesProducts();
    // } on FirebaseException catch (e) {
    //   emit(FavoritesFailureState(errorMessage: e.toString()));
    // }
    if (state is! FavoritesLoadedState) return;
    final currentState = state as FavoritesLoadedState;
    final isFavorite = currentState.isFavorite(product.id);
    print('this product alredy exist');
    if (isFavorite) return;
    print('this is a new product');
    final newFavoritesList = [...currentState.favoritesProducts, product];
    emit(FavoritesLoadedState(favoritesProducts: newFavoritesList));
    await productService.addProductToFavorites(product);
  }
}
