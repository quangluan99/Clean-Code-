import 'package:flutter/material.dart';

class DisplayWhiteText extends StatelessWidget {
  final String text;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  const DisplayWhiteText({
    super.key,
    required this.text,
    this.fontSize,
    this.fontWeight,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
        final textTheme = Theme.of(context).textTheme;

    return Text(
      text,
      style: textTheme.headlineSmall?.copyWith(
        color: color ?? Colors.white,
        fontSize: fontSize ?? 20,
        fontWeight: fontWeight ?? FontWeight.bold,
      ),
    );
  }
}
