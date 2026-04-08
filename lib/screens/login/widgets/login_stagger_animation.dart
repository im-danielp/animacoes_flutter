import 'package:flutter/material.dart';

class LoginStaggerAnimation extends StatelessWidget {
  final AnimationController controller;
  final Animation<double> buttonSqueeze;
  final Animation<double> buttonZoomOut;

  LoginStaggerAnimation({
    super.key,
    required this.controller,
  }) : buttonSqueeze = Tween<double>(
         begin: 320.0,
         end: 40.0,
       ).animate(CurvedAnimation(parent: controller, curve: Interval(0.0, 0.12))),
       buttonZoomOut =
           Tween(
             begin: 60.0,
             end: 1000.0,
           ).animate(
             CurvedAnimation(
               parent: controller,
               curve: Interval(0.7, 1, curve: Curves.easeInOutQuint),
             ),
           );

  Widget _buildAnimation(BuildContext context, Widget? child) {
    return Hero(
      tag: 'fade',
      child: buttonZoomOut.value <= 70
          ? Padding(
              padding: .only(bottom: 50),
              child: SizedBox(
                width: buttonSqueeze.value,
                height: 40,
                child: FilledButton(
                  onPressed: () => controller.forward(),
                  style: FilledButton.styleFrom(padding: .all(6)),
                  child: _buildInside(context),
                ),
              ),
            )
          : Container(
              height: buttonZoomOut.value,
              width: buttonZoomOut.value,
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                shape: buttonZoomOut.value < 500 ? BoxShape.circle : BoxShape.rectangle,
              ),
            ),
    );
  }

  Widget _buildInside(BuildContext context) {
    if (buttonSqueeze.value > 70) {
      return Text('Sign In');
    } else {
      return CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation(Colors.white),
        strokeWidth: 1,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: _buildAnimation,
    );
  }
}
