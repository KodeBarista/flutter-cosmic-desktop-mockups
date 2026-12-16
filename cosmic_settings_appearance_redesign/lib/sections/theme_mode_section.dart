import 'package:flutter/widgets.dart';

import '../comp/comp_draw_svg.dart';
import '../comp/comp_switch.dart';
import '../comp/comp_tile.dart';
import '../comp/comp_tile_container.dart';
import '../constants.dart';

class ThemeModeSection extends StatelessWidget {
  const ThemeModeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CompTileContainer(
      children: [
        // Auto theme mode
        CompTile(
          dynamicSize: true,
          leading: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Automatically switch between light and dark modes"),
              Text(
                "Switches to light mode at next sunset",
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
          trailing: CompSwitch(value: true),
        ),
        // Current theme mode
        CompTile(
          leading: Text("Mode"),
          trailing: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                  color: Color(0xFF273439),
                ),
                padding: EdgeInsets.symmetric(horizontal: 48, vertical: 6),
                child: Row(
                  spacing: 8,
                  children: [
                    CompDrawSvg(iconName: "checkbox-checked", color: kAccent),
                    Text("Dark", style: TextStyle(color: kAccent)),
                  ],
                ),
              ),
              SizedBox(width: 48),
              Text("Light"),
              SizedBox(width: 48),
            ],
          ),
        ),
      ],
    );
  }
}
