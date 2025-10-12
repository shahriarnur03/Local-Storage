import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Home'),
          Text('Main'),
          ElevatedButton(onPressed: () {}, child: Text("Click Here")),
        ],
      ),
    );
  }
}
