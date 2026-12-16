import 'package:material_ui/material_ui.dart';

import 'pages/main_view.dart';

void main() => runApp(FilesShowDrivesRedesign());

class FilesShowDrivesRedesign extends StatelessWidget {
  const FilesShowDrivesRedesign({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Adwaita Sans',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
        fontFamily: 'Adwaita Sans',
      ),
      themeMode: ThemeMode.system,
      home: const MainView(),
    );
  }
}

// class FilesShowDrivesRedesign extends StatelessWidget {
//   const new({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(fontFamily: 'Adwaita Sans'),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         fontFamily: 'Adwaita Sans',
//       ),
//       themeMode: ThemeMode.system,
//       home: MainView(),
//     );
//   }
// }
