import 'package:material_ui/material_ui.dart';

import '../comp/comp_text.dart';
import '../comp/comp_tile_container.dart';
import '../widgets/shape_builder.dart';

class StyleSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CompText(label: "Style", size: 14),
        CompTileContainer(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  StyleCard(label: "Round", borderRadius: 20),
                  StyleCard(label: "Slightly round", borderRadius: 4),
                  StyleCard(label: "Square", borderRadius: 0),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
