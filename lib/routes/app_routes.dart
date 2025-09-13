import 'package:flutter/material.dart';
import 'package:practice_2/flexible_dropdown_container.dart';
import 'package:practice_2/screens/auth/login_screen.dart';
import 'package:practice_2/screens/home/home_screen.dart';
import 'package:practice_2/screens/home/tap_controll.dart';
import 'package:practice_2/screens/products/details_screen.dart';
import 'package:practice_2/screens/products/products_screen.dart';

class AppRoute {
  static const flasscreen = '/';
  static const login = '/login';
  static const home = '/home';
  static const products = '/products';
  static const detail = '/products/details';
  static const tep = '/tap';
  static const flexibleContainer = '/flex_container';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case flexibleContainer:
        return MaterialPageRoute(builder: (_) => FlexibleDropdownContainer());
      case tep:
        return MaterialPageRoute(builder: (_) => TapControll());
      case login:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case products:
        return MaterialPageRoute(builder: (_) => ProductsScreen());
      case detail:
        final args = settings.arguments as String?;
        return MaterialPageRoute(
            builder: (_) => DetailsScreen(data: args ?? 'No data'));
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
