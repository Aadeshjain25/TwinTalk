import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppBackground extends StatefulWidget {
  const AppBackground({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  State<AppBackground> createState() => _AppBackgroundState();
}

class _AppBackgroundState extends State<AppBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const backgroundTop = Color(0xFFFFF1F6);
    const backgroundBottom = Color(0xFFFFEAF1);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [backgroundTop, backgroundBottom],
            ),
          ),
          child: CustomPaint(
            painter: _ScribblesPainter(progress: _controller.value),
            child: Padding(
              padding: widget.padding ?? EdgeInsets.zero,
              child: widget.child,
            ),
          ),
        );
      },
    );
  }
}

class _ScribblesPainter extends CustomPainter {
  const _ScribblesPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress;
    final wobble = math.sin(t * math.pi * 2);
    final floaty = math.sin((t + 0.15) * math.pi * 2);
    final floaty2 = math.sin((t + 0.55) * math.pi * 2);
    final spin = t * math.pi * 2;

    final pink = const Color(0xFFFF6B8A);
    final lavender = const Color(0xFFB58BFF);
    final gold = const Color(0xFFFFC46B);
    final mint = const Color(0xFF77E1C8);
    final sky = const Color(0xFF7BD7FF);

    // Pixel background dots like the reference screenshot (subtle + grid-like).
    _drawPixelDots(
      canvas,
      size: size,
      phase: t,
      colors: [pink, lavender, gold, mint, sky],
    );

    final paintSoftPink = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6
      ..strokeCap = StrokeCap.square
      ..color = pink.withOpacity(0.18);

    final paintLavender = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.square
      ..color = lavender.withOpacity(0.18);

    final paintGold = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.square
      ..color = gold.withOpacity(0.16);

    final paintMint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.square
      ..color = mint.withOpacity(0.16);

    final paintSky = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.square
      ..color = sky.withOpacity(0.14);

    // Scribble 1 (top-left)
    final p1 = Path()
      ..moveTo(size.width * 0.06, size.height * 0.12 + wobble * 4)
      ..cubicTo(
        size.width * 0.18,
        size.height * 0.06 + wobble * 6,
        size.width * 0.28,
        size.height * 0.18 + wobble * 6,
        size.width * 0.40,
        size.height * 0.12 + wobble * 4,
      )
      ..cubicTo(
        size.width * 0.52,
        size.height * 0.06 + wobble * 6,
        size.width * 0.58,
        size.height * 0.20 + wobble * 6,
        size.width * 0.66,
        size.height * 0.11 + wobble * 4,
      );
    canvas.drawPath(p1, paintSoftPink);

    // Scribble 2 (right side)
    final sway = math.sin((t + 0.25) * math.pi * 2);
    final p2 = Path()
      ..moveTo(size.width * 0.82, size.height * 0.22)
      ..cubicTo(
        size.width * 0.92,
        size.height * 0.18 + sway * 10,
        size.width * 0.74,
        size.height * 0.36 + sway * 10,
        size.width * 0.92,
        size.height * 0.44,
      )
      ..cubicTo(
        size.width * 0.98,
        size.height * 0.47,
        size.width * 0.86,
        size.height * 0.56 + sway * 8,
        size.width * 0.78,
        size.height * 0.52,
      );
    canvas.drawPath(p2, paintLavender);

    // Scribble 3 (bottom-left)
    final bob = math.sin((t + 0.55) * math.pi * 2);
    final p3 = Path()
      ..moveTo(size.width * 0.08, size.height * 0.78 + bob * 6)
      ..cubicTo(
        size.width * 0.22,
        size.height * 0.70 + bob * 6,
        size.width * 0.26,
        size.height * 0.90 + bob * 6,
        size.width * 0.40,
        size.height * 0.82 + bob * 6,
      )
      ..cubicTo(
        size.width * 0.52,
        size.height * 0.74 + bob * 6,
        size.width * 0.62,
        size.height * 0.92 + bob * 6,
        size.width * 0.70,
        size.height * 0.84 + bob * 6,
      );
    canvas.drawPath(p3, paintGold);

    // Scribble 4 (center-ish ribbon)
    final p4 = Path()
      ..moveTo(size.width * 0.12, size.height * 0.44 + floaty2 * 4)
      ..cubicTo(
        size.width * 0.26,
        size.height * 0.38 + floaty2 * 6,
        size.width * 0.36,
        size.height * 0.52 + floaty2 * 6,
        size.width * 0.50,
        size.height * 0.46 + floaty2 * 4,
      )
      ..cubicTo(
        size.width * 0.62,
        size.height * 0.40 + floaty2 * 6,
        size.width * 0.76,
        size.height * 0.54 + floaty2 * 6,
        size.width * 0.90,
        size.height * 0.48 + floaty2 * 4,
      );
    canvas.drawPath(p4, paintMint);

    // Scribble 5 (playful loop)
    final loop = Path()
      ..moveTo(size.width * 0.62, size.height * 0.36 + wobble * 3)
      ..cubicTo(
        size.width * 0.52,
        size.height * 0.26 + wobble * 5,
        size.width * 0.82,
        size.height * 0.22 + wobble * 5,
        size.width * 0.74,
        size.height * 0.36 + wobble * 3,
      )
      ..cubicTo(
        size.width * 0.66,
        size.height * 0.50 + wobble * 4,
        size.width * 0.92,
        size.height * 0.50 + wobble * 4,
        size.width * 0.86,
        size.height * 0.36 + wobble * 3,
      );
    canvas.drawPath(loop, paintSky);

    // Tiny doodles (hearts + sparkles)
    _drawHeart(
      canvas,
      center: Offset(size.width * 0.16, size.height * 0.28 + wobble * 3),
      size: 10 + (wobble.abs() * 2),
      color: pink.withOpacity(0.20),
    );
    _drawHeart(
      canvas,
      center: Offset(size.width * 0.88, size.height * 0.70 - bob * 3),
      size: 12 + (bob.abs() * 2),
      color: lavender.withOpacity(0.18),
    );
    _drawSparkle(
      canvas,
      center: Offset(size.width * 0.72, size.height * 0.16 + sway * 2),
      radius: 7,
      color: gold.withOpacity(0.18),
    );

    // Extra doodles (cute + subtle)
    _drawSmiley(
      canvas,
      center: Offset(size.width * 0.82, size.height * 0.10 + wobble * 2),
      radius: 12,
      color: const Color(0xFF1F1F1F).withOpacity(0.10),
    );

    _drawDotsTrail(
      canvas,
      start: Offset(size.width * 0.12, size.height * 0.56 + floaty * 6),
      length: size.width * 0.30,
      color: pink.withOpacity(0.16),
      phase: t,
    );

    _drawRibbonBow(
      canvas,
      center: Offset(size.width * 0.20, size.height * 0.18 - sway * 2),
      size: 20 + (wobble.abs() * 2),
      color: lavender.withOpacity(0.18),
      phase: t,
    );

    _drawOrbitStar(
      canvas,
      center: Offset(size.width * 0.86, size.height * 0.86 - bob * 4),
      radius: 16,
      color: gold.withOpacity(0.18),
      phase: t,
    );

    // “pookie” extras (more color + more doodles)
    _drawXoxo(
      canvas,
      center: Offset(size.width * 0.18, size.height * 0.66 - floaty2 * 6),
      rotation: -0.12,
      scale: 1.0 + (wobble.abs() * 0.06),
      color: const Color(0xFFFF5B8A).withOpacity(0.28),
      phase: t,
    );
    _drawXoxo(
      canvas,
      center: Offset(size.width * 0.78, size.height * 0.30 + floaty * 6),
      rotation: 0.18,
      scale: 0.92 + (floaty.abs() * 0.06),
      color: sky.withOpacity(0.24),
      phase: t + 0.2,
    );

    _drawMiniCloud(
      canvas,
      center: Offset(size.width * 0.78, size.height * 0.60 + bob * 5),
      size: 22,
      color: const Color(0xFFFFFFFF).withOpacity(0.30),
      outline: const Color(0xFF1F1F1F).withOpacity(0.08),
      phase: t,
    );
    _drawMiniCloud(
      canvas,
      center: Offset(size.width * 0.30, size.height * 0.10 + wobble * 3),
      size: 18,
      color: const Color(0xFFFFFFFF).withOpacity(0.26),
      outline: const Color(0xFF1F1F1F).withOpacity(0.07),
      phase: t + 0.35,
    );

    _drawKawaiiStar(
      canvas,
      center: Offset(size.width * 0.56, size.height * 0.18 + floaty2 * 4),
      size: 18,
      rotation: spin * 0.15,
      color: gold.withOpacity(0.22),
      face: const Color(0xFF1F1F1F).withOpacity(0.08),
    );
    _drawKawaiiStar(
      canvas,
      center: Offset(size.width * 0.12, size.height * 0.86 - bob * 3),
      size: 16,
      rotation: -spin * 0.12,
      color: mint.withOpacity(0.22),
      face: const Color(0xFF1F1F1F).withOpacity(0.08),
    );

    _drawMiniHeartsBurst(
      canvas,
      center: Offset(size.width * 0.52, size.height * 0.88 - floaty * 3),
      radius: 18,
      colorA: pink.withOpacity(0.20),
      colorB: lavender.withOpacity(0.20),
      phase: t,
    );

    // Even more moving doodles (15+ different types total)
    _drawEnvelope(
      canvas,
      center: Offset(
        size.width * 0.62 + math.sin(spin * 0.7) * 6,
        size.height * 0.74 + math.cos(spin * 0.9) * 5,
      ),
      size: 22,
      fill: const Color(0xFFFFFFFF).withOpacity(0.30),
      stroke: const Color(0xFF1F1F1F).withOpacity(0.09),
      heart: pink.withOpacity(0.26),
      phase: t,
    );

    _drawMusicNote(
      canvas,
      center: Offset(
        size.width * 0.90,
        size.height * 0.22 + math.sin(spin * 1.2) * 8,
      ),
      size: 18,
      color: lavender.withOpacity(0.22),
      phase: t,
    );

    _drawPawPrint(
      canvas,
      center: Offset(
        size.width * 0.08 + math.sin(spin * 0.8) * 4,
        size.height * 0.36 + math.cos(spin * 1.1) * 5,
      ),
      size: 16,
      color: const Color(0xFF1F1F1F).withOpacity(0.10),
      phase: t,
    );

    _drawFlower(
      canvas,
      center: Offset(
        size.width * 0.48 + math.sin(spin * 0.6) * 5,
        size.height * 0.10 + math.cos(spin * 0.7) * 4,
      ),
      size: 16,
      petal: sky.withOpacity(0.20),
      centerColor: gold.withOpacity(0.22),
      phase: t,
    );

    _drawButterfly(
      canvas,
      center: Offset(
        size.width * 0.66 + math.sin(spin * 1.0) * 8,
        size.height * 0.52 + math.cos(spin * 0.9) * 6,
      ),
      size: 18,
      wing: pink.withOpacity(0.18),
      body: const Color(0xFF1F1F1F).withOpacity(0.08),
      phase: t,
    );

    _drawCherry(
      canvas,
      center: Offset(
        size.width * 0.30 + math.sin(spin * 0.95) * 4,
        size.height * 0.82 + math.cos(spin * 0.8) * 3,
      ),
      size: 16,
      red: pink.withOpacity(0.22),
      stem: const Color(0xFF1F1F1F).withOpacity(0.09),
      leaf: mint.withOpacity(0.20),
      phase: t,
    );

    _drawDiamond(
      canvas,
      center: Offset(
        size.width * 0.92 + math.sin(spin * 0.5) * 3,
        size.height * 0.54 + math.cos(spin * 0.6) * 4,
      ),
      size: 16,
      fill: lavender.withOpacity(0.18),
      stroke: const Color(0xFF1F1F1F).withOpacity(0.08),
      phase: t,
    );

    _drawSpeechBubble(
      canvas,
      center: Offset(
        size.width * 0.44 + math.cos(spin * 0.6) * 4,
        size.height * 0.70 + math.sin(spin * 0.7) * 4,
      ),
      size: 22,
      fill: const Color(0xFFFFFFFF).withOpacity(0.26),
      stroke: const Color(0xFF1F1F1F).withOpacity(0.08),
      accent: gold.withOpacity(0.22),
      phase: t,
    );

    _drawShootingStar(
      canvas,
      start: Offset(size.width * 0.10, size.height * 0.22),
      length: size.width * 0.20,
      color: gold.withOpacity(0.20),
      phase: t,
    );

    _drawConfetti(
      canvas,
      area: Rect.fromLTWH(0, 0, size.width, size.height),
      phase: t,
      colors: [
        pink.withOpacity(0.16),
        lavender.withOpacity(0.16),
        mint.withOpacity(0.16),
        sky.withOpacity(0.16),
        gold.withOpacity(0.16),
      ],
    );
  }

  void _drawHeart(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
  }) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = color;

    final w = size;
    final h = size * 0.9;
    final left = Offset(center.dx - w * 0.25, center.dy - h * 0.05);
    final right = Offset(center.dx + w * 0.25, center.dy - h * 0.05);
    final bottom = Offset(center.dx, center.dy + h * 0.35);

    final path = Path()
      ..moveTo(bottom.dx, bottom.dy)
      ..cubicTo(
        center.dx - w * 0.60,
        center.dy + h * 0.10,
        center.dx - w * 0.55,
        center.dy - h * 0.40,
        left.dx,
        left.dy,
      )
      ..cubicTo(
        center.dx - w * 0.05,
        center.dy - h * 0.65,
        center.dx - w * 0.05,
        center.dy - h * 0.15,
        center.dx,
        center.dy - h * 0.02,
      )
      ..cubicTo(
        center.dx + w * 0.05,
        center.dy - h * 0.15,
        center.dx + w * 0.05,
        center.dy - h * 0.65,
        right.dx,
        right.dy,
      )
      ..cubicTo(
        center.dx + w * 0.55,
        center.dy - h * 0.40,
        center.dx + w * 0.60,
        center.dy + h * 0.10,
        bottom.dx,
        bottom.dy,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  void _drawSparkle(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square
      ..color = color;

    canvas.drawLine(
      Offset(center.dx - radius, center.dy),
      Offset(center.dx + radius, center.dy),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius),
      Offset(center.dx, center.dy + radius),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - radius * 0.7, center.dy - radius * 0.7),
      Offset(center.dx + radius * 0.7, center.dy + radius * 0.7),
      paint,
    );
    canvas.drawLine(
      Offset(center.dx - radius * 0.7, center.dy + radius * 0.7),
      Offset(center.dx + radius * 0.7, center.dy - radius * 0.7),
      paint,
    );
  }

  void _drawXoxo(
    Canvas canvas, {
    required Offset center,
    required double rotation,
    required double scale,
    required Color color,
    required double phase,
  }) {
    final opacityWobble = 0.75 + (0.25 * math.sin(phase * math.pi * 2));
    final style = GoogleFonts.fredoka(
      fontSize: 20 * scale,
      fontWeight: FontWeight.w800,
      letterSpacing: 2.0,
      color: color.withOpacity((color.opacity * opacityWobble).clamp(0.0, 1.0)),
    );

    final tp = TextPainter(
      text: TextSpan(text: "xoxo", style: style),
      textDirection: TextDirection.ltr,
    )..layout();

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation + (math.sin(phase * math.pi * 2) * 0.04));
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
    canvas.restore();
  }

  void _drawSmiley(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.square
      ..color = color;

    canvas.drawCircle(center, radius, stroke);
    canvas.drawCircle(
      Offset(center.dx - radius * 0.35, center.dy - radius * 0.20),
      radius * 0.08,
      Paint()..color = color,
    );
    canvas.drawCircle(
      Offset(center.dx + radius * 0.35, center.dy - radius * 0.20),
      radius * 0.08,
      Paint()..color = color,
    );

    final mouth = Path()
      ..moveTo(center.dx - radius * 0.45, center.dy + radius * 0.10)
      ..quadraticBezierTo(
        center.dx,
        center.dy + radius * 0.42,
        center.dx + radius * 0.45,
        center.dy + radius * 0.10,
      );
    canvas.drawPath(mouth, stroke);
  }

  void _drawMiniCloud(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
    required Color outline,
    required double phase,
  }) {
    final wob = math.sin(phase * math.pi * 2) * 2.0;
    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = color;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = outline;

    final w = size * 1.6;
    final h = size;
    final rect = Rect.fromCenter(
      center: Offset(center.dx, center.dy + wob),
      width: w,
      height: h,
    );

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          rect,
          Radius.circular(h / 2),
        ),
      )
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx - w * 0.25, center.dy - h * 0.25 + wob),
          radius: h * 0.36,
        ),
      )
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx + w * 0.05, center.dy - h * 0.34 + wob),
          radius: h * 0.42,
        ),
      )
      ..addOval(
        Rect.fromCircle(
          center: Offset(center.dx + w * 0.30, center.dy - h * 0.20 + wob),
          radius: h * 0.32,
        ),
      );

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  void _drawKawaiiStar(
    Canvas canvas, {
    required Offset center,
    required double size,
    required double rotation,
    required Color color,
    required Color face,
  }) {
    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = color;

    final path = Path();
    const points = 5;
    final outer = size * 0.50;
    final inner = size * 0.22;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    for (var i = 0; i < points * 2; i++) {
      final r = i.isEven ? outer : inner;
      final a = (math.pi / points) * i - math.pi / 2;
      final p = Offset(math.cos(a) * r, math.sin(a) * r);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    canvas.drawPath(path, fill);

    // tiny face
    final eye = Paint()
      ..style = PaintingStyle.fill
      ..color = face;
    canvas.drawCircle(const Offset(-4, -1), 1.3, eye);
    canvas.drawCircle(const Offset(4, -1), 1.3, eye);

    final mouth = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.square
      ..color = face;
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(0, 2.5), radius: 4),
      0,
      math.pi,
      false,
      mouth,
    );
    canvas.restore();
  }

  void _drawMiniHeartsBurst(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color colorA,
    required Color colorB,
    required double phase,
  }) {
    final a = phase * math.pi * 2;
    for (var i = 0; i < 6; i++) {
      final ang = a + (i * (math.pi * 2 / 6));
      final r = radius * (0.55 + 0.35 * (0.5 + 0.5 * math.sin(a + i)));
      final pos = Offset(
        center.dx + math.cos(ang) * r,
        center.dy + math.sin(ang) * r,
      );
      _drawHeart(
        canvas,
        center: pos,
        size: 7 + (2 * (0.5 + 0.5 * math.sin(a + i * 0.8))),
        color: (i.isEven ? colorA : colorB),
      );
    }
  }

  void _drawDotsTrail(
    Canvas canvas, {
    required Offset start,
    required double length,
    required Color color,
    required double phase,
  }) {
    final dotPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = color;

    const count = 10;
    for (var i = 0; i < count; i++) {
      final x = start.dx + (length * (i / (count - 1)));
      final bob = math.sin((phase * math.pi * 2) + i * 0.7);
      final y = start.dy + (bob * 3);
      final r = 1.6 + (0.6 * (0.5 + 0.5 * math.sin(phase * 6 + i)));
      final s = r * 2;
      canvas.drawRect(
        Rect.fromCenter(center: Offset(x, y), width: s, height: s),
        dotPaint,
      );
    }
  }

  void _drawRibbonBow(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
    required double phase,
  }) {
    final fill = Paint()
      ..style = PaintingStyle.fill
      ..color = color;

    final angle = math.sin((phase + 0.1) * math.pi * 2) * 0.08;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);

    final w = size;
    final h = size * 0.65;
    final left = Path()
      ..moveTo(-w * 0.05, 0)
      ..quadraticBezierTo(-w * 0.70, -h * 0.55, -w * 0.85, 0)
      ..quadraticBezierTo(-w * 0.70, h * 0.55, -w * 0.05, 0)
      ..close();
    final right = Path()
      ..moveTo(w * 0.05, 0)
      ..quadraticBezierTo(w * 0.70, -h * 0.55, w * 0.85, 0)
      ..quadraticBezierTo(w * 0.70, h * 0.55, w * 0.05, 0)
      ..close();
    canvas.drawPath(left, fill);
    canvas.drawPath(right, fill);

    canvas.drawCircle(Offset.zero, size * 0.12, Paint()..color = color);
    canvas.restore();
  }

  void _drawOrbitStar(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
    required double phase,
  }) {
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..color = color;

    canvas.drawCircle(center, radius, stroke);

    final a = phase * math.pi * 2;
    final orb = Offset(
      center.dx + math.cos(a) * radius,
      center.dy + math.sin(a) * radius,
    );
    _drawSparkle(
      canvas,
      center: orb,
      radius: 5,
      color: color.withOpacity(0.14),
    );
  }

  void _drawEnvelope(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color fill,
    required Color stroke,
    required Color heart,
    required double phase,
  }) {
    final wob = math.sin(phase * math.pi * 2) * 0.06;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(wob);

    final w = size * 1.2;
    final h = size * 0.85;
    final rect = Rect.fromCenter(center: Offset.zero, width: w, height: h);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(size * 0.18));

    final pFill = Paint()..color = fill;
    final pStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square
      ..color = stroke;

    canvas.drawRRect(rrect, pFill);
    canvas.drawRRect(rrect, pStroke);

    final flap = Path()
      ..moveTo(-w * 0.50, -h * 0.05)
      ..lineTo(0, h * 0.20)
      ..lineTo(w * 0.50, -h * 0.05);
    canvas.drawPath(flap, pStroke);

    final inner = Path()
      ..moveTo(-w * 0.50, h * 0.05)
      ..lineTo(0, -h * 0.22)
      ..lineTo(w * 0.50, h * 0.05);
    canvas.drawPath(inner, pStroke);

    _drawHeart(canvas, center: Offset(0, 0), size: size * 0.55, color: heart);
    canvas.restore();
  }

  void _drawMusicNote(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
    required double phase,
  }) {
    final a = math.sin((phase + 0.2) * math.pi * 2) * 0.10;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.square
      ..color = color;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(a);
    final stemTop = Offset(size * 0.15, -size * 0.55);
    final stemBottom = Offset(size * 0.15, size * 0.30);
    canvas.drawLine(stemTop, stemBottom, p);
    canvas.drawLine(
      stemTop,
      Offset(size * 0.65, -size * 0.40),
      p,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(0, size * 0.40),
        width: size * 0.62,
        height: size * 0.46,
      ),
      Paint()..color = color.withOpacity((color.opacity * 0.9).clamp(0, 1)),
    );
    canvas.restore();
  }

  void _drawPawPrint(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color color,
    required double phase,
  }) {
    final s = 0.9 + (0.1 * (0.5 + 0.5 * math.sin(phase * math.pi * 2)));
    final p = Paint()..color = color;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(s, s);
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 3), width: size, height: size * 0.78),
      p,
    );
    canvas.drawCircle(Offset(-size * 0.35, -size * 0.25), size * 0.18, p);
    canvas.drawCircle(Offset(-size * 0.12, -size * 0.40), size * 0.18, p);
    canvas.drawCircle(Offset(size * 0.12, -size * 0.40), size * 0.18, p);
    canvas.drawCircle(Offset(size * 0.35, -size * 0.25), size * 0.18, p);
    canvas.restore();
  }

  void _drawFlower(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color petal,
    required Color centerColor,
    required double phase,
  }) {
    final rot = math.sin((phase + 0.35) * math.pi * 2) * 0.12;
    final petalPaint = Paint()..color = petal;
    final cPaint = Paint()..color = centerColor;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rot);
    for (var i = 0; i < 6; i++) {
      final a = i * (math.pi * 2 / 6);
      final o = Offset(math.cos(a) * size * 0.35, math.sin(a) * size * 0.35);
      canvas.drawOval(
        Rect.fromCenter(center: o, width: size * 0.55, height: size * 0.35),
        petalPaint,
      );
    }
    canvas.drawCircle(Offset.zero, size * 0.18, cPaint);
    canvas.restore();
  }

  void _drawButterfly(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color wing,
    required Color body,
    required double phase,
  }) {
    final flutter = 0.65 + 0.35 * (0.5 + 0.5 * math.sin(phase * math.pi * 2));
    final wingPaint = Paint()..color = wing;
    final bodyPaint = Paint()..color = body;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(math.sin((phase + 0.1) * math.pi * 2) * 0.10);

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-size * 0.28, -size * 0.05),
        width: size * 0.75 * flutter,
        height: size * 0.60,
      ),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size * 0.28, -size * 0.05),
        width: size * 0.75 * flutter,
        height: size * 0.60,
      ),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 0), width: size * 0.18, height: size * 0.72),
      bodyPaint,
    );
    canvas.restore();
  }

  void _drawCherry(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color red,
    required Color stem,
    required Color leaf,
    required double phase,
  }) {
    final bob = math.sin((phase + 0.3) * math.pi * 2) * 2.5;
    final redPaint = Paint()..color = red;
    final stemPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.square
      ..color = stem;
    final leafPaint = Paint()..color = leaf;

    final left = Offset(center.dx - size * 0.22, center.dy + bob);
    final right = Offset(center.dx + size * 0.22, center.dy + bob * 0.9);
    canvas.drawCircle(left, size * 0.22, redPaint);
    canvas.drawCircle(right, size * 0.22, redPaint);

    final top = Offset(center.dx, center.dy - size * 0.45 + bob * 0.4);
    canvas.drawPath(
      Path()
        ..moveTo(left.dx, left.dy - size * 0.22)
        ..quadraticBezierTo(top.dx - size * 0.15, top.dy, top.dx, top.dy),
      stemPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(right.dx, right.dy - size * 0.22)
        ..quadraticBezierTo(top.dx + size * 0.15, top.dy, top.dx, top.dy),
      stemPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(top.dx + size * 0.18, top.dy + size * 0.05),
        width: size * 0.32,
        height: size * 0.18,
      ),
      leafPaint,
    );
  }

  void _drawDiamond(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color fill,
    required Color stroke,
    required double phase,
  }) {
    final s = 0.92 + 0.12 * (0.5 + 0.5 * math.sin((phase + 0.4) * math.pi * 2));
    final pFill = Paint()..color = fill;
    final pStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square
      ..color = stroke;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(s, s);
    final path = Path()
      ..moveTo(0, -size * 0.55)
      ..lineTo(size * 0.50, 0)
      ..lineTo(0, size * 0.55)
      ..lineTo(-size * 0.50, 0)
      ..close();
    canvas.drawPath(path, pFill);
    canvas.drawPath(path, pStroke);
    canvas.restore();
  }

  void _drawSpeechBubble(
    Canvas canvas, {
    required Offset center,
    required double size,
    required Color fill,
    required Color stroke,
    required Color accent,
    required double phase,
  }) {
    final wob = math.sin((phase + 0.1) * math.pi * 2) * 0.06;
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(wob);

    final rect = Rect.fromCenter(center: Offset.zero, width: size * 1.5, height: size);
    final bubble = RRect.fromRectAndRadius(rect, Radius.circular(size * 0.28));
    final pFill = Paint()..color = fill;
    final pStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.square
      ..color = stroke;
    canvas.drawRRect(bubble, pFill);
    canvas.drawRRect(bubble, pStroke);

    final tail = Path()
      ..moveTo(-size * 0.20, size * 0.45)
      ..lineTo(-size * 0.05, size * 0.75)
      ..lineTo(size * 0.10, size * 0.45)
      ..close();
    canvas.drawPath(tail, pFill);
    canvas.drawPath(tail, pStroke);

    // three tiny dots inside
    final dot = Paint()..color = accent;
    canvas.drawCircle(Offset(-size * 0.25, 0), size * 0.07, dot);
    canvas.drawCircle(Offset(0, 0), size * 0.07, dot);
    canvas.drawCircle(Offset(size * 0.25, 0), size * 0.07, dot);

    canvas.restore();
  }

  void _drawShootingStar(
    Canvas canvas, {
    required Offset start,
    required double length,
    required Color color,
    required double phase,
  }) {
    final tt = (phase * 1.0) % 1.0;
    final head = Offset(start.dx + length * tt, start.dy + (length * 0.25) * tt);
    final trailPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.square
      ..color = color.withOpacity(color.opacity * 0.8);

    canvas.drawLine(
      Offset(head.dx - length * 0.55, head.dy - length * 0.15),
      head,
      trailPaint,
    );
    _drawSparkle(canvas, center: head, radius: 6, color: color.withOpacity(0.16));
  }

  void _drawConfetti(
    Canvas canvas, {
    required Rect area,
    required double phase,
    required List<Color> colors,
  }) {
    // Deterministic sprinkle: not random, just "random-looking"
    for (var i = 0; i < 32; i++) {
      final fx = (i * 0.17 + phase * 0.12) % 1.0;
      final fy = (i * 0.31 + phase * 0.08) % 1.0;
      final x = area.left + area.width * fx;
      final y = area.top + area.height * fy;
      final a = math.sin((phase * math.pi * 2) + i) * 0.6;
      final len = 7 + (i % 6);
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.square
        ..color = colors[i % colors.length];
      canvas.drawLine(
        Offset(x - math.cos(a) * len, y - math.sin(a) * len),
        Offset(x + math.cos(a) * len, y + math.sin(a) * len),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ScribblesPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }

  void _drawPixelDots(
    Canvas canvas, {
    required Size size,
    required double phase,
    required List<Color> colors,
  }) {
    // Reference-like: light pink background with tiny pixel dots.
    const spacing = 22.0;
    final wob = math.sin(phase * math.pi * 2) * 0.8;
    final shimmer = 0.5 + 0.5 * math.sin(phase * math.pi * 2 * 1.5);

    for (double y = 14; y <= size.height; y += spacing) {
      for (double x = 14; x <= size.width; x += spacing) {
        final xi = (x / spacing).round();
        final yi = (y / spacing).round();
        final seed = xi * 73856093 ^ yi * 19349663;
        final r = _hash01(seed);

        // Not every grid point: keep it airy like the screenshot.
        if (r < 0.42) continue;

        final color = colors[(seed.abs()) % colors.length];
        final baseOpacity = 0.07 + (0.06 * _hash01(seed ^ 0x9E3779B9));
        final twinkle = (math.sin(phase * math.pi * 2 + seed * 0.02) * 0.5 + 0.5);
        final opacity = (baseOpacity + (0.06 * shimmer * twinkle)).clamp(0.05, 0.22);

        final isBig = r > 0.88;
        final d = isBig ? 3.2 : 2.2;
        final dx = (r - 0.5) * 2.2;
        final dy = (_hash01(seed * 31) - 0.5) * 2.2;
        final px = x + dx;
        final py = y + dy + wob;

        final paint = Paint()
          ..style = PaintingStyle.fill
          ..color = color.withOpacity(opacity);

        canvas.drawRect(
          Rect.fromCenter(center: Offset(px, py), width: d, height: d),
          paint,
        );
      }
    }
  }

  double _hash01(int x) {
    var n = x;
    n = (n ^ (n >> 16)) & 0x7fffffff;
    n = (n * 0x45d9f3b) & 0x7fffffff;
    n = (n ^ (n >> 16)) & 0x7fffffff;
    return (n % 10000) / 10000.0;
  }
}
