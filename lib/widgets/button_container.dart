import 'package:flutter/material.dart';

import 'widgets.dart';

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({super.key, required this.text,required this.onTap});
  final String text;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.deepPurpleAccent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: DisplayWhiteText( text: text, fontSize: 25),
      ),
    );
  }
}
