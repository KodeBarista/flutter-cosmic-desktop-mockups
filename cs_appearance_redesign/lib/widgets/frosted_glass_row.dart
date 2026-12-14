import 'dart:ui' as ui;

import 'package:cs_appearance_redesign/comp/comp_draw_svg.dart';
import 'package:cs_appearance_redesign/comp/comp_selected.dart';
import 'package:cs_appearance_redesign/constants.dart';
import 'package:material_ui/material_ui.dart';

// Every number below was measured from the 629x145 screenshot.
// Layout: 1px rule + 8 pad + 100 tile + 8 gap + 20 label + 8 pad = 145px.

enum GlassPreset { frosty, glassy, custom }

const _rule = Color(0xFF0C1A1F);
const _accent = Color(0xFF63D0DF);
const _tileH = 100.0;
const _tileRadius = 7.5;
const _winW = 144.0;
const _winInset =
    7.5; // left window from left edge, right window from right edge

class FrostedGlassRow extends StatelessWidget {
  const FrostedGlassRow({super.key});

  static const _labels = {
    GlassPreset.frosty: 'Frosty',
    GlassPreset.glassy: 'Glassy',
    GlassPreset.custom: 'Custom',
  };

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      border: Border(top: BorderSide(color: _rule, width: 1)),
    ),
    padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
    child: Row(
      children: [
        for (final p in GlassPreset.values) ...[
          if (p != GlassPreset.frosty) const SizedBox(width: 14),
          Expanded(
            child: _GlassTile(preset: p, label: _labels[p]!),
          ),
        ],
      ],
    ),
  );
}

class _GlassTile extends StatelessWidget {
  final GlassPreset preset;
  final String label;

  const _GlassTile({required this.preset, required this.label});

  Widget _body() {
    switch (preset) {
      case GlassPreset.frosty:
        return const _Preview(_Look.frosty);
      case GlassPreset.glassy:
        return const _Preview(_Look.glassy);
      case GlassPreset.custom:
        return Stack(
          fit: StackFit.expand,
          children: [
            const _Preview(_Look.glassy),
            ClipPath(
              clipper: _UpperLeftTriangle(),
              child: const _Preview(_Look.frosty),
            ),
            const _SliderOverlay(),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    child: Column(
      children: [
        SizedBox(
          height: _tileH,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_tileRadius),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _body(),
                if (preset == GlassPreset.frosty) ...[
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(_tileRadius),
                        border: Border.all(color: _accent, width: 2),
                      ),
                    ),
                  ),
                  CompSelected()
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 20,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              height: 20 / 14,
              color: Colors.white,
            ),
          ),
        ),
      ],
    ),
  );
}

// ---------------------------------------------------------------------------
// Preview (gradient + two windows)
// ---------------------------------------------------------------------------

class _Look {
  final Color rightWin, leftWin, bar, pill1, pill2;
  const _Look(this.rightWin, this.leftWin, this.bar, this.pill1, this.pill2);

  static const frosty = _Look(
    Color.fromRGBO(64, 65, 82, 0.90),
    Color.fromRGBO(25, 39, 42, 0.65),
    Color.fromRGBO(150, 145, 152, 0.30),
    Color(0xFF77767B),
    Color(0xFFA1A0A4),
  );
  static const glassy = _Look(
    Color.fromRGBO(66, 64, 81, 0.35),
    Color.fromRGBO(25, 39, 42, 0.27),
    Color.fromRGBO(100, 103, 113, 0.30),
    Color(0xFF767887),
    Color(0xFF9C98A3),
  );
}

class _Preview extends StatelessWidget {
  final _Look look;
  const _Preview(this.look);

  Widget _box(Color c, double r) => DecoratedBox(
    decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(r)),
  );

  Widget _pill(double left, Color c) => Positioned(
    left: left,
    top: 44,
    width: 48,
    height: 20,
    child: _box(c, 10),
  );

  Widget _bar(double top) => Positioned(
    left: 10,
    top: top,
    width: 124,
    height: 8,
    child: _box(look.bar, 4),
  );

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      const CustomPaint(painter: _GradientPainter()),
      // 1. right (back) window body
      Positioned(
        right: _winInset,
        top: 8,
        width: _winW,
        height: 72,
        child: _box(look.rightWin, 4),
      ),
      // 2. left (front) window body, drawn over the right one
      Positioned(
        left: _winInset,
        top: 28,
        width: _winW,
        height: 64,
        child: _box(look.leftWin, 4),
      ),
      // 3. right window content (bars + pills) on top of both
      Positioned(
        right: _winInset,
        top: 8,
        width: _winW,
        height: 72,
        child: Stack(
          children: [
            _bar(8),
            _bar(24),
            _pill(31, look.pill1),
            _pill(87, look.pill2),
          ],
        ),
      ),
    ],
  );
}

/// Measured multi-stop gradient. Direction is ~26.6 deg above horizontal
/// (unit vector 0.894, -0.447); stops are positions t along that vector
/// measured in px from the tile's top-left corner.
class _GradientPainter extends CustomPainter {
  const _GradientPainter();

  static const _t0 = -12.0, _t1 = 145.0;
  static const _stops = <(double, int)>[
    (-12.0, 0xFF3EB0BE),
    (0.4, 0xFF4EA9BC),
    (16.5, 0xFF679DB9),
    (32.6, 0xFF8290B5),
    (48.7, 0xFF9886B2),
    (65.0, 0xFFA082B1),
    (81.0, 0xFF9D85B4),
    (97.0, 0xFF968DBA),
    (113.0, 0xFF8D95C0),
    (129.0, 0xFF869EC7),
    (145.0, 0xFF82A1CA),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    const dx = 0.8944, dy = -0.4472;
    final shader = ui.Gradient.linear(
      Offset(_t0 * dx, _t0 * dy),
      Offset(_t1 * dx, _t1 * dy),
      [for (final s in _stops) Color(s.$2)],
      [for (final s in _stops) (s.$1 - _t0) / (_t1 - _t0)],
    );
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// Region above the line from bottom-left (0,h) to top-right (w,0).
class _UpperLeftTriangle extends CustomClipper<Path> {
  @override
  Path getClip(Size s) => Path()
    ..moveTo(0, 0)
    ..lineTo(s.width, 0)
    ..lineTo(0, s.height)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}

class _SliderOverlay extends StatelessWidget {
  const _SliderOverlay();

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned(
        left: 8,
        right: 8,
        top: 64,
        height: 8,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Stack(
            children: const [
              Positioned.fill(
                child: ColoredBox(color: Color.fromRGBO(25, 39, 42, 0.72)),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 114,
                child: ColoredBox(color: Color(0xFFC5C3CF)),
              ),
            ],
          ),
        ),
      ),
      Positioned(
        left: 114,
        top: 60,
        width: 16,
        height: 16,
        child: const DecoratedBox(
          decoration: BoxDecoration(
            color: Color(0xFFC7C7D5),
            shape: BoxShape.circle,
          ),
        ),
      ),
    ],
  );
}
