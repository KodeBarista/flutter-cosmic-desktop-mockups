import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'comp_draw_svg.dart';

class CompBackRow extends StatelessWidget {
  const CompBackRow({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Padding(
        padding: EdgeInsetsGeometry.only(bottom: 10.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CompDrawSvg(iconName: "go-previous", size: 16, color: kAccent),
            SizedBox(width: 4),
            Text(
              label ?? "Back",
              style: TextStyle(color: kAccent, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
