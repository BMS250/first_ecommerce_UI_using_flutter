import 'package:ecommerce/core/resources/app_colors.dart';
import 'package:ecommerce/features/Categories/Category.dart';
import 'package:ecommerce/features/Home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/resources/app_icons.dart';
import '../Profiles/Profile.dart';
import '../Registeration/Login.dart';
import '../carts/view.dart';
import '../orders/view.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  int currentIndex = 0;
  List<Widget> screens = [
    Home(),
    Category(),
    Cart(),
    Orders(),
    Profile()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      bottomNavigationBar:
          BottomNavigationBar(
            currentIndex: currentIndex,
            selectedItemColor: AppColors.primaryColor,
            unselectedItemColor: AppColors.cartItemCounterColor,
            selectedLabelStyle: TextStyle(color: AppColors.primaryColor),
            unselectedLabelStyle: TextStyle(color: AppColors.cartItemCounterColor),
            onTap: (value) {
              setState(() {
                currentIndex = value;
              });
            },
            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppIcons.home,
                  width: 20,
                  colorFilter: ColorFilter.mode(
                    currentIndex == 0 ? AppColors.primaryColor : AppColors.cartItemCounterColor
                  , BlendMode.srcIn),
                ),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(
                  AppIcons.category,
                  colorFilter: ColorFilter.mode(
                      currentIndex == 1 ? AppColors.primaryColor : AppColors.cartItemCounterColor
                      , BlendMode.srcIn),
                ),
                label: "Category",
              ),
              BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.cart,
                    colorFilter: ColorFilter.mode(
                    currentIndex == 2 ? AppColors.primaryColor : AppColors.cartItemCounterColor
                    , BlendMode.srcIn),
                  ),
                  label: "Cart"
              ),
              BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.order,
                    height: 22,
                    colorFilter: ColorFilter.mode(
                        currentIndex == 3 ? AppColors.primaryColor : AppColors.cartItemCounterColor
                        , BlendMode.srcIn),
                  ),
                  label: "Order"
              ),
              BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.user,
                    colorFilter: ColorFilter.mode(
                        currentIndex == 4 ? AppColors.primaryColor : AppColors.cartItemCounterColor
                        , BlendMode.srcIn),
                  ),
                  label: "Profile"
              ),
          ]),
      body: screens[currentIndex],
    );
  }
}
