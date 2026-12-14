import 'package:material_ui/material_ui.dart';

import './appearance_page.dart';
import './customize_theme_page.dart';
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
          CompTitleBar(fileMenuEntries: [], navbarVisible: true),
          Expanded(
            child: Row(
              children: [
                // Navbar
                CompNavBar(),

                // Canvas
                // AppearancePage()
                CustomizeThemePage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
