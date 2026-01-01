import 'package:ecommerce/features/widgets/cart_item_row.dart';
import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';
import 'counter_item.dart';

class CartItem extends StatefulWidget {
  final String cartItemImage;
  final String cartItemName;
  num cartItemPrice;
  final double cartItemImageWidth;

  CartItem({
    super.key,
    required this.cartItemImage,
    required this.cartItemName,
    required this.cartItemPrice,
    required this.cartItemImageWidth,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 15,
          children: [
            Image.asset(widget.cartItemImage, width: 61, height: 61),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.cartItemName,
                    style: TextStyle(
                      color: AppColors.cartItemCounterColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  CartItemRow(
                    cartItemPrice: widget.cartItemPrice,
                    widthSpacing: 22,
                  ),
                ],
              ),
            ),
          ],
        ),
        Divider(color: Color(0x6D380517)),
      ],
    );
  }
}
