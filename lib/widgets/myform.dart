import 'package:final_flutter/widgets/IconsWithText.dart';
import 'package:flutter/material.dart';


class myform extends StatefulWidget {
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;

  myform ({super.key, required this.title, required this.icon, this.controller, this.validator});
  String title;
  IconData icon;

  @override
  State<myform> createState() => _myformState();
}

class _myformState extends State<myform> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: widget.validator,
      decoration: InputDecoration(
        label: IconWithText(
          sizeIcon: 20,
          sizeText: 15,
          icon: widget.icon,
          text: widget.title,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(90),
        ),
      ),
    );
  }
}
