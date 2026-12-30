import 'dart:developer';
import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/animate/app_animations.dart';
import 'package:exam_app/core/constants/app_validation.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/auth/presentation/cubit/signup/signup_events.dart';
import 'package:exam_app/features/auth/presentation/cubit/signup/signup_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/signup/signup_viewmodel.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _firstNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _rePasswordCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  late final AnimationController _shakeController;
  late final TapGestureRecognizer _loginTapRecognizer;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );

    _loginTapRecognizer = TapGestureRecognizer()
      ..onTap = () {
        if (mounted) {
          context.go(AppConstants.loginRoute);
        }
      };
  }

  @override
  void dispose() {
    _shakeController.dispose();
    _loginTapRecognizer.dispose();
    _usernameCtrl.dispose();
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _rePasswordCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _triggerShake() {
    _shakeController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SignupViewmodel>(
      create: (context) => getIt<SignupViewmodel>(),
      child: Scaffold(
        appBar: AppBar(title: Text(AppConstants.signUpTitle)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0.w),
          child: Form(
            key: _formKey,
            child: BlocListener<SignupViewmodel, SignupState>(
              listenWhen: (previous, current) =>
                  previous.userStete != current.userStete,
              listener: (context, state) {
                final s = state.userStete;
                if (s.errorMessage != null) {
                  _triggerShake();
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(s.errorMessage!)));
                }
                if (s.data != null) {
                  log(
                    '>>>>>>>>>>Signup success: ${s.data}',
                    name: 'SignupView',
                  );
                  context.go(AppConstants.loginRoute);
                }
              },
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: AnimatedBuilder(
                  animation: _shakeController,
                  builder: (context, child) {
                    final t = _shakeController.value;
                    final dx = t == 0 || t == 1
                        ? 0.0
                        : (1 - t) *
                            10 *
                            (t * 6 % 2 == 0 ? 1 : -1) *
                            (t < 0.5 ? 1 : -1);
                    return Transform.translate(
                      offset: Offset(dx, 0),
                      child: child,
                    );
                  },
                  child: Column(
                    spacing: 24,
                    children: [
                      // userName
                      AppAnimations.animateItem(
                        TextFormField(
                          controller: _usernameCtrl,
                          decoration: const InputDecoration(
                            labelText: AppConstants.usernameLabel,
                            hintText: AppConstants.usernameHint,
                          ),
                          validator: (v) => AppValidation.userName(v),
                        ),
                        0,
                      ),
                      // last and first name
                      AppAnimations.animateItem(
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _firstNameCtrl,
                                decoration: const InputDecoration(
                                  labelText: AppConstants.firstNameLabel,
                                  hintText: AppConstants.firstNameHint,
                                ),
                                validator: (v) =>
                                    AppValidation.lastAndFirstName(v),
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: TextFormField(
                                controller: _lastNameCtrl,
                                decoration: const InputDecoration(
                                  labelText: AppConstants.lastNameLabel,
                                  hintText: AppConstants.lastNameHint,
                                ),
                                validator: (v) =>
                                    AppValidation.lastAndFirstName(v),
                              ),
                            ),
                          ],
                        ),
                        1,
                      ),
                      // email
                      AppAnimations.animateItem(
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: const InputDecoration(
                            labelText: AppConstants.emailLabel,
                            hintText: AppConstants.emailHint,
                          ),
                          validator: (v) => AppValidation.email(v),
                        ),
                        2,
                      ),
                      // pass and repass
                      AppAnimations.animateItem(
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _passwordCtrl,
                                obscureText: true,
                                decoration: const InputDecoration(
                                  labelText: AppConstants.passwordLabel,
                                  hintText: AppConstants.passwordHint,
                                ),
                                validator: (v) => AppValidation.password(v),
                              ),
                            ),
                            SizedBox(width: 16.w),
                            Expanded(
                              child: TextFormField(
                                obscureText: true,
                                controller: _rePasswordCtrl,
                                decoration: const InputDecoration(
                                  labelText: AppConstants.confirmPasswordLabel,
                                  hintText: AppConstants.confirmPasswordHint,
                                ),
                                validator: (v) => AppValidation.rePassword(
                                  v,
                                  _passwordCtrl.text,
                                ),
                              ),
                            ),
                          ],
                        ),
                        3,
                      ),
                      // phone
                      AppAnimations.animateItem(
                        TextFormField(
                          controller: _phoneCtrl,
                          decoration: const InputDecoration(
                            labelText: AppConstants.phoneLabel,
                            hintText: AppConstants.phoneHint,
                          ),
                          validator: (v) => AppValidation.phone(v),
                        ),
                        4,
                      ),
                      // submit button
                      AppAnimations.animateItem(
                        SizedBox(
                          width: 343.w,
                          child: BlocBuilder<SignupViewmodel, SignupState>(
                            buildWhen: (previous, current) =>
                                previous.userStete.isLoading !=
                                current.userStete.isLoading,
                            builder: (context, state) {
                              final isLoading = state.userStete.isLoading;
                              return ElevatedButton(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        if (_formKey.currentState!.validate()) {
                                          context.read<SignupViewmodel>().onEvent(
                                            GetUser(
                                              username: _usernameCtrl.text,
                                              firstName: _firstNameCtrl.text,
                                              lastName: _lastNameCtrl.text,
                                              email: _emailCtrl.text,
                                              password: _passwordCtrl.text,
                                              rePassword: _rePasswordCtrl.text,
                                              phone: _phoneCtrl.text,
                                            ),
                                          );
                                        } else {
                                          _triggerShake();
                                        }
                                      },
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  transitionBuilder: (child, animation) =>
                                      ScaleTransition(
                                    scale: animation,
                                    child: FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    ),
                                  ),
                                  child: isLoading
                                      ? SizedBox(
                                          key: const ValueKey('loading'),
                                          height: 20.h,
                                          width: 20.h,
                                          child:
                                              const CircularProgressIndicator(
                                            strokeWidth: 2.2,
                                          ),
                                        )
                                      : Text(
                                          AppConstants.signUpButton,
                                          key: const ValueKey('text'),
                                        ),
                                ),
                              );
                            },
                          ),
                        ),
                        5,
                        withScale: true,
                      ),
                      // login link
                      AppAnimations.loginFormItem(
                        Text.rich(
                          TextSpan(
                            text: AppConstants.alreadyHaveAccount,
                            style: AppTextStyles.regular16Black,
                            children: [
                              TextSpan(
                                text: AppConstants.login,
                                style: AppTextStyles.medium16PrimaryUnderline,
                                recognizer: _loginTapRecognizer,
                              ),
                            ],
                          ),
                        ),
                        6,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}