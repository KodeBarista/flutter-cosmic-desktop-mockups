import 'package:material_ui/material_ui.dart';

import 'comp_draw_svg.dart';
import '../constants.dart';

class CompTitleBar extends StatelessWidget {
  const CompTitleBar({
    super.key,
    required this.fileMenuEntries,
    required this.navbarVisible,
  });

  final List<String> fileMenuEntries;
  final bool navbarVisible;

  @override
  Widget build(BuildContext context) {
    final navbarIcon = navbarVisible ? "navbar-open" : "navbar-close";

    return Container(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        // spacing: 24,
        children: [
          CompDrawSvg(iconName: navbarIcon, color: kAccent),
          SizedBox(width: 28),
          ...fileMenuEntries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(right: 28.0),
              child: Text(entry, style: TextStyle(color: kAccent)),
            ),
          ),
          Spacer(),
          Row(
            spacing: 24,
            children: [
              CompDrawSvg(iconName: "system-search", color: kAccent),
              CompDrawSvg(iconName: "window-minimize", color: kAccent),
              CompDrawSvg(iconName: "window-maximize", color: kAccent),
              CompDrawSvg(iconName: "window-close", color: kAccent),
            ],
          ),
        ],
      ),
    );
  }
}
