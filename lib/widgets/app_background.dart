import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  const AppBackground({super.key, this.header, this.body, this.headerHeight});
  final Widget? body;
  final Widget? header;
  final double? headerHeight;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final deviceSize = MediaQuery.sizeOf(context);
    return Column(
      children: [
        Container(
          height: headerHeight,
          width: deviceSize.width,
          color: colors.primary,
          child: Center(child: header),
        ),
        Expanded(
          child: Container(
            width: deviceSize.width,
            color: colors.surface,
            child: body,
          ),
        ),
      ],
    );
  }
}
