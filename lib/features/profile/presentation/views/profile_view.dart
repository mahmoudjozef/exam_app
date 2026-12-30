import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/animate/app_animations.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_state.dart';
import 'package:exam_app/features/profile/presentation/cubit/profile/profile_view_model.dart';
import 'package:exam_app/features/profile/presentation/widgets/ProfileAvatar.dart';
import 'package:exam_app/features/profile/presentation/widgets/ReadOnlyTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileViewModel>(
      create: (context) => getIt<ProfileViewModel>()..onEvent(GetUserData()),
      child: BlocListener<ProfileViewModel, ProfileState>(
        listenWhen: (previous, current) =>
            previous.logoutState != current.logoutState,
        listener: (context, state) {
          if (state.logoutState.data != null) {
            context.go(AppConstants.loginRoute);
          } else if (state.logoutState.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.logoutState.errorMessage!)),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              AppConstants.profileTitle,
              style: AppTextStyles.medium20Black,
            ),
            actions: [
              BlocBuilder<ProfileViewModel, ProfileState>(
                buildWhen: (previous, current) =>
                    previous.logoutState.isLoading !=
                    current.logoutState.isLoading,
                builder: (context, state) {
                  final isLoading = state.logoutState.isLoading;
                  return IconButton(
                    onPressed: isLoading
                        ? null
                        : () => context.read<ProfileViewModel>().onEvent(
                            LogOutEvent(),
                          ),
                    icon: isLoading
                        ? SizedBox(
                            width: 20.r,
                            height: 20.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : Icon(
                            Icons.logout_outlined,
                            color: AppColors.errorColor,
                          ),
                  );
                },
              ),
            ],
          ),
          body: BlocBuilder<ProfileViewModel, ProfileState>(
            buildWhen: (previous, current) =>
                previous.profileData != current.profileData,
            builder: (context, state) {
              if (state.profileData.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.profileData.errorMessage != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(state.profileData.errorMessage!),
                      SizedBox(height: 16.h),
                      ElevatedButton(
                        onPressed: () => context
                            .read<ProfileViewModel>()
                            .onEvent(GetUserData()),
                        child: const Text(AppConstants.retry),
                      ),
                    ],
                  ),
                );
              }

              final user = state.profileData.data;

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  spacing: 24.h,
                  children: [
                    AppAnimations.animateItem(
                      ProfileAvatar(),
                      0,
                      withScale: true,
                    ),
                    AppAnimations.animateItem(
                      ReadOnlyTextField(
                        labelText: AppConstants.usernameLabel,
                        hintText: user?.username ?? '',
                      ),
                      1,
                    ),
                    AppAnimations.animateItem(
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ReadOnlyTextField(
                              labelText: AppConstants.firstNameLabel,
                              hintText: user?.firstName ?? '',
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: ReadOnlyTextField(
                              labelText: AppConstants.lastNameLabel,
                              hintText: user?.lastName ?? '',
                            ),
                          ),
                        ],
                      ),
                      2,
                    ),
                    AppAnimations.animateItem(
                      ReadOnlyTextField(
                        labelText: AppConstants.emailLabel,
                        hintText: user?.email ?? '',
                      ),
                      3,
                    ),
                    AppAnimations.animateItem(
                      ReadOnlyTextField(
                        labelText: AppConstants.passwordLabel,
                        hintText: AppConstants.obscurehintText,
                        suffixIcon: TextButton(
                          onPressed: () {},
                          child: const Text(AppConstants.change),
                        ),
                      ),
                      4,
                    ),
                    AppAnimations.animateItem(
                      ReadOnlyTextField(
                        labelText: AppConstants.phoneLabel,
                        hintText: user?.phone ?? '',
                      ),
                      5,
                    ),
                    AppAnimations.animateItem(
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: user == null
                              ? null
                              : () async {
                                  final updated = await context.push<bool>(
                                    AppConstants.editProfilePath,
                                    extra: user,
                                  );
                                  if (updated == true && context.mounted) {
                                    context.read<ProfileViewModel>().onEvent(
                                      GetUserData(),
                                    );
                                  }
                                },
                          child: Text(AppConstants.editProfile),
                        ),
                      ),
                      6,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
