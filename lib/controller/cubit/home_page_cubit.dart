import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/services/product_service.dart';

part 'home_page_state.dart';

class HomePageCubit extends Cubit<HomePageState> {
  final ProductService productService;
  bool firstLoad = true;
  HomePageCubit({required this.productService}) : super(HomePageInitial());

  Future<void> loadProducts() async {
    emit(HomePageLoadingState());

    try {
      final results = await Future.wait([
        productService.getDiscountedProducts(),
        productService.getNewProducts(),
      ]);

      emit(
        HomePageLoadedState(
          discountProductsList: results[0],
          newProductsList: results[1],
        ),
      );
      firstLoad = false;
    } catch (e) {
      debugPrint('Error loading products: $e');
      emit(HomePageFailureState(errorMessage: e.toString()));
    }
  }

  Future<void> refresh() async {
    try {
      final results = await Future.wait([
        productService.getDiscountedProducts(),
        productService.getNewProducts(),
      ]);

      emit(
        HomePageLoadedState(
          discountProductsList: results[0],
          newProductsList: results[1],
        ),
      );
    } catch (e) {
      debugPrint('Error refreshing products: $e');
      emit(HomePageFailureState(errorMessage: e.toString()));
    }
  }

  ProductModel? getProductById(String id) {
    if (state is! HomePageLoadedState) return null;
    final currentState = state as HomePageLoadedState;
    bool isProductExistInProductsList = currentState.discountProductsList.any(
      (e) => e.id == id,
    );
    if (!isProductExistInProductsList) return null;
    return currentState.discountProductsList.firstWhere((e) => e.id == id);
  }
}
