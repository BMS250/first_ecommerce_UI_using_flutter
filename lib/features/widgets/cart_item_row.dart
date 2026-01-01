import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class CartItemRow extends StatefulWidget {
  num cartItemPrice;
  final double widthSpacing;

  CartItemRow({
    super.key,
    required this.cartItemPrice,
    required this.widthSpacing,
  });

  @override
  State<CartItemRow> createState() => _CartItemRowState();
}

class _CartItemRowState extends State<CartItemRow> {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          spacing: widget.widthSpacing,
          children: [
            SizedBox(
              width: 30,
              height: 30,
              child: ElevatedButton(
                onPressed: () {
                  if (counter > 1) {
                    setState(() {
                      counter--;
                      widget.cartItemPrice = num.parse(
                        (widget.cartItemPrice / (counter + 1) * counter)
                            .toStringAsFixed(2),
                      );
                    });
                  }
                },
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  "-",
                  style: TextStyle(color: AppColors.cartItemCounterColor),
                ),
              ),
            ),
            Text(
              "$counter",
              style: TextStyle(color: AppColors.cartItemCounterColor),
            ),
            // CounterItem(icon: "+", radius: 14),
            SizedBox(
              width: 30,
              height: 30,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    counter++;
                    widget.cartItemPrice = num.parse(
                      (widget.cartItemPrice / (counter - 1) * counter)
                          .toStringAsFixed(2),
                    );
                  });
                },
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  "+",
                  style: TextStyle(color: AppColors.cartItemCounterColor),
                ),
              ),
            ),
          ],
        ),
        Text(
          "\$${widget.cartItemPrice}/ kg",
          style: TextStyle(color: AppColors.cartItemCounterColor, fontSize: 18),
        ),
      ],
    );
  }
}
