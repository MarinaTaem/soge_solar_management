import 'package:flutter/material.dart';
import 'package:practice_2/routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Log in'),
      ),
      body: Center(
        child: Column(
          children: [
            Text('Login screen'),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Navigator.pushNamed(context, AppRoute.home);
                  },
                  child: Text('Back'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoute.home);
                  },
                  child: Text('Home'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
