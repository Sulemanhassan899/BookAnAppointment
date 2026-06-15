import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedListViewBuilder extends StatelessWidget {
  const AnimatedListViewBuilder({
    super.key,
    required this.itemBuilder,
    required this.itemCount,
    this.scrollDirection = Axis.vertical,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
    this.reverse = false,
    this.controller,
    this.primary,
    this.animationDuration = 1000,
  });

  final IndexedWidgetBuilder itemBuilder;
  final int itemCount;
  final Axis scrollDirection;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final bool reverse;
  final ScrollController? controller;
  final bool? primary;
  final int animationDuration;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: itemCount,
      scrollDirection: scrollDirection,
      padding: padding,
      physics: physics,
      shrinkWrap: shrinkWrap,
      reverse: reverse,
      controller: controller,
      primary: primary,
      itemBuilder: (context, index) {
        return Animate(
          effects: [
            MoveEffect(
              duration: Duration(milliseconds: animationDuration),
              begin: const Offset(0, 20),
            ),
            FadeEffect(duration: Duration(milliseconds: animationDuration)),
          ],
          child: itemBuilder(context, index),
        );
      },
    );
  }
}

class AnimatedGridViewBuilder extends StatelessWidget {
  const AnimatedGridViewBuilder({
    super.key,
    required this.gridDelegate,
    required this.itemBuilder,
    required this.itemCount,
    this.scrollDirection = Axis.vertical,
    this.padding,
    this.physics,
    this.shrinkWrap = false,
    this.reverse = false,
    this.controller,
    this.primary,
    this.animationDuration = 1000,
  });

  final SliverGridDelegate gridDelegate;
  final IndexedWidgetBuilder itemBuilder;
  final int itemCount;
  final Axis scrollDirection;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final bool reverse;
  final ScrollController? controller;
  final bool? primary;
  final int animationDuration;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: gridDelegate,
      itemCount: itemCount,
      scrollDirection: scrollDirection,
      padding: padding,
      physics: physics,
      shrinkWrap: shrinkWrap,
      reverse: reverse,
      controller: controller,
      primary: primary,
      itemBuilder: (context, index) {
        return Animate(
          effects: [
            MoveEffect(
              duration: Duration(milliseconds: animationDuration),
              begin: const Offset(0, 20),
            ),
            FadeEffect(duration: Duration(milliseconds: animationDuration)),
          ],
          child: itemBuilder(context, index),
        );
      },
    );
  }
}
