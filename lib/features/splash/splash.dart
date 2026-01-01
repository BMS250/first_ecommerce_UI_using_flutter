import 'package:ecommerce/features/Intro/Welcome.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(seconds: 3),
    )
        .then(
          (value) {
        if (mounted) {
          Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => Welcome(),
              )
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/splashIcon.png")
        ]
      )
    );
  }
}
