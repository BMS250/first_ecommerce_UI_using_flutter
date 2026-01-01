import 'package:ecommerce/features/NavigationBar/view.dart';
import 'package:ecommerce/features/Registeration/Sign%20Up.dart';
import 'package:ecommerce/features/widgets/password_field.dart';
import 'package:flutter/material.dart';

import '../widgets/app_field.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xffff5e00);
    const secondaryColor = Color(0xff6D3805);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(
          Icons.arrow_back_ios_new,
          color: mainColor,
        ),
        title: Text(
          "Login",
          style: TextStyle(
            color: mainColor
          ),
        ),
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment:  CrossAxisAlignment.stretch,
            spacing: 20,
            children: [
              Image.asset("assets/images/loginIcon.png"),
              Text(
                "Enter your Email and Password to access your account.",
                style: TextStyle(
                  fontSize: 21,
                  color: secondaryColor
                ),
              ),
              AppField(
                hintText: "Email",
                endIcon: SizedBox(),
                isHidden: false,
              ),
              PasswordField(
                hintText: "Password",
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Forgot Password",
                    style: TextStyle(
                      color: mainColor,

                    ),
                  )
                ]
              ),

              ElevatedButton(
                  onPressed: (){
                    Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (context) => HomeNav()
                        )
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainColor,
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white
                    ),
                  ),
              ),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      // textAlign: TextAlign.,
                      style: TextStyle(
                        color: secondaryColor,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => SignUp())
                      ),
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          color: mainColor,
                        ),
                      ),
                    )

                  ]
              ),
            ],
          ),)
      ),
    );
  }
}


