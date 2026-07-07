import 'package:ecommerce_app/models/order_model.dart';
import 'package:ecommerce_app/models/product_model.dart';
import 'package:ecommerce_app/views/pages/landing_page_view.dart';
import 'package:ecommerce_app/views/pages/login_page_view.dart';
import 'package:ecommerce_app/views/pages/main_home_page_view.dart';
import 'package:ecommerce_app/views/pages/order_details_page_view.dart';
import 'package:ecommerce_app/views/pages/product_details_view.dart';
import 'package:ecommerce_app/views/pages/sign_up_page_view.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/routes/app_routes.dart';

abstract class AppRouter {
  static Route? onGenerate(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginPageRoute:
        return MaterialPageRoute(builder: (_) => const LoginPageView());
      case AppRoutes.landingPageRoute:
        return MaterialPageRoute(builder: (_) => const LandingPageView());
      case AppRoutes.signUpPageRoute:
        return MaterialPageRoute(builder: (_) => const SignUpPageView());
      case AppRoutes.mainHomePageRoute:
        return MaterialPageRoute(builder: (_) => const MainHomePageView());
      case AppRoutes.productDetailsPageRoute:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsPageView(product),
        );
      case AppRoutes.orderDetailsPageRoute:
        final order = settings.arguments as OrderModel;
        return MaterialPageRoute(builder: (_) => OrderDetailsPage(order));
    }
  }
}
