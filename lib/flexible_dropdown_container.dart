import 'package:flexible_dropdown/flexible_dropdown.dart';
import 'package:flutter/material.dart';

class FlexibleDropdownContainer extends StatefulWidget {
  const FlexibleDropdownContainer({super.key});

  @override
  State<FlexibleDropdownContainer> createState() =>
      _FlexibleDropdownContainerState();
}

class _FlexibleDropdownContainerState extends State<FlexibleDropdownContainer> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 100),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                height: 90,
                width: MediaQuery.of(context).size.width - 32,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: _isExpanded
                      ? const BorderRadius.only(
                          topLeft: Radius.circular(5),
                          topRight: Radius.circular(5),
                        )
                      : const BorderRadius.all(Radius.circular(5)),
                ),
                child: const Center(child: Text('Dropdown Button')),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              height: _isExpanded ? 90 : 0,
              width: MediaQuery.of(context).size.width - 32,
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(5),
                  bottomRight: Radius.circular(5),
                ),
              ),
              child: _isExpanded
                  ? const Center(child: Text('Dropdown Content'))
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
