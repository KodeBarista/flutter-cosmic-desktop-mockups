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
          _NavBarItem(
            iconName: "network-wireless-signal-excellent",
            label: "Network & Wireless",
          ),
          _NavBarItem(iconName: "bluetooth", label: "Bluetooth"),
          _NavBarItem(
            iconName: "desktop-accessibility",
            label: "Accessibility",
          ),
          _NavBarItem(isActive: true, iconName: "desktop", label: "Desktop"),
          _NavBarItem(iconName: "desktop-display", label: "Display"),
          _NavBarItem(iconName: "sound", label: "Sound"),
          _NavBarItem(iconName: "power-and-battery", label: "Power & battery"),
          _NavBarItem(iconName: "input-devices", label: "Input devices"),
          _NavBarItem(iconName: "applications", label: "Applications"),
          _NavBarItem(iconName: "time-and-language", label: "Time & language"),
          _NavBarItem(
            iconName: "system-and-accounts",
            label: "System & accounts",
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
  });

  final bool isActive;
  final String label;
  final String iconName;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF283337) : null,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        spacing: 10,
        children: [
          CompDrawSvg(iconName: iconName, color: isActive ? kAccent : null),
          Text(
            label,
            style: TextStyle(
              color: isActive ? kAccent : Colors.white,
              fontWeight: isActive ? FontWeight.w500 : null,
            ),
          ),
        ],
      ),
    );
  }
}
