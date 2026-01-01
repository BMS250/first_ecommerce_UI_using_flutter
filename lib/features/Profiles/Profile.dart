import 'package:flutter/material.dart';

import '../../core/resources/app_colors.dart';

class Profile extends StatefulWidget {
  final bool showBackButton;
  const Profile({super.key, this.showBackButton = false});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool isSwitchOn = true;

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff804F1E);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: widget.showBackButton
            ? GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.primaryColor,
                ),
              )
            : SizedBox.shrink(),
        title: Text(
          "Profile",
          style: TextStyle(
            color: mainColor,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 33,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.person,
                        color: secondaryColor,
                        fontWeight: FontWeight.bold,
                        size: 32,
                      ),
                      Text(
                        "   Edit Profile",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: secondaryColor,
                    fontWeight: FontWeight.bold,
                    size: 18,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.key,
                        color: secondaryColor,
                        fontWeight: FontWeight.bold,
                        size: 32,
                      ),
                      Text(
                        "   Change Password",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: secondaryColor,
                    fontWeight: FontWeight.bold,
                    size: 18,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.credit_card,
                        color: secondaryColor,
                        fontWeight: FontWeight.bold,
                        size: 32,
                      ),
                      Text(
                        "   My Cards",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: secondaryColor,
                    fontWeight: FontWeight.bold,
                    size: 18,
                  ),
                ],
              ),
              Text(
                "App Settings",
                style: TextStyle(
                  color: mainColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/images/bell.png",
                        color: secondaryColor,
                        width: 20,
                      ),
                      Text(
                        "   Notifications",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Switch(
                      value: isSwitchOn,
                      onChanged: (value) {
                        setState(() {
                          isSwitchOn = value;
                        });
                      },
                    activeThumbColor: AppColors.primaryColor,
                    inactiveThumbColor: secondaryColor,
                  )
                  // Image.asset("assets/images/keyBtn.png", width: 39),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        "assets/images/translator.png",
                        color: secondaryColor,
                        width: 24,
                      ),
                      Text(
                        "   Language",
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "English  ",
                        style: TextStyle(color: secondaryColor, fontSize: 16),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: secondaryColor,
                        fontWeight: FontWeight.bold,
                        size: 18,
                      ),
                    ],
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Row(
                  children: [
                    Icon(
                      Icons.logout,
                      color: secondaryColor,
                      fontWeight: FontWeight.bold,
                      size: 32,
                    ),
                    Text(
                      "   Logout",
                      style: TextStyle(
                        color: secondaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
