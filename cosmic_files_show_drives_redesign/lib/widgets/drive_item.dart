import 'package:material_ui/material_ui.dart';

import '../comp/comp_draw_svg.dart';
import '../constants.dart';

class DriveItem extends StatelessWidget {
  const DriveItem({
    super.key,
    this.icon = "drive-harddisk-system",
    required this.label,
    required this.path,
    this.type,
    required this.sizeLabel,
    required this.freeLabel,
    required this.percent,
    this.cannotUnmount = false,
  });

  final String icon;
  final String label;
  final String path;
  final String? type;
  final String sizeLabel;
  final String freeLabel;
  final double percent;
  final bool cannotUnmount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CompDrawSvg(iconName: icon, size: 30),
          SizedBox(width: 12),
          SizedBox(
            width: 160,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(path, style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(sizeLabel, style: TextStyle(color: Colors.white)),
                    Text(freeLabel, style: TextStyle(color: Colors.white),)
                  ],
                ),
                SizedBox(height: 6),
                LinearProgressIndicator(
                  minHeight: 4,
                  color: kAccent,
                  value: percent / 100,
                ),
              ],
            ),
          ),
          SizedBox(width: 40),
          CompDrawSvg(
            iconName: "media-eject",
            color: cannotUnmount ? Colors.grey.shade800 : null,
          ),
          SizedBox(width: 20),
        ],
      ),
    );
  }
}
