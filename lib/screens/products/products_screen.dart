import 'package:flutter/material.dart';
import 'package:practice_2/routes/app_routes.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text('Product screen'),
            Row(
              children: [
                ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoute.detail);
                    },
                    child: Text('See datail')),
                ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Back home')),
              ],
            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoute.login);
                },
                child: Text('Logout')),
          ],
        ),
      ),
    );
  }
}
