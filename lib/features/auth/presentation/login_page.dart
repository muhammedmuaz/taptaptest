import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taptaptest/features/auth/presentation/cubit/login_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(32.r),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 450.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bar_chart_rounded,
                      size: 48.sp,
                      color: theme.colorScheme.primary,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Product Dashboard',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 32.h),
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(28.r),
                        child: BlocBuilder<LoginCubit, LoginState>(
                          builder: (context, state) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'Sign In',
                                  style: theme.textTheme.headlineSmall,
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 12.h),
                                Text(
                                  'Welcome back! Please sign in.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurfaceVariant,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 28.h),
                                TextField(
                                  controller: emailController,
                                  decoration: const InputDecoration(
                                    labelText: 'Email',
                                    prefixIcon: Icon(Icons.email_outlined),
                                  ),
                                  keyboardType: TextInputType.emailAddress,
                                  enabled: state.status != LoginStatus.loading,
                                ),
                                SizedBox(height: 16.h),
                                TextField(
                                  controller: passwordController,
                                  decoration: const InputDecoration(
                                    labelText: 'Password',
                                    prefixIcon: Icon(Icons.lock_outlined),
                                  ),
                                  obscureText: true,
                                  enabled: state.status != LoginStatus.loading,
                                ),
                                SizedBox(height: 20.h),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: state.status == LoginStatus.failure ? 20.h : 0,
                                  child: state.status == LoginStatus.failure
                                      ? Text(
                                          state.error,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(color: theme.colorScheme.error),
                                          textAlign: TextAlign.center,
                                        )
                                      : null,
                                ),
                                SizedBox(height: 16.h),
                                FilledButton(
                                  style: FilledButton.styleFrom(
                                    padding: EdgeInsets.symmetric(vertical: 16.h)
                                  ),
                                  onPressed: state.status == LoginStatus.loading
                                      ? null 
                                      : () {
                                          context.read<LoginCubit>().login(
                                                emailController.text,
                                                passwordController.text,
                                              );
                                        },
                                  child: state.status == LoginStatus.loading
                                      ? SizedBox(
                                          height: 24.h,
                                          width: 24.w,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: theme.colorScheme.onPrimary,
                                          ),
                                        )
                                      : Text(
                                          'Login',
                                          style: theme.textTheme.labelLarge?.copyWith(
                                            color: theme.colorScheme.onPrimary,
                                            fontWeight: FontWeight.bold
                                          ),
                                        ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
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