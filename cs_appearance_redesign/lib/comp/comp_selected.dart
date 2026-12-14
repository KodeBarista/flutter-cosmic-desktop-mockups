import 'package:flutter/widgets.dart';

import '../constants.dart';
import 'comp_draw_svg.dart';

class CompSelected extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 2,
      bottom: 2,
      child: Container(
        decoration: BoxDecoration(
          color: kBgColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(8),
            bottomLeft: Radius.circular(8),
          ),
        ),
        height: 20,
        width: 24,
        padding: EdgeInsets.all(2),
        child: CompDrawSvg(iconName: "checkbox-checked", color: kAccent),
      ),
    );
  }
}
