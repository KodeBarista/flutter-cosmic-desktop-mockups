import 'package:material_ui/material_ui.dart';

import '../comp/comp_divider.dart';
import '../comp/comp_button.dart';
import '../sections/theme_mode_section.dart';
import '../comp/comp_radio.dart';
import '../comp/comp_suggestive_btn.dart';
import '../comp/comp_draw_svg.dart';
import '../comp/comp_spinner.dart';
import '../sections/frosted_glass_section.dart';
import '../comp/comp_parent_tile.dart';
import '../comp/comp_text.dart';
import '../comp/comp_switch.dart';
import '../comp/comp_tile.dart';
import '../comp/comp_tile_container.dart';
import '../comp/comp_back_row.dart';
import '../widgets/build_constellations.dart';

class AppearancePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 38),
        child: ListView(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CompBackRow(label: "Desktop"),
            CompText(label: "Appearance"),
            const SizedBox(height: 18),
            // Theme mode selection
            ThemeModeSection(),
            SizedBox(height: 20),

            // Constellations
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.ideographic,
              children: [
                CompText(label: "Constellations", size: 20),
                Spacer(),
                CompButton(label: "Reset to default"),
                SizedBox(width: 12),
                CompButton(label: "Import theme"),
              ],
            ),
            SizedBox(height: 12),
            CompDivider(),
            SizedBox(height: 8),
            Row(
              children: [
                Text("Ocean Mist"),
                SizedBox(width: 50),
                CompDrawSvg(iconName: "edit-delete"),
                SizedBox(width: 20),
                CompSuggestiveBtn(label: "Edit"),
              ],
            ),
            SizedBox(height: 8),
            CompDivider(),
            SizedBox(height: 12),

            BuildConstellations(),
            SizedBox(height: 20),

            // Interface density
            CompText(label: "Interface density", size: 14),
            CompTileContainer(
              children: [
                CompTile(
                  leading: Row(
                    spacing: 10,
                    children: [CompRadio(), Text("Compact")],
                  ),
                ),
                CompTile(
                  leading: Row(
                    spacing: 10,
                    children: [CompRadio(isActive: true), Text("Comfortable")],
                  ),
                ),
                CompTile(
                  leading: Row(
                    spacing: 10,
                    children: [CompRadio(), Text("Spacious")],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Frosted glass
            FrostedGlassSection(),

            // Window management
            CompText(label: "Window management", size: 14),
            CompTileContainer(
              children: [
                CompTile(
                  leading: Text("Active window hint size"),
                  trailing: CompSpinner(value: 3),
                ),
                CompTile(
                  leading: Text("Gap around tiled windows"),
                  trailing: CompSpinner(value: 8),
                ),
                CompTile(
                  leading: Text("Window shadow and corners"),
                  trailing: CompDrawSvg(iconName: "go-next"),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Toolkit theming
            CompText(label: "Toolkit theming", size: 14),
            CompParentTile(
              child: CompTile(
                dynamicSize: true,
                leading: Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text("Apply current theme to GNOME apps"),
                      Text(
                        "Not all toolkits support auto-switching. Non-COSMIC apps may need to be restarted after a theme change",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                trailing: CompSwitch(value: true),
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
