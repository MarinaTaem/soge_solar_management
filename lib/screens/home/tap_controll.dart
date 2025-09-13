import 'package:flutter/material.dart';

class TapControll extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Custom Tabs"),
          backgroundColor: Colors.white,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(31),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: _CustomTabBar(),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text("ប្រចាំថ្ងៃ Content")),
            Center(child: Text("ប្រចាំខែ Content")),
            Center(child: Text("ប្រចាំឆ្នាំ Content")),
          ],
        ),
      ),
    );
  }
}

class _CustomTabBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final TabController controller = DefaultTabController.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final bool selected = controller.index == index;

            final labels = ["ប្រចាំថ្ងៃ", "ប្រចាំខែ", "ប្រចាំឆ្នាំ"];

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
              child: GestureDetector(
                onTap: () => controller.animateTo(index),
                child: Container(
                  height: 25,
                  width: (MediaQuery.of(context).size.width - 52) / 3,
                  // padding:
                  //     const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: selected ? Colors.blue : Colors.grey[300],
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Text(
                      labels[index],
                      style: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500,
                          fontSize: 15),
                    ),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
