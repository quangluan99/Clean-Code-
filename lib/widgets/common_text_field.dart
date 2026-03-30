import 'package:flutter/material.dart';

class CommonTextField extends StatelessWidget {
  const CommonTextField({
    super.key,
    required this.hintText,
    required this.title,
    this.readOnly = false,
    this.controller,
    this.maxLines,
    this.suffixIcon,
  });
  final String hintText;
  final String title;
  final TextEditingController? controller;
  final int? maxLines;
  final Widget? suffixIcon;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: textTheme.titleLarge),
        TextField(
          controller: controller,
          onTap: () {},
          maxLines: maxLines,
          readOnly: readOnly,
          
          decoration: InputDecoration(
            suffixIconConstraints: const BoxConstraints(),
            hintText: hintText,
            suffixIcon: suffixIcon,
            
          ),
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {},
        ),
      ],
    );
  }
}
