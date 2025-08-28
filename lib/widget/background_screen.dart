import 'package:flutter/material.dart';

class BackgroundScreen extends StatelessWidget {
  const BackgroundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Colors.blue.withOpacity(0.4),
                Colors.white.withOpacity(0.5),
              ],
              radius: 3.0,
              stops: const [
                0.05,
                0.2,
              ],
              focal: Alignment.topLeft,
            ),
          ),
        ),
      ),
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Colors.red.withOpacity(0.5),
                Colors.white.withOpacity(0.5),
              ],
              radius: 5.0,
              stops: const [
                0.03,
                0.11,
              ],
              focal: Alignment.centerRight,
            ),
          ),
        ),
      ),
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                Colors.yellow.withOpacity(0.5),
                Colors.white,
              ],
              radius: 3.0,
              stops: const [
                0.1,
                0.2,
              ],
              focal: Alignment.bottomLeft,
            ),
          ),
        ),
      )
    ]);
  }
}
