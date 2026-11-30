import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/otp_verification_view_body.dart';



class OtpVerificationView extends StatelessWidget {
  const OtpVerificationView({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: CustomAppBar(title: AppConstants.passwordAppBarTitle ,),
      body: SafeArea(child: OtpVerificationViewBody(email: email)),
    );
  }
}