import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/animate/app_animations.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/constants/app_validation.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/profile/presentation/cubit/change_password/change_password_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/change_password/change_password_state.dart';
import 'package:exam_app/features/profile/presentation/cubit/change_password/change_password_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  int _shakeTrigger = 0;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onUpdatePressed(BuildContext context) {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) {
      setState(() => _shakeTrigger++);
      return;
    }

    context.read<ChangePasswordViewModel>().onEvent(
      SubmitChangePasswordEvent(
        currentPassword: _currentPasswordController.text,
        newPassword: _newPasswordController.text,
        confirmPassword: _confirmPasswordController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChangePasswordViewModel>(
      create: (context) => getIt<ChangePasswordViewModel>(),
      child: BlocListener<ChangePasswordViewModel, ChangePasswordState>(
        listenWhen: (previous, current) =>
            previous.changePasswordState != current.changePasswordState,
        listener: (context, state) {
          final result = state.changePasswordState;
          if (result.data != null) {
            if (result.data?.message != null) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(result.data!.message!)));
            }
            context.pop(true);
          } else if (result.errorMessage != null) {
            setState(() => _shakeTrigger++);
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(result.errorMessage!)));
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios_new),
            ),
            title: Text(
              AppConstants.resetPasswordTitle,
              style: AppTextStyles.medium20Black,
            ),
          ),
          body: BlocBuilder<ChangePasswordViewModel, ChangePasswordState>(
            buildWhen: (previous, current) =>
                previous.changePasswordState.isLoading !=
                current.changePasswordState.isLoading,
            builder: (context, state) {
              final isLoading = state.changePasswordState.isLoading;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
                child: AppAnimations.shakeError(
                  triggerKey: _shakeTrigger,
                  Form(
                    key: _formKey,
                    child: Column(
                      spacing: 24.h,
                      children: [
                        AppAnimations.loginFormItem(
                          TextFormField(
                            controller: _currentPasswordController,
                            obscureText: true,
                            enabled: !isLoading,
                            decoration: InputDecoration(
                              labelText: AppConstants.currentPasswordLabel,
                              hintText: AppConstants.currentPasswordHint,
                            ),
                            validator: (value) =>
                                AppValidation.currentPassword(value),
                          ),
                          0,
                        ),
                        AppAnimations.loginFormItem(
                          TextFormField(
                            controller: _newPasswordController,
                            obscureText: true,
                            enabled: !isLoading,
                            decoration: InputDecoration(
                              labelText: AppConstants.newPasswordLabel,
                              hintText: AppConstants.newPasswordHint,
                            ),
                            validator: (value) => AppValidation.password(value),
                          ),
                          1,
                        ),
                        AppAnimations.loginFormItem(
                          TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: true,
                            enabled: !isLoading,
                            decoration: InputDecoration(
                              labelText: AppConstants.confirmPasswordLabel,
                              hintText: AppConstants.confirmPasswordHint,
                            ),
                            validator: (value) => AppValidation.rePassword(
                              value,
                              _newPasswordController.text,
                            ),
                          ),
                          2,
                        ),
                        SizedBox(height: 8.h),
                        AppAnimations.loginFormItem(
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isLoading
                                  ? null
                                  : () => _onUpdatePressed(context),
                              child: AppAnimations.submitSwitcher(
                                isLoading: isLoading,
                                loadingWidget: SizedBox(
                                  width: 20.r,
                                  height: 20.r,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white,
                                  ),
                                ),
                                child: Text(AppConstants.updateButton),
                              ),
                            ),
                          ),
                          3,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}