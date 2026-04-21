import 'package:final_project/features/auth/data/cubit/auth_cubit.dart';
import 'package:final_project/features/auth/data/model/sign_up_model.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_alert_dialog.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_bottom.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_confirm_password.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_email.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_name.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_field_password.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_icon.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_loading_button.dart';
import 'package:final_project/features/auth/presentation/widgets/custom_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_strings.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess && state.status) {
          context.go('/login');
        } else if (state is AuthFalier) {
          CustomAlertDialog.show(
            context,
            title: 'Sign Up',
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
                    const CustomIcon(icon: Icons.person_add_outlined),
                    const SizedBox(height: 24),
                    const CustomTitle(text: AppStrings.createAccount),
                    const SizedBox(height: 48),
                    CustomFieldName(nameController: _nameController),
                    const SizedBox(height: 16),
                    CustomFieldEmail(emailController: _emailController),
                    const SizedBox(height: 16),
                    CustomFieldPassword(passwordController: _passwordController),
                    const SizedBox(height: 16),
                    CustomFieldConfirmPassword(
                      confirmPasswordController: _confirmPasswordController,
                      passwordController: _passwordController,
                    ),
                    const SizedBox(height: 24),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        final isLoading = state is AuthLoading;
                        return CustomLoadingButton(
                          isLoading: isLoading,
                          text: AppStrings.signUp,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              context.read<AuthCubit>().signUp(
                                    model: SignUpModel(
                                      username: _nameController.text.trim(),
                                      email: _emailController.text.trim(),
                                      password: _passwordController.text.trim(),
                                      confirmPassword:
                                          _confirmPasswordController.text.trim(),
                                    ),
                                  );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(AppStrings.alreadyHaveAccount),
                        CustomBottom(
                          title: AppStrings.signIn,
                          navigate: '/login',
                        ),
                      ],
                    ),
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
