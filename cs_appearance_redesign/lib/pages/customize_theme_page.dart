import 'package:material_ui/material_ui.dart';

import '../comp/comp_suggestive_btn.dart';
import '../comp/comp_tab.dart';
import '../sections/accent_color_section.dart';
import '../sections/fonts_icons_section.dart';
import '../sections/style_section.dart';
import '../comp/comp_button.dart';
import '../comp/comp_draw_svg.dart';
import '../comp/comp_parent_tile.dart';
import '../comp/comp_text.dart';
import '../comp/comp_back_row.dart';

class CustomizeThemePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 38),
        child: ListView(
          children: [
            CompBackRow(label: "Appearance"),
            Row(
              spacing: 12,
              children: [
                CompText(label: "Customize theme"),
                Spacer(),
                CompButton(label: "Reset to default"),
                CompButton(label: "Export"),
                CompButton(label: "Save as..."),
              ],
            ),
            const SizedBox(height: 18),

            CompTabBar(items: [Text("Dark"), Text("Light")], selectedIndex: 0),
            SizedBox(height: 20),

            // Wallpaper section
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.ideographic,
              children: [
                CompText(label: "Wallpaper", size: 14),
                SizedBox(width: 24),
                CompSuggestiveBtn(label: "Change wallpaper"),
              ],
            ),
            CompParentTile(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 8),
              child: ClipRRect(
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.asset(height: 160, "assets/images/dark-5.png"),
              ),
            ),
            SizedBox(height: 20),

            // Accent color section
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.ideographic,
              spacing: 12,
              children: [
                CompText(label: "Starlit night", size: 18),
                Padding(
                  padding: EdgeInsetsGeometry.only(top: 5),
                  child: CompDrawSvg(iconName: "edit"),
                ),
                Spacer(),
                CompButton(label: "Import"),
                CompButton(label: "Export"),
              ],
            ),
            SizedBox(height: 12),

            AccentColorSection(),
            SizedBox(height: 20),

            // Style
            StyleSection(),
            SizedBox(height: 20),

            // Font and icons
            FontsIconsSection(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
