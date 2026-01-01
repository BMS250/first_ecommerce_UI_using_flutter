import 'package:ecommerce/core/resources/app_colors.dart';
import 'package:ecommerce/core/resources/app_images.dart';
import 'package:ecommerce/features/Categories/Category.dart';
import 'package:ecommerce/features/orders/view.dart';
import 'package:ecommerce/features/widgets/category_item.dart';
import 'package:ecommerce/features/widgets/deal_item.dart';
import 'package:flutter/material.dart';

import '../carts/view.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> categoryColors = [0xffEDD0FF, 0xffFFD9BA, 0xffFACCCC, 0xffFBC1BD];
    List<String> categoryImages = [
      AppImages.grapes,
      AppImages.pumpkin,
      AppImages.meat,
      AppImages.fish,
    ];
    List<String> categoryLabels = ["Fruits", "Vegetables", "Meat", "Fish"];

    List<String> dealImages = [
      AppImages.apple,
      AppImages.banana,
      AppImages.avocado,
      AppImages.salmon,
    ];
    List<String> dealNames = [
      "Red Apple",
      "Yellow Banana",
      "Green Avocado",
      "Orange Salmon",
    ];
    List<String> dealDescriptions = ["0.2 kg", "0.1 kg", "0.25 kg", "1 kg"];
    List<num> dealPrices = [2.99, 1.49, 5.99, 7.99];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          spacing: 22,
          children: [
            Image.asset(AppImages.start),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Categories",
                  style: TextStyle(
                    color: AppColors.cartItemCounterColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => Category(showBackButton: true))),

                  child: Text(
                    "See All",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categoryLabels.length,
                itemBuilder: (context, index) => CategoryItem(
                  categoryColor: categoryColors[index],
                  categoryImage: categoryImages[index],
                  categoryLabel: categoryLabels[index],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Popular deals",
                  style: TextStyle(
                    color: AppColors.cartItemCounterColor,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Cart(showBackButton: true))
                  ),
                  child: Text(
                  "See All",
                  style: TextStyle(color: AppColors.primaryColor, fontSize: 18),
                ),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: dealImages.length,
                itemBuilder: (context, index) => DealItem(
                  image: dealImages[index],
                  name: dealNames[index],
                  desc: dealDescriptions[index],
                  price: dealPrices[index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
