import 'package:ecommerce/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key,
    required this.hintText, required this.endIcon, required this.isHidden,
    this.isSearch = false
  });

  final String hintText;
  final Widget endIcon;
  final bool isHidden;
  final bool isSearch;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isHidden,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xfff3f3f3),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor)
        ),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent)
        ),
        hint: Text(
          hintText,
          style: TextStyle(
              color: Color(0xffAC8E71)
          ),
        ),
        suffixIcon: endIcon,
        prefixIcon: isSearch ? Icon(Icons.search,color: Color(0xffAC8E71),) : SizedBox(),
      ),
    );
  }
}