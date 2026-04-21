import 'package:final_project/features/auth/data/cubit/auth_cubit.dart';
import 'package:final_project/features/auth/data/model/login_model.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_alert_dialog.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_bottom.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_email.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_password.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_icon.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_loading_button.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_title.dart';
import 'package:final_project/features/auth/presentation/widgets/forgot_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    context.read<AuthCubit>();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess && state.status) {
          context.go('/home');
        } else if (state is AuthFalier) {
          CustomAlertDialog.show(
            context,
            title: 'Authentication',
            message: state.message,
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const CustomIcon(icon: Icons.lock_outline),
                    const SizedBox(height: 24),
                    const CustomTitle(text: AppStrings.login),
                    const SizedBox(height: 48),
                    CustomFieldEmail(emailController: _emailController),
                    const SizedBox(height: 16),
                    CustomFieldPassword(passwordController: _passwordController),
                    const SizedBox(height: 8),
                    const ForgotPasswordButton(),
                    const SizedBox(height: 24),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return CustomLoadingButton(
                          isLoading: isLoading,
                          text: AppStrings.login,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().login(
                                    model: LoginModel(
                                      email: _emailController.text.trim(),
                                      password: _passwordController.text.trim(),
                                    ),
                                  );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    CustomBottom(title: AppStrings.signUp, navigate: '/signup'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
