import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/services/product_service.dart';

part 'home_page_state.dart';

class HomePageCubit extends Cubit<HomePageState> {
  final ProductService productService;
  bool firtLoad = true;
  HomePageCubit({required this.productService}) : super(HomePageInitial());

  void loadProducts() async {
    emit(HomePageLoadingState());
    // await Future.delayed(Duration(seconds: 5));

    try {
      final results = await Future.wait([
        productService.getDiscountedProducts(),
        productService.getNewProducts(),
      ]);

      emit(
        HomePageLoadedState(
          discountProductsList: results[0],
          NewProductsList: results[1],
        ),
      );
      firtLoad = false;
    } catch (e) {
      //emit(HomePageFailureState(errorMessage: e.toString()));
    }
  }

  Future<void> refresh() async {
    final results = await Future.wait([
      productService.getDiscountedProducts(),
      productService.getNewProducts(),
    ]);

    emit(
      HomePageLoadedState(
        discountProductsList: results[0],
        NewProductsList: results[1],
      ),
    );
  }

  ProductModel? getProductById(String id) {
    if (state is! HomePageLoadedState) return null;
    final currentState = state as HomePageLoadedState;
    bool isProductExisteInProductsList = currentState.discountProductsList.any(
      (e) => e.id == id,
    );
    if (!isProductExisteInProductsList) return null;
    return currentState.discountProductsList.firstWhere((e) => e.id == id);
  }
}
