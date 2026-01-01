import 'package:ecommerce/features/widgets/app_field.dart';
import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class PasswordField extends StatefulWidget {
  final String hintText;
  const PasswordField({super.key, required this.hintText});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return AppField(
      hintText: widget.hintText,
      endIcon: GestureDetector(
        onTap: () {
          setState(() {
            isHidden = !isHidden;
          });
        },
        child: isHidden
            ? Icon(Icons.visibility_off, color: AppColors.primaryColor)
            : Icon(Icons.remove_red_eye, color: AppColors.primaryColor),
      ),
      isHidden: isHidden,
    );
  }
}
