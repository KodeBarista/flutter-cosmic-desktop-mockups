import 'package:material_ui/material_ui.dart';

import '../comp/comp_draw_svg.dart';
import '../constants.dart';
import '../helpers/diagnol_clipper.dart';

class ThemeTile extends StatelessWidget {
  const ThemeTile({
    super.key,
    this.lightWallpaper,
    this.darkWallpaper,
    this.isSelected = false,
    this.borderRadius = 14,
    this.aspectRatio = 217 / 150,
    required this.lineDarkColor,
    required this.buttonDarkColor,
    required this.barDarkColor,
    required this.lineLightColor,
    required this.buttonLightColor,
    required this.barLightColor,
  });

  final bool isSelected;

  final ImageProvider? lightWallpaper;
  final ImageProvider? darkWallpaper;

  final Color lineDarkColor;
  final Color buttonDarkColor;
  final Color barDarkColor;

  final Color lineLightColor;
  final Color buttonLightColor;
  final Color barLightColor;

  final double borderRadius;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: Container(
        decoration: isSelected
            ? BoxDecoration(
                border: Border.all(color: kAccent),
                borderRadius: BorderRadius.circular(8),
              )
            : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Light layer (upper)
              ClipPath(
                clipper: const DiagonalClipper(dark: false),
                child: _ThemeLayer(
                  wallpaper: lightWallpaper,
                  wallpaperColor: const Color(0xFFB8CAD6),
                  barColor: barLightColor,
                  lineColor: lineLightColor,
                  buttonColor: buttonLightColor,
                  borderRadius: borderRadius,
                ),
              ),
              // Dark layer (lower)
              ClipPath(
                clipper: const DiagonalClipper(dark: true),
                child: _ThemeLayer(
                  wallpaper: darkWallpaper,
                  wallpaperColor: const Color(0xFF281E3C),
                  barColor: barDarkColor,
                  lineColor: lineDarkColor,
                  buttonColor: buttonDarkColor,
                  borderRadius: borderRadius,
                ),
              ),

              // checkmark
              if (isSelected)
                Positioned(
                  left: 2,
                  bottom: 2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: kCompColor,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    height: 20,
                    width: 24,
                    padding: EdgeInsets.all(2),
                    child: CompDrawSvg(
                      iconName: "checkbox-checked",
                      color: kAccent,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One complete themed preview: wallpaper + bottom bar with lines and a button.
class _ThemeLayer extends StatelessWidget {
  const _ThemeLayer({
    required this.wallpaper,
    required this.wallpaperColor,
    required this.barColor,
    required this.lineColor,
    required this.buttonColor,
    required this.borderRadius,
  });

  final ImageProvider? wallpaper;
  final Color wallpaperColor;
  final Color barColor;
  final Color lineColor;
  final Color buttonColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        final barH = h * 0.30;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Wallpaper
            DecoratedBox(
              decoration: BoxDecoration(
                color: wallpaperColor,
                image: wallpaper == null
                    ? null
                    : DecorationImage(image: wallpaper!, fit: BoxFit.cover),
              ),
            ),
            // Bottom bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: barH,
              child: ColoredBox(
                color: barColor,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w * 0.08),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Line 1: 100% of the available width
                      _line(h, lineColor, borderRadius),
                      SizedBox(height: h * 0.04),

                      // Row 2: lines 2 & 3 (stacked, fill remaining width) + pill
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _line(h, lineColor, borderRadius),
                                SizedBox(height: h * 0.05),
                                _line(h, lineColor, borderRadius),
                              ],
                            ),
                          ),
                          SizedBox(width: w * 0.08),
                          Container(
                            width: w * 0.35,
                            height: h * 0.12,
                            decoration: BoxDecoration(
                              color: buttonColor,
                              borderRadius: BorderRadius.circular(borderRadius),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

Widget _line(double h, Color color, double borderRadius) => Container(
  height: h * 0.02,
  decoration: BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(borderRadius / 4),
  ),
);
