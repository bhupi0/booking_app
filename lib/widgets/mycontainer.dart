import 'package:flutter/material.dart';

class Mycontainer extends StatefulWidget {
  Mycontainer({
    super.key,
    required this.height,
    required this.width,
    required this.radius,
    required this.color,
    this.child,
    this.onTap, // ✅ Optional gesture callback
  });

  final double height;
  final double width;
  final double radius;
  final Color color;
  final Widget? child;
  final VoidCallback? onTap; // ✅ New optional parameter

  @override
  State<Mycontainer> createState() => _MycontainerState();
}

class _MycontainerState extends State<Mycontainer> {
  @override
  Widget build(BuildContext context) {
    // Build the core container
    Widget container = Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: BorderRadius.circular(widget.radius),
      ),

      child: Center(child: widget.child),
    );

    // ✅ Wrap in GestureDetector if onTap is not null
    if (widget.onTap != null) {
      return GestureDetector(
        onTap: widget.onTap,
        child: container,
      );
    }

    return container;
  }
}
