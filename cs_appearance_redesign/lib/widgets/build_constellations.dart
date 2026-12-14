import 'package:material_ui/material_ui.dart';

import 'theme_tile.dart';

const _wallpapers = [
  ('assets/images/light-1.png', 'assets/images/dark-1.png'),
  ('assets/images/2.png', 'assets/images/2.png'),
  ('assets/images/light-3.png', 'assets/images/dark-3.png'),
  ('assets/images/light-4.png', 'assets/images/dark-4.png'),
  ('assets/images/light-5.png', 'assets/images/dark-5.png'),
  ('assets/images/light-6.png', 'assets/images/dark-6.png'),
  ('assets/images/light-7.png', 'assets/images/dark-7.png'),
  ('assets/images/light-8.png', 'assets/images/dark-8.png'),
  ('assets/images/light-9.png', 'assets/images/dark-9.png'),
];

const _darkColors = [
  // bar, line, button color
  (0xFF1b1b1b, 0xFFe7e7e7, 0xFF63d0df),
  (0xFF1e182b, 0xFFf6e7e6, 0xFF75ff89),
  (0xFF121a00, 0xFFede49b, 0xFFddb02e),
  (0xFF4a3e47, 0xFFdadada, 0xFFf2bee4),
  (0xFF0C1A1F, 0xFFE5EFF1, 0xFF63D0DF),
  (0xFF333333, 0xFFc7c7c7, 0xFF3479a1),
  (0xFF333333, 0xFFc7c7c7, 0xFF626f47),
  (0xFF333333, 0xFFc7c7c7, 0xFFbc5d3d),
  (0xFF1c1c1c, 0xFFebebeb, 0xFFa13434),
];

const _lightColors = [
  // bar, line, button color
  (0xFFd7d7d7, 0xFF121212, 0xFF2e496d),
  (0xFFcbc5b5, 0xFF231c16, 0xFF014e6c),
  (0xFFdddccd, 0xFF141414, 0xFF584900),
  (0xFFe7ced5, 0xFF180c09, 0xFF523c69),
  (0xFFF1F7F8, 0xFFDCE9EC, 0xFFf4733b),
  (0xFFd7d7d7, 0xFF121212, 0xFF3479a1),
  (0xFFd7d7d7, 0xFF090909, 0xFF626f47),
  (0xFFd7d7d7, 0xFF090909, 0xFFbc5d3d),
  (0xFFd7d7d7, 0xFF090909, 0xFFa13434),
];

const _radiusValues = [
  20, // 1
  4, // 2
  4, // 3
  0, // 4
  4, // 5
  4, // 6
  0, // 7
  4, // 8
  20 // 9
];

class BuildConstellations extends StatelessWidget {
  const BuildConstellations({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      itemCount: _radiusValues.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 217 / 150,
      ),
      itemBuilder: (context, index) {
        final (light, dark) = _wallpapers[index];
        final (barDarkColor, lineDarkColor, buttonDarkColor) =
            _darkColors[index];
        final (barLightColor, lineLightColor, buttonLightColor) =
            _lightColors[index];

        return ThemeTile(
          isSelected: index == 4,
          borderRadius: _radiusValues[index].toDouble(),
          lightWallpaper: AssetImage(light),
          darkWallpaper: AssetImage(dark),
          barDarkColor: Color(barDarkColor),
          lineDarkColor: Color(lineDarkColor),
          buttonDarkColor: Color(buttonDarkColor),
          lineLightColor: Color(lineLightColor),
          buttonLightColor: Color(buttonLightColor),
          barLightColor: Color(barLightColor),
        );
      },
    );
  }
}
