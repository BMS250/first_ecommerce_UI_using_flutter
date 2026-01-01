import 'package:ecommerce/features/Registeration/Login.dart';
import 'package:ecommerce/features/Registeration/Sign%20Up.dart';
import 'package:flutter/material.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                Image.asset("assets/images/welcomeIcon.png", height: 362),
                Text(
                  "Welcome to our app",
                  style: TextStyle(color: secondaryColor, fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Shop online and get groceries\ndelivered from stores to your home\nin as fast as 1 hour .",
                  style: TextStyle(color: secondaryColor, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (context) => SignUp()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                    fixedSize: Size(double.infinity, 50),
                  ),
                  child: Text(
                    "Sign up",
                    style: TextStyle(color: Colors.white),
                  ),
                  ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (context) => Login()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    fixedSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(45),
                      side: BorderSide(color: mainColor),
                    ),
                  ),

                  child: Text(
                    "Sign in",
                    style: TextStyle(
                      color: mainColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
