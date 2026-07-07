import 'package:ecommerce_app/controller/cubit/auth_cubit.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/controller/cubit/home_page_cubit.dart';
import 'package:ecommerce_app/controller/cubit/my_cart_item_cubit.dart';
import 'package:ecommerce_app/controller/cubit/order_cubit.dart';
import 'package:ecommerce_app/routes/app_router.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:ecommerce_app/views/pages/login_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LandingPageView extends StatelessWidget {
  const LandingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: context.read<AuthCubit>().authService.authStateChange(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return MaterialApp(
            home: const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }
        if (snapshot.hasData) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    FavoritesCubit(productService: ProductServiceimpl())
                      ..getAllFavoritesProducts(),
              ),
              BlocProvider(
                create: (context) =>
                    HomePageCubit(productService: ProductServiceimpl())
                      ..loadProducts(),
              ),
              BlocProvider(
                create: (context) =>
                    MyCartItemCubit(ProductServiceimpl())..getCartItems(),
              ),
              BlocProvider(
                create: (context) =>
                    OrderCubit((ProductServiceimpl()))..getAllOrders(),
              ),
            ],
            child: MaterialApp(
              title: 'Flutter Demo',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                primarySwatch: Colors.blue,
                scaffoldBackgroundColor: Color(0xFFF9F9F9),
              ),
              onGenerateRoute: AppRouter.onGenerate,
              initialRoute: AppRoutes.mainHomePageRoute,
            ),
          );
        }
        return MaterialApp(home: const LoginPageView());
      },
    );
  }
}
