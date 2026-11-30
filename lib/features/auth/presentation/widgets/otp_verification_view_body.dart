import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../config/di/di.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/app_messages.dart';
import '../cubit/reset_code/verify_reset_code_cubit.dart';
import '../cubit/reset_code/verify_reset_code_events.dart';
import '../cubit/reset_code/verify_reset_code_state.dart';
import 'auth_header.dart';
import 'otp_input_row.dart';
import 'resend_code_text.dart';

class OtpVerificationViewBody extends StatefulWidget {
  final String email;

  const OtpVerificationViewBody({
    super.key,
    required this.email,
  });

  @override
  State<OtpVerificationViewBody> createState() =>
      _OtpVerificationViewBodyState();
}

class _OtpVerificationViewBodyState
    extends State<OtpVerificationViewBody> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<VerifyResetCodeCubit>(),
      child: Builder(
        builder: (context) {
          return MultiBlocListener(
            listeners: [
              // Verify code listener
              BlocListener<VerifyResetCodeCubit, VerifyResetCodeState>(
                listenWhen: (previous, current) =>
                previous.verifyResetCode != current.verifyResetCode,
                listener: (context, state) {
                  final result = state.verifyResetCode;

                  if (result.data != null) {
                    context.push(
                      AppConstants.resetPasswordPath,
                      extra: widget.email,
                    );
                  } else if (result.errorMessage != null) {
                    AppMessages.showError(
                      context,
                      result.errorMessage!,
                    );
                  }
                },
              ),

              // Resend code listener
              BlocListener<VerifyResetCodeCubit, VerifyResetCodeState>(
                listenWhen: (previous, current) =>
                previous.resendCode != current.resendCode,
                listener: (context, state) {
                  final result = state.resendCode;

                  if (result.data != null) {
                    AppMessages.showSuccess(
                      context,
                      AppConstants.resendCodeSuccess,
                    );
                  } else if (result.errorMessage != null) {
                    AppMessages.showError(
                      context,
                      result.errorMessage!,
                    );
                  }
                },
              ),
            ],
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  SizedBox(height: 32.h),

                  const AuthHeader(
                    title: AppConstants.emailVerificationTitle,
                    subtitle: AppConstants.emailVerificationSubtitle,
                    subtitleMaxWidth: 300,
                  ),

                  SizedBox(height: 32.h),

                  OtpInputRow(
                    onCompleted: (code) {
                      context.read<VerifyResetCodeCubit>().addEvent(
                        VerifyResetCodeEvent(code),
                      );
                    },
                  ),

                  SizedBox(height: 24.h),

                  BlocSelector<
                      VerifyResetCodeCubit,
                      VerifyResetCodeState,
                      bool>(
                    selector: (state) => state.resendCode.isLoading,
                    builder: (context, isResendLoading) {
                      return ResendCodeText(
                        onResend: isResendLoading
                            ? null
                            : () {
                          context
                              .read<VerifyResetCodeCubit>()
                              .addEvent(
                            ResendCodeEvent(widget.email),
                          );
                        },
                      );
                    },
                  ),

                  BlocSelector<
                      VerifyResetCodeCubit,
                      VerifyResetCodeState,
                      bool>(
                    selector: (state) =>
                    state.verifyResetCode.isLoading ||
                        state.resendCode.isLoading,
                    builder: (context, isLoading) {
                      if (!isLoading) {
                        return const SizedBox.shrink();
                      }

                      return Padding(
                        padding: EdgeInsets.only(top: 24.h),
                        child: const CircularProgressIndicator(),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        }
      ),
    );
  }
}