import 'package:flutter/material.dart';
import 'package:medic_reminder/core/constants/theme.dart';

class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;

  const CustomCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin,
      decoration: AppCardStyle.decoration,
      padding: padding ?? const EdgeInsets.all(16),
      child: child,
    );

    return onTap != null
        ? InkWell(onTap: onTap, borderRadius: BorderRadius.circular(22), child: card)
        : card;
  }
}
