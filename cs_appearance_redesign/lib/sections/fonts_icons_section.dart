import 'package:flutter/widgets.dart';

import '../comp/comp_draw_svg.dart';
import '../comp/comp_text.dart';
import '../comp/comp_tile.dart';
import '../comp/comp_tile_container.dart';

class FontsIconsSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompText(label: "Fonts and icons", size: 14),
        CompTileContainer(
          children: [
            CompTile(
              leading: Text("System font"),
              trailing: Row(
                spacing: 16,
                children: [
                  Text("Adwaita Sans"),
                  CompDrawSvg(iconName: "go-next"),
                ],
              ),
            ),
            CompTile(
              leading: Text("Monospace font"),
              trailing: Row(
                spacing: 16,
                children: [
                  Text("Jetbrains Mono"),
                  CompDrawSvg(iconName: "go-next"),
                ],
              ),
            ),
            CompTile(
              leading: Text("Icons theme"),
              trailing: CompDrawSvg(iconName: "go-next"),
            ),
          ],
        ),
      ],
    );
  }
}
