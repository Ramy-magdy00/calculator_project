import 'package:calculator/screens/ultis/AppColors.dart' show AppColors;
import 'package:calculator/screens/ultis/Style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final int flex;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double? size;
  final Function x;

  CustomButton({
    super.key,
    this.flex = 1,
    required this.text,
    this.backgroundColor = AppColors.gray,
    this.textColor = AppColors.darkBlue,
    required this.x,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(backgroundColor),

            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          onPressed: () {
            x(text);

          },
          child: Text(
            text,
            style: Style.darkBlue32medium.copyWith(
              color: textColor,
              fontSize: size,
            ),
          ),
        ),
      ),
    );
  }
}
