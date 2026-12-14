import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

class CompDrawSvg extends StatelessWidget {
  const CompDrawSvg({
    super.key,
    required this.iconName,
    this.color,
    this.size = 16,
    this.onTap,
  });

  final String iconName;
  final Color? color;
  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(
        "assets/icons/$iconName-symbolic.svg",
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(
          color != null ? color! : Colors.white,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
