import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';
import '../widgets/cart_item.dart';

class Cart extends StatefulWidget {
  final bool showBackButton;
  const Cart({super.key, this.showBackButton = false});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  var images = [
    "assets/images/apple.png",
    "assets/images/banana.png",
    "assets/images/avocado.png",
    "assets/images/salmon.png",
  ];
  var names = ["Red Apple", "Original Banana", "Avocado Bowl", "Salmon"];
  var prices = [4.99, 5.99, 24, 50];
  var widths = [56.0, 25.0, 61.0, 90.0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: widget.showBackButton ?
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(
                  Icons.arrow_back_ios_new, color: AppColors.primaryColor))
            : SizedBox.shrink(),
        title: Text(
          "Cart",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: images.length,
                      itemBuilder: (context, index) => Dismissible(
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.only(right: 20),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                        direction: DismissDirection.endToStart,
                        key: Key('$index'),
                        onDismissed: (_) {
                          setState(() {
                            names.removeAt(index);
                            images.removeAt(index);
                            prices.removeAt(index);
                            widths.removeAt(index);
                          });
                        },
                        child: CartItem(
                          cartItemImage: images[index],
                          cartItemName: names[index],
                          cartItemPrice: prices[index],
                          cartItemImageWidth: widths[index],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text(
                        "Checkout",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
