import 'package:material_ui/material_ui.dart';

class DiagonalClipper extends CustomClipper<Path> {
  const DiagonalClipper({required this.dark});
  final bool dark;

  @override
  Path getClip(Size size) {
    final p = Path();
    if (dark) {
      p
        ..moveTo(0, 0)
        ..lineTo(0, size.height)
        ..lineTo(size.width, size.height);
    } else {
      p
        ..moveTo(0, 0)
        ..lineTo(size.width, 0)
        ..lineTo(size.width, size.height);
    }
    return p..close();
  }

  @override
  bool shouldReclip(DiagonalClipper old) => old.dark != dark;
}
