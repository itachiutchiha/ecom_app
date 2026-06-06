import 'package:ecommerce_app/controller/cubit/auth_cubit.dart';
import 'package:ecommerce_app/controller/cubit/home_page_cubit.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:ecommerce_app/views/pages/login_page_view.dart';
import 'package:ecommerce_app/views/pages/main_home_page_view.dart';
import 'package:ecommerce_app/views/pages/sign_up_page_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LandingPageView extends StatelessWidget {
  const LandingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: context.read<AuthCubit>().authService.authStateChange(),
      builder: (context, snapshot) {
        print("inside StreamBuilder");
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    HomePageCubit(productService: ProductServiceimpl())
                      ..loadProducts(),
              ),
            ],
            child: const MainHomePageView(),
          );
        }
        return const LoginPageView();
      },
    );
  }
}
