import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class CategoryItem extends StatelessWidget {
  final int categoryColor;
  final String categoryImage;
  final String categoryLabel;
  const CategoryItem({super.key, required this.categoryColor, required this.categoryImage, required this.categoryLabel});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        spacing: 17,
        children: [
          CircleAvatar(
            backgroundColor: Color(categoryColor),
            minRadius: 50,
            child: Image.asset(
              categoryImage,
              width: 69,
            ),
          ),
          Text(
            categoryLabel,
            style: TextStyle(color: AppColors.cartItemCounterColor),
          ),
        ],
      ),
    );
  }
}
