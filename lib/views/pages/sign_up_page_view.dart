import 'package:ecommerce_app/controller/cubit/auth_cubit.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:ecommerce_app/utils/helpers/show_app_snack_bar.dart';
import 'package:ecommerce_app/views/widgets/custom_button.dart';
import 'package:ecommerce_app/views/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce_app/theme/text_style.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignUpPageView extends StatefulWidget {
  const SignUpPageView({super.key});

  @override
  State<SignUpPageView> createState() => _SignUpPageViewState();
}

class _SignUpPageViewState extends State<SignUpPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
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
                  Text('Sign Up', style: AppTextStyle.textWeightBoldColorBlack),
                  SizedBox(height: 70),
                  CustomTextFormField(
                    hintText: 'Name',
                    controller: _nameController,
                    onTap: () {},
                    validator: (value) => value == null || value.isEmpty
                        ? 'Please Enter Your Name'
                        : null,
                  ),
                  const SizedBox(height: 8),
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
                        ? 'Please Enter Your Password'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Already have an account?',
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
                            AppRoutes.loginPageRoute,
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
                    listener: (context, state) {
                      if (state is AuthSuccedState) {
                        showSuccessSnackBar(
                          context,
                          'Account created successfully!',
                        );
                        // Navigator.pushNamedAndRemoveUntil(
                        //   context,
                        //   AppRoutes.mainHomePageRoute,
                        //   (route) => false,
                        // );
                        Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst);
                      } else if (state is AuthFailureState) {
                        showErrorSnackBar(context, state.error);
                      }
                    },
                    builder: (context, state) {
                      return CustomButton(
                        title: 'SIGN UP',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context
                                .read<AuthCubit>()
                                .signUpWhitEmailAndPassword(
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                  name: _nameController.text,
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
                      'Or sign up with social account',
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
