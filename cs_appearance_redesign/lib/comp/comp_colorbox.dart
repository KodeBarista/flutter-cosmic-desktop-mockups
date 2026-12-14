import 'package:material_ui/material_ui.dart';

class CompColorbox extends StatelessWidget {
  const CompColorbox({super.key, required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 44,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white70),
        borderRadius: BorderRadius.circular(4.0),
        color: color,
      ),
    );
  }
}
