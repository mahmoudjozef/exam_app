import 'package:exam_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ReadOnlyTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final Widget? suffixIcon;

  const ReadOnlyTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: true,
      
      decoration: InputDecoration(
        labelText: labelText,
        hintStyle: AppTextStyles.medium16Black,
        hintText: hintText,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
