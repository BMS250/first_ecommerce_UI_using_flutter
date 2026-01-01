import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';
import '../widgets/order_item.dart';

class Orders extends StatelessWidget {
  final bool showBackButton;
  const Orders({super.key, this.showBackButton = false});

  @override
  Widget build(BuildContext context) {
    List<int> names = [1234, 2485, 4698, 7168];
    List<String> statues = ["Delivered", "Delivered", "Canceled", "Pended"];
    List<String> prices = ["509", "128", "300", "782"];
    List<String> dates = ["Jan 5, 2025", "Jun 20, 2025", "Oct 18, 2025", "Dec 27, 2025"];
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: showBackButton ?
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primaryColor,
              ),
            ) : SizedBox.shrink(),
          title: Text(
            "Orders",
            style: TextStyle(
              color: AppColors.primaryColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          bottom: TabBar(
            labelColor: AppColors.primaryColor,
            unselectedLabelColor: Color(0xff6D3805),
            dividerColor: Color(0x6D38050F),
            indicatorColor: AppColors.primaryColor,
            indicatorPadding: EdgeInsets.symmetric(horizontal: 40),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorWeight: 3,
            tabs: [
              Tab(
                text: "Ongoing",
              ),
              Tab(
                text: "History",
              )
          ]),
        ),
        body:
            TabBarView(children: [
              ListView.builder(
                itemCount: 2,
                itemBuilder: (context, index) =>
                    OrderItem(orderDate: dates[index], orderNumber: names[index], orderPrice: prices[index], orderStatus: statues[index],
                        isGreen: true),
              ),
              ListView.builder(
                itemCount: names.length,
                itemBuilder: (context, index) =>
                    OrderItem(orderDate: dates[index], orderNumber: names[index], orderPrice: prices[index], orderStatus: statues[index],
                        isGreen: true),
              ),
            ])


      ),
    );
  }
}
