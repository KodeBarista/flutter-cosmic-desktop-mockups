import 'dart:math' as math;

import 'package:cs_appearance_redesign/comp/comp_selected.dart';
import 'package:cs_appearance_redesign/constants.dart';
import 'package:material_ui/material_ui.dart';

class StyleCard extends StatelessWidget {
  const StyleCard({
    super.key,
    required this.label,
    this.borderRadius = 0,
    this.windowColor = const Color(0xFF334045),
    this.fieldColor = const Color(0xFF707577),
    this.lineColor = const Color(0xFF5A6063),
    this.secondaryPillColor = const Color(0xFF707577),
    this.primaryPillColor = const Color(0xFFADB0B1),
    this.iconColor = Colors.white,
  });

  final String label;
  final double borderRadius;
  final Color windowColor;
  final Color fieldColor;
  final Color lineColor;
  final Color secondaryPillColor;
  final Color primaryPillColor;
  final Color iconColor;

  /// Radius every child shape inherits, clamped to half its height.
  BorderRadius _r(double height) =>
      BorderRadius.circular(math.min(borderRadius, height / 2));

  Widget _shape(double height, Color color, {Widget? child}) => Container(
    height: height,
    decoration: BoxDecoration(color: color, borderRadius: _r(height)),
    child: child,
  );

  Widget _pill(Color color) => SizedBox(width: 48, child: _shape(20, color));

  @override
  Widget build(BuildContext context) {
    final isActive = borderRadius == 4;

    return SizedBox(
      width: 191,
      // height: 120,
      child: Column(
        children: [
          Stack(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: windowColor,
                  borderRadius: kBorderRadius,
                  border: isActive ? Border.all(color: kAccent, width: 2) : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _shape(
                        20,
                        fieldColor,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Icon(
                              Icons.search,
                              size: 14,
                              color: iconColor,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Line 1: 102 of 159 px
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: 102 / 159,
                          child: _shape(8, lineColor),
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Line 2: full width
                      _shape(8, lineColor),
                      const SizedBox(height: 8),
                      // Pills: 48 x 20, 8px gap, right aligned
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _pill(secondaryPillColor),
                          const SizedBox(width: 8),
                          _pill(primaryPillColor),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (isActive) CompSelected(),
            ],
          ),
          SizedBox(height: 10),
          Text(label),
        ],
      ),
    );
  }
}
