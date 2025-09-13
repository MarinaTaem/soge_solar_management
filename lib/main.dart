import 'package:flutter/material.dart';
import 'package:practice_2/pdf_export/pages/invoices.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   title: 'Flutter Navigation Example',
    //   debugShowCheckedModeBanner: false,
    //   initialRoute: AppRoute.flexibleContainer,
    //   onGenerateRoute: AppRoute.generateRoute,
    // );
    return MaterialApp(
      home: Invoices(),
    );
  }
}
