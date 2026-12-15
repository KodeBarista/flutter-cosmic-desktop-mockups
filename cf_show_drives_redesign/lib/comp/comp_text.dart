import 'package:flutter/widgets.dart';

class CompText extends StatelessWidget {
  const CompText({
    super.key,
    required this.label,
    this.color = const Color(0xFFD6E8EF),
    this.size = 24,
  });

  final String label;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 8),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
