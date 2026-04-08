import 'package:animacoes_flutter/screens/home/widgets/animated_list_view.dart';
import 'package:animacoes_flutter/screens/home/widgets/fade_container.dart';
import 'package:animacoes_flutter/screens/home/widgets/home_top.dart';
import 'package:flutter/material.dart';

class HomeStaggerAnimation extends StatelessWidget {
  final AnimationController controller;

  final Animation<double> containerGrow;
  final Animation<EdgeInsets> listSlidePosition;
  final Animation<Color?> fadeAnimation;

  HomeStaggerAnimation({
    super.key,
    required this.controller,
  }) : containerGrow = CurvedAnimation(
         parent: controller,
         curve: Curves.ease,
       ),
       listSlidePosition =
           EdgeInsetsTween(
             begin: EdgeInsets.only(bottom: 0),
             end: EdgeInsets.only(bottom: 80),
           ).animate(
             CurvedAnimation(
               parent: controller,
               curve: Interval(0.325, 0.8, curve: Curves.ease),
             ),
           ),
       fadeAnimation = ColorTween(
         begin: Colors.deepPurple,
         end: Colors.blue.withValues(alpha: 0),
       ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOutQuint));

  Widget _buildAnimation(BuildContext context, Widget? child) {
    return Stack(
      children: [
        ListView(
          padding: .zero,
          children: [
            HomeTop(containerGrow: containerGrow),
            AnimatedListView(listSlidePosition: listSlidePosition),
          ],
        ),
        IgnorePointer(child: FadeContainer(fadeAnimation: fadeAnimation)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: controller,
        builder: _buildAnimation,
      ),
    );
  }
}
