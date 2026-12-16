import 'package:material_ui/material_ui.dart';

import '../comp/comp_switch.dart';
import '../comp/comp_text.dart';
import '../comp/comp_tile.dart';
import '../comp/comp_tile_container.dart';
import '../widgets/frosted_glass_row.dart';

class FrostedGlassSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompText(label: "Frosted glass", size: 14),
        CompTileContainer(
          children: [
            FrostedGlassRow(),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text("Panels"),
                  Text(
                    "Applies frosted glass to panel & dock",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompSwitch(value: false),
            ),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text("Applets"),
                  Text(
                    "Applies frosted glass to applet menus on panel and dock",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompSwitch(value: false),
            ),
            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text("System interface"),
                  Text(
                    "Applies frosted glass to Launcher, application library, workspace overview, on-screen controls",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompSwitch(value: false),
            ),

            CompTile(
              dynamicSize: true,
              leading: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text("Windows"),
                  Text(
                    "Applies frosted glass to windows and dialogs",
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              trailing: CompSwitch(value: false),
            ),
          ],
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
