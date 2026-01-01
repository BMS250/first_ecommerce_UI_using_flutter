import 'package:ecommerce/core/resources/app_images.dart';
import 'package:ecommerce/features/widgets/app_field.dart';
import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class Category extends StatelessWidget {
  final bool showBackButton;
  const Category({super.key, this.showBackButton = false});

  @override
  Widget build(BuildContext context) {

    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff6D3805);
    const lightSecondaryColor = Color(0x916D3805);
    const backgroundColor = Color(0xfff3f3f3);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: showBackButton ?
          GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(
                  Icons.arrow_back_ios_new, color: AppColors.primaryColor)
          )
          : SizedBox.shrink(),
        title: Padding(
          padding: EdgeInsets.only(top: 30, bottom: 9),
          child: Text(
            "Category",
            style: TextStyle(
              color: mainColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20,),
            // Search Bar
            Padding(
              padding: EdgeInsets.fromLTRB(10, 0, 23, 37),
              child: AppField(
                isSearch: true,
                hintText: "Search",
                endIcon: SizedBox(), isHidden: false)
            ),
            // Categories
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                spacing: 24,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffEDD0FF),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.grapes,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fruits",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFD9BA),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.pumpkin,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Vegetables",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFACCCC),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.meat,
                              width: 69,
                            ),
                          ),
                          Text("Meat", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFBC1BD),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.fish,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fish",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFE299),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/shrimp.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Shrimp",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffD3E5C4),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/juice.png",
                              width: 43,
                            ),
                          ),
                          Text("Juice", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffEDD0FF),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.grapes,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fruits",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFD9BA),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.pumpkin,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Vegetables",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFACCCC),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.meat,
                              width: 69,
                            ),
                          ),
                          Text("Meat", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFBC1BD),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.fish,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fish",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFE299),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/shrimp.png",
                              width: 69,
                            ),
                          ),
                          Text(
                            "Shrimp",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffD3E5C4),
                            minRadius: 50,
                            child: Image.asset(
                              "assets/images/juice.png",
                              width: 43,
                            ),
                          ),
                          Text("Juice", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 12,
                    children: [
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffEDD0FF),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.grapes,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Fruits",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFFD9BA),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.pumpkin,
                              width: 69,
                            ),
                          ),
                          Text(
                            "Vegetables",
                            style: TextStyle(color: secondaryColor),
                          ),
                        ],
                      ),
                      Column(
                        spacing: 17,
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xffFACCCC),
                            minRadius: 50,
                            child: Image.asset(
                              AppImages.meat,
                              width: 69,
                            ),
                          ),
                          Text("Meat", style: TextStyle(color: secondaryColor)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}
