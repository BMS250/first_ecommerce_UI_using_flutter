import 'package:ecommerce/core/resources/app_colors.dart';
import 'package:ecommerce/core/resources/app_images.dart';
import 'package:flutter/material.dart';

import 'cart_item_row.dart';

class DealItem extends StatelessWidget {
  final String image;
  final String name;
  final String desc;
  final num price;
  const DealItem({
    super.key,
    required this.image,
    required this.name,
    required this.desc,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      margin: EdgeInsets.symmetric(horizontal: 15),
      width: 200,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(30))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Image.asset(image)),
          Text(
            name,
            style: TextStyle(
              color: AppColors.cartItemCounterColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            desc,
            style: TextStyle(
              color: AppColors.descriptionDealColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text(
          //       "\$ $price",
          //       style: TextStyle(color: AppColors.primaryColor),
          //     ),
          //     CircleAvatar(
          //       radius: 14,
          //       backgroundColor: Colors.green,
          //       child: Text("+"),
          //     ),
          //   ],
          // ),
            CartItemRow(
              cartItemPrice: price,
              widthSpacing: 6,
            ),
          SizedBox(height: 10,)
        ],
      ),
    );
  }
}
