import 'package:final_flutter/widgets/BoldText.dart';
import 'package:flutter/material.dart';


class IconWithText extends StatelessWidget {
  IconWithText({
    super.key,
    this.colorText = Colors.black,
    required this.icon,
    this.colorIcon = Colors.black,
    this.sizeIcon = 10,
    this.sizeText = 10,
    required this.text,
  });

  final String text;
  final IconData icon;
  final Color? colorText;
  final Color? colorIcon;
  final double sizeText;
  final double sizeIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: colorIcon,
          size: sizeIcon,
        ),
        SizedBox(width: 5),
        Opacity(
          opacity: 0.5,
          child: BoldText(
            text: text,
            size: sizeText,
            color: colorText,
          ),
        ),
      ],
    );
  }
}
