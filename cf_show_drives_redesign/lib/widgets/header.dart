import 'package:material_ui/material_ui.dart';

import '../comp/comp_divider.dart';
import '../comp/comp_draw_svg.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 40, 4),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              CompDrawSvg(iconName: "go-up"),
            ],
          ),
          SizedBox(height: 4),
          CompDivider(),
        ],
      ),
    );
  }
}
