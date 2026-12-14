import 'package:material_ui/material_ui.dart';

import 'pages/main_view.dart';

void main() => runApp(AppearanceRedesign());

class AppearanceRedesign extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Adwaita Sans'),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Adwaita Sans',
      ),
      themeMode: ThemeMode.system,
      home: MainView(),
    );
  }
}
