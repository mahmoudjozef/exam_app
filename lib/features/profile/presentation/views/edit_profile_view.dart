import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/constants/app_constants.dart';
import 'package:exam_app/core/constants/app_validation.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:exam_app/features/profile/domain/entities/profile_entity.dart';
import 'package:exam_app/features/profile/presentation/cubit/edit_profile/edit_profile_event.dart';
import 'package:exam_app/features/profile/presentation/cubit/edit_profile/edit_profile_state.dart';
import 'package:exam_app/features/profile/presentation/cubit/edit_profile/edit_profile_view_model.dart';
import 'package:exam_app/features/profile/presentation/widgets/ProfileAvatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key, required this.user});

  final ProfileEntity user;

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController usernameController;
  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController(
      text: widget.user.username ?? '',
    );
    firstNameController = TextEditingController(
      text: widget.user.firstName ?? '',
    );
    lastNameController = TextEditingController(
      text: widget.user.lastName ?? '',
    );
    emailController = TextEditingController(text: widget.user.email ?? '');
    phoneController = TextEditingController(text: widget.user.phone ?? '');
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  bool get _hasChanges {
    return usernameController.text.trim() != (widget.user.username ?? '') ||
        firstNameController.text.trim() != (widget.user.firstName ?? '') ||
        lastNameController.text.trim() != (widget.user.lastName ?? '') ||
        emailController.text.trim() != (widget.user.email ?? '') ||
        phoneController.text.trim() != (widget.user.phone ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EditProfileViewModel>(
      create: (context) => getIt<EditProfileViewModel>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            AppConstants.editProfile,
            style: AppTextStyles.medium20Black,
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 24.h,
              children: [
                const ProfileAvatar(),
                TextFormField(
                  controller: usernameController,
                  validator: (val) => AppValidation.userName(val),
                  decoration: const InputDecoration(
                    labelText: AppConstants.usernameLabel,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: firstNameController,
                        validator: (val) => AppValidation.lastAndFirstName(val),
                        decoration: const InputDecoration(
                          labelText: AppConstants.firstNameLabel,
                        ),
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: TextFormField(
                        controller: lastNameController,
                        validator: (val) => AppValidation.lastAndFirstName(val),
                        decoration: const InputDecoration(
                          labelText: AppConstants.lastNameLabel,
                        ),
                      ),
                    ),
                  ],
                ),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (val) => AppValidation.email(val),
                  decoration: const InputDecoration(
                    labelText: AppConstants.emailLabel,
                  ),
                ),
                TextFormField(
                  controller: passwordController,
                  readOnly: true,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: AppConstants.passwordLabel,
                    hintText: AppConstants.obscurehintText,
                    suffixIcon: TextButton(
                      onPressed: () {
                        context.push(AppConstants.changePasswordPath);
                      },
                      child: const Text(AppConstants.change),
                    ),
                  ),
                ),

                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (val) => AppValidation.phone(val),
                  decoration: const InputDecoration(
                    labelText: AppConstants.phoneLabel,
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  child: BlocConsumer<EditProfileViewModel, EditProfileState>(
                    listenWhen: (previous, current) =>
                        previous.profileData != current.profileData,
                    listener: (context, state) {
                      if (state.profileData.data != null) {
                        context.pop(true);
                      } else if (state.profileData.errorMessage != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.profileData.errorMessage!),
                          ),
                        );
                      }
                    },
                    buildWhen: (previous, current) =>
                        previous.profileData != current.profileData,
                    builder: (context, state) {
                      return ListenableBuilder(
                        listenable: Listenable.merge([
                          emailController,
                          firstNameController,
                          lastNameController,
                          phoneController,
                          usernameController,
                        ]),
                        builder: (context, _) {
                          return ElevatedButton(
                            onPressed:
                                state.profileData.isLoading || !_hasChanges
                                ? null
                                : () {
                                    if (!_formKey.currentState!.validate())
                                      return;

                                    context
                                        .read<EditProfileViewModel>()
                                        .onEvent(
                                          ChangeProfileData(
                                            email: emailController.text.trim(),
                                            firstName: firstNameController.text
                                                .trim(),
                                            lastName: lastNameController.text
                                                .trim(),
                                            phone: phoneController.text.trim(),
                                            username: usernameController.text
                                                .trim(),
                                          ),
                                        );
                                  },
                            child: state.profileData.isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColors.lightGray,
                                    ),
                                  )
                                : const Text(AppConstants.update),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
