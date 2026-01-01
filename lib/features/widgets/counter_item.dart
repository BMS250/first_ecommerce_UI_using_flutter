import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class CounterItem extends StatelessWidget {
  final String icon;
  final double radius;
  const CounterItem({super.key, required this.icon, required this.radius});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      radius: radius,
      child: Text(
        icon,
        style: TextStyle(
          height: 1.9,
          color: AppColors.cartItemCounterColor,
        ),
      )
    );
  }
}
