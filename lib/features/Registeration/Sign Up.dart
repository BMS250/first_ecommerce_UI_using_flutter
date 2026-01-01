import 'package:ecommerce/features/Home/home.dart';
import 'package:ecommerce/features/NavigationBar/view.dart';
import 'package:flutter/material.dart';

import '../widgets/app_field.dart';
import '../widgets/password_field.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back_ios_new, color: mainColor),
        ) ,
        title: Text("Sign Up", style: TextStyle(color: mainColor)),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(9, 6, 50, 7),
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/loginIcon.png",
                    width: 278,
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16, 14, 16, 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // SizedBox(height: 8),
                  Text(
                    "Please enter your information to\ncreate an account.",
                    style: TextStyle(color: secondaryColor, fontSize: 18),
                  ),
                  // SizedBox(height: 8),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(9, 0, 23, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  AppField(
                    hintText: "Name",
                    endIcon: SizedBox(),
                    isHidden: false,
                  ),
                  AppField(
                    hintText: "Email",
                    endIcon: SizedBox(),
                    isHidden: false,
                  ),
                  PasswordField(
                    hintText: "Password",
                  ),
                  PasswordField(
                    hintText: "Confirm Password",
                  ),
                  SizedBox(height: 21),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => HomeNav(),
                          )
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: mainColor),
                    child: Text(
                      "Sign up",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
