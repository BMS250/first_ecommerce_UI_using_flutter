import 'package:flutter/material.dart';

class Test extends StatelessWidget {
  const Test({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blue,
        // height: 300,
        child: Row(
          // crossAxisAlignment: ,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
            child: Text("bola", style: TextStyle(color: Colors.white),))
          ],
        ),
      ),
    );
  }
}
