import 'package:flutter/widgets.dart';

import '../constants.dart';
import 'comp_draw_svg.dart';

class CompSuggestiveBtn extends StatelessWidget {
  const CompSuggestiveBtn({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: TextStyle(color: kAccent)),
        SizedBox(width: 8),
        Padding(
          padding: EdgeInsetsGeometry.only(top: 2),
          child: CompDrawSvg(iconName: "go-next", color: kAccent),
        ),
      ],
    );
  }
}
