import 'package:material_ui/material_ui.dart';

import '../comp/comp_button.dart';
import '../comp/comp_draw_svg.dart';
import '../comp/comp_parent_tile.dart';
import '../comp/comp_tile.dart';
import '../widgets/drive_item.dart';
import '../widgets/header.dart';
import '../comp/comp_navbar.dart';
import '../comp/comp_title_bar.dart';
import '../constants.dart';

class MainView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: Column(
        children: [
          CompTitleBar(fileMenuEntries: ["File", "Edit", "View", "Sort"], navbarVisible: true),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Navbar
                CompNavBar(),

                // Canvas
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Breadcrumbs
                      SizedBox(height: 12),
                      Row(
                        children: [
                          SizedBox(width: 20),
                          CompDrawSvg(iconName: "go-previous"),
                          SizedBox(width: 16),
                          CompDrawSvg(
                            iconName: "go-next",
                            color: Color(0xFF808586),
                          ),
                          SizedBox(width: 30),
                          Text(
                            "Other locations",
                            style: TextStyle(
                              color: kAccent,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 12, 18, 0),
                        child: Divider(height: 0, thickness: 1, color: kAccent),
                      ),

                      // On this device
                      Header(label: "On this device"),
                      DriveItem(
                        label: "Filesystem",
                        path: "/ • Btrfs",
                        sizeLabel: "135.8 GB / 256 GB  (51.3%)",
                        freeLabel: "120.2 GB free",
                        percent: 51.3,
                        cannotUnmount: true,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(20, 4, 20, 0),
                        child: Divider(height: 0, color: Color(0xFF344349)),
                      ),
                      DriveItem(
                        label: "Data",
                        path: "/mnt/Data • ext4",
                        sizeLabel: "386.3 GB / 1 TB  (38.6%)",
                        freeLabel: "613.7 GB free",
                        percent: 38.6,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(20, 4, 20, 0),
                        child: Divider(height: 0, color: Color(0xFF344349)),
                      ),
                      DriveItem(
                        label: "Backup",
                        path: "/mnt/Backup • ext4",
                        sizeLabel: "215.4 GB / 512 GB  (42.2%)",
                        freeLabel: "296.6 GB free",
                        percent: 42.2,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(20, 4, 20, 0),
                        child: Divider(height: 0, color: Color(0xFF344349)),
                      ),
                      DriveItem(
                        label: "Media",
                        path: "/mnt/Media • ext4",
                        sizeLabel: "1.2 TB / 2 TB  (60%)",
                        freeLabel: "800 GB free",
                        percent: 60,
                      ),
                      SizedBox(height: 12),

                      // Network locations
                      Header(label: "Network locations"),
                      DriveItem(
                        icon: "drive-multidisk",
                        label: "Home server",
                        path: "smb://nas.local",
                        sizeLabel: "2.8 TB / 4 TB  (70.1%)",
                        freeLabel: "1.2 TB free",
                        percent: 70.1,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.fromLTRB(20, 4, 20, 0),
                        child: Divider(height: 0, color: Color(0xFF344349)),
                      ),
                      DriveItem(
                        icon: "video-display",
                        label: "Media server",
                        path: "sftp://media.local",
                        sizeLabel: "1.1 TB / 2 TB  (55%)",
                        freeLabel: "900 GB free",
                        percent: 55,
                      ),

                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child: CompParentTile(
                          child: CompTile(
                            trailing: CompButton(label: "Add network drive"),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
