import 'package:material_ui/material_ui.dart';

import '../comp/comp_draw_svg.dart';
import '../comp/comp_selected.dart';
import '../constants.dart';
import '../comp/comp_colorbox.dart';
import '../comp/comp_suggestive_btn.dart';
import '../comp/comp_switch.dart';
import '../comp/comp_tile.dart';
import '../comp/comp_tile_container.dart';

const _colors = <Color>[
  Color(0xFF63D0DF), // cyan
  Color(0xFFA1C0EB), // blue
  Color(0xFFE79CFE), // purple
  Color(0xFFFF9CB1), // pink
  Color(0xFFFDA1A0), // salmon
  Color(0xFFFFAD00), // orange
  Color(0xFFF7E062), // yellow
  Color(0xFF92CF9C), // green
  Color(0xFFCABAB4), // taupe
];

class AccentColorSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final size = 45.0;

    return Column(
      children: [
        CompTileContainer(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(24, 8, 0, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Accent color"),
                  SizedBox(height: 8),
                  SizedBox(
                    height: size,
                    child: Row(
                      children: [
                        ListView.separated(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: _colors.length,
                          itemBuilder: (context, index) => Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: kBorderRadius,
                                  color: _colors[index],
                                ),
                                height: size,
                                width: size,
                              ),
                              if (index == 0) CompSelected(),
                            ],
                          ),
                          separatorBuilder: (_, _) => SizedBox(width: 12),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white70),
                            color: Color(0xFF404B4F),
                          ),
                          height: size,
                          width: size,
                          margin: EdgeInsets.only(left: 12),
                          padding: EdgeInsets.all(10),
                          child: CompDrawSvg(iconName: "list-add", size: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            CompTile(
              leading: Text("Window background"),
              trailing: CompColorbox(color: Colors.black),
            ),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Container background"),
                  Text(
                    "Used for navigation sidebar, side drawer, dialogs and similar widgets",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompSuggestiveBtn(label: "Auto"),
            ),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Interface text tine"),
                  Text(
                    "Used to derive interface text colors that have sufficient contrast on various surfaces",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompColorbox(color: Colors.white70),
            ),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Control component color"),
                  Text(
                    "Used for backgrounds of standard button, search inputs, text inputs, and similar components",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompColorbox(color: Colors.grey),
            ),
            CompTile(
              leading: Text("Use theme accent color as active window hint"),
              trailing: CompSwitch(value: true),
            ),
          ],
        ),
      ],
    );
  }
}
