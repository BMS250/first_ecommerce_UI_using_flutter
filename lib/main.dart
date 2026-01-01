// import 'package:firstflutter/view.dart';
import 'package:ecommerce/features/Categories/Category.dart';
import 'package:ecommerce/features/splash/splash.dart';
import 'package:ecommerce/features/Registeration/Login.dart';
import 'package:ecommerce/features/Registeration/Sign%20Up.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'features/NavigationBar/view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splash());
  }
}