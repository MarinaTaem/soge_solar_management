import 'package:flutter/material.dart';

// Statefull widget named as GfgSizeTransition
class GfgSizeTransition extends StatefulWidget {
  const GfgSizeTransition({Key? key}); // Widget for the size transition

  @override
  State<GfgSizeTransition> createState() => _GfgSizeTransitionState();
}

/// The following code sets up animations and their curves.
class _GfgSizeTransitionState extends State<GfgSizeTransition>
    with TickerProviderStateMixin {
  bool isExtended = false;
  late final AnimationController _controller;
  late final Animation<double> _animationExpend;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animationExpend = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      isExtended = !isExtended;
      if (isExtended) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.green,
          title: const Text("GFG Size Transition")), // App bar with a title
      // Column contains SizeTrasition Widget
      body: Center(
        child: Column(
          children: [
            // Container(
            //   height: 500, // Container with a fixed height
            //   child: Column(
            //     children: [
            //       // SizeTransition widget
            //       SizeTransition(
            //         sizeFactor: _animationa,
            //         axis: Axis.horizontal,
            //         axisAlignment: -1,
            //         child: Center(
            //           child: Image.network(
            //               'https://media.geeksforgeeks.org/wp-content/cdn-uploads/20210419113249/gfg-new-logo-min.png'),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            Column(
              children: [
                GestureDetector(
                  onTap: _toggle,
                  child: Container(
                    height: 300,
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.red),
                    child: Center(
                      child: Text(
                        'Main Container',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                SizeTransition(
                  sizeFactor: _animationExpend,
                  axisAlignment: -1.0,
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(color: Colors.red),
                    child: Center(
                      child: Text('Transation Text'),
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
