import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

class TapButton extends StatelessWidget {
  const TapButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DefaultTabController(
        length: 7,
        child: Column(
          children: <Widget>[
            ButtonsTabBar(
              // Customize the appearance and behavior of the tab bar
              physics: ScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              backgroundColor: Colors.red,
              borderWidth: 2,
              borderColor: Colors.black,
              labelStyle: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              // Add your tabs here
              tabs: [
                Tab(child: Text('Monday')),
                Tab(child: Text('Tuseday')),
                Tab(child: Text('Wenesday')),
                Tab(child: Text('Thusday')),
                Tab(child: Text('Friday')),
                Tab(child: Text('Satuday')),
                Tab(child: Text('Sunday')),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(child: Text('')),
                  Center(child: Text('')),
                  Center(child: Text('')),
                  Center(child: Text('')),
                  Center(child: Text('')),
                  Center(child: Text('')),
                  Center(child: Text('')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
