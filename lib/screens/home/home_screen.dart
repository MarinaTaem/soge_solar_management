import 'package:flutter/material.dart';
import 'package:practice_2/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Home screen'),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoute.products);
              },
              child: Text('See products'),
            )
          ],
        ),
      ),
    );
  }
}
