import 'package:ecommerce_app/controller/cubit/auth_cubit.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:ecommerce_app/theme/text_style.dart';
import 'package:ecommerce_app/utils/helpers/show_app_snack_bar.dart';
import 'package:ecommerce_app/views/widgets/custom_button.dart';
import 'package:ecommerce_app/views/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LoginPageView extends StatefulWidget {
  const LoginPageView({super.key});

  @override
  State<LoginPageView> createState() => _LoginPageViewState();
}

class _LoginPageViewState extends State<LoginPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 60),
                  Text('Login', style: AppTextStyle.textWeightBoldColorBlack),
                  SizedBox(height: 70),
                  CustomTextFormField(
                    hintText: 'Email',
                    controller: _emailController,
                    onTap: () {},
                    validator: (value) => value == null || value.isEmpty
                        ? 'Please Enter Your Email'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  CustomTextFormField(
                    hintText: 'Password',
                    controller: _passwordController,
                    onTap: () {},
                    validator: (value) => value == null || value.isEmpty
                        ? 'Please Enter Your Pasword'
                        : null,
                  ),
                  const SizedBox(height: 8),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot Your Password?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF222222),
                        ),
                      ),
                      // const SizedBox(width: 4),
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.signUpPageRoute,
                          );
                        },
                        icon: Icon(
                          Icons.arrow_right_alt,
                          color: Color(0xFFDB3022),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  BlocConsumer<AuthCubit, AuthState>(
                    listener: (context, state) async {
                      if (state is AuthSuccedState) {
                        // Navigator.pushNamedAndRemoveUntil(
                        //   context,
                        //   AppRoutes.mainHomePageRoute,
                        //   (route) => false,
                        // );
                      } else if (state is AuthFailureState) {
                        showErrorSnackBar(context, state.error);
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        title: 'LOGIN',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthCubit>().loginWhitEmailAndPassword(
                              email: _emailController.text,
                              password: _passwordController.text,
                            );
                          }
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 120),
                  const Align(
                    alignment: Alignment.center,
                    child: Text(
                      'Or login with social account',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 92,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Colors.white,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/svg/google.svg',
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 92,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: Colors.white,
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/svg/facebook.svg',
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
