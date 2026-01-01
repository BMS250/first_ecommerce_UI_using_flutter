import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class OrderItem extends StatelessWidget {
  final int orderNumber;

  final String orderPrice;

  final String orderStatus;

  final String orderDate;

  bool isGreen;

  OrderItem({
    super.key,
    required this.orderNumber,
    required this.orderPrice,
    required this.orderStatus,
    required this.orderDate,
    this.isGreen = true,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, Color> statusColors = {
      "Delivered": Colors.green,
      "Canceled": Colors.red,
      "Pended": Colors.amber
    };
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primaryColor,
                  radius: 24,
                  child: Image.asset("assets/images/cart.png", width: 22),
                ),
                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order $orderNumber",
                      style: TextStyle(
                        color: AppColors.orderSubTitleColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      orderStatus,
                      style: TextStyle(fontSize: 14, color: statusColors[orderStatus]),
                    ),
                    Text(
                      orderDate,
                      style: TextStyle(
                        color: AppColors.orderSubTitleColor,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                trailing: Text(
                  "\$$orderPrice",
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
