import 'package:cf_show_drives_redesign/comp/comp_divider.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../comp/comp_draw_svg.dart';

class CompNavBar extends StatelessWidget {
  const CompNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: kCompColor,
      ),
      height: double.infinity,
      width: 285,
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      margin: EdgeInsets.only(left: 8, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 8,
        children: [
          _NavBarItem(iconName: "docuement-open-recent", label: "Recents"),
          _NavBarItem(iconName: "go-home", label: "Home"),
          _NavBarItem(iconName: "user-desktop", label: "Desktop"),
          _NavBarItem(iconName: "folder-documents", label: "Documents"),
          _NavBarItem(iconName: "folder-download", label: "Downloads"),
          _NavBarItem(iconName: "folder-music", label: "Music"),
          _NavBarItem(iconName: "folder-pictures", label: "Pictures"),
          _NavBarItem(iconName: "folder-videos", label: "Videos"),
          _NavbarDivider(),
          _NavBarItem(iconName: "user-trash-full", label: "Trash"),
          _NavbarDivider(),
          _NavBarItem(
            iconName: "network-workspace",
            label: "Other locations",
            isActive: true,
          ),
          _NavbarDivider(),
          _NavBarItem(
            iconName: "drive-harddisk-system",
            label: "Data",
            trailingIconName: "media-eject-symbolic",
            value: 38.6,
          ),
          _NavBarItem(
            iconName: "drive-harddisk-system",
            label: "Media",
            trailingIconName: "media-eject-symbolic",
            value: 60,
          ),
          _NavbarDivider(),

          _NavBarItem(
            iconName: "audio-card-usb",
            label: "Ventoy",
            trailingIconName: "media-eject-symbolic",
            value: 73,
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    this.isActive = false,
    required this.label,
    required this.iconName,
    this.trailingIconName,
    this.value,
  });

  final bool isActive;
  final String label;
  final String iconName;
  final String? trailingIconName;
  final double? value;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF283337) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          CompDrawSvg(iconName: iconName, color: isActive ? kAccent : null),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isActive ? kAccent : Colors.white,
                  fontWeight: isActive ? FontWeight.w500 : null,
                ),
              ),
              if (value != null) ...[
                SizedBox(height: 3),
                SizedBox(
                  width: 170,
                  child: LinearProgressIndicator(
                    minHeight: 2,
                    color: kAccent,
                    value: value! / 100,
                  ),
                ),
              ],
            ],
          ),
          if (trailingIconName != null) ...[
            Spacer(),
            CompDrawSvg(iconName: "media-eject"),
          ],
        ],
      ),
    );
  }
}

class _NavbarDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: CompDivider(),
    );
  }
}
