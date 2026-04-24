import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _heartsFade;
  late final Animation<Offset> _heartsSlide;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.05, 0.55, curve: Curves.elasticOut),
      ),
    );

    _heartsFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.7, curve: Curves.easeOut),
    );

    _heartsSlide = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 0.7, curve: Curves.easeOutCubic),
      ),
    );

    _controller.addStatusListener((status) {
      if (status != AnimationStatus.completed) return;
      _goNext();
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goNext() {
    if (_navigated || !mounted) return;
    _navigated = true;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    const hotPink = Color(0xFFFF6B8A);
    const deepPink = Color(0xFFE94E78);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: _PixelLogo(
                          hotPink: hotPink,
                          deepPink: deepPink,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "TWINTALK",
                      style: GoogleFonts.fredoka(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2.2,
                        color: const Color(0xFF1B1B1B),
                        shadows: const [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 0,
                            color: Color(0x33000000),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "just the two of us ♥",
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF6B5E66),
                      ),
                    ),
                    const SizedBox(height: 18),
                    FadeTransition(
                      opacity: _heartsFade,
                      child: SlideTransition(
                        position: _heartsSlide,
                        child: const _HeartsRow(),
                      ),
                    ),
                  ],
                ),
              ),
              _BottomLoadingBar(
                controller: _controller,
                hotPink: hotPink,
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _PixelLogo extends StatelessWidget {
  const _PixelLogo({
    required this.hotPink,
    required this.deepPink,
  });

  final Color hotPink;
  final Color deepPink;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // hard "pixel" shadow
        Positioned(
          left: 8,
          top: 8,
          child: Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.black,
              border: Border.all(color: Colors.black, width: 4),
            ),
          ),
        ),
        Container(
          width: 96,
          height: 96,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: hotPink,
            border: Border.all(color: Colors.black, width: 4),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7FA),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0x11000000)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  Icons.mail_rounded,
                  size: 44,
                  color: const Color(0xFF2B2B2B).withOpacity(0.9),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.favorite,
                    size: 18,
                    color: deepPink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeartsRow extends StatelessWidget {
  const _HeartsRow();

  @override
  Widget build(BuildContext context) {
    const size = 18.0;
    const filled = [
      true,
      false,
      true,
      false,
      true,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < filled.length; i++) ...[
          Icon(
            filled[i] ? Icons.favorite : Icons.favorite_border,
            size: size,
            color: const Color(0xFF1F1F1F),
          ),
          if (i != filled.length - 1) const SizedBox(width: 16),
        ],
      ],
    );
  }
}

class _BottomLoadingBar extends StatelessWidget {
  const _BottomLoadingBar({
    required this.controller,
    required this.hotPink,
  });

  final AnimationController controller;
  final Color hotPink;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 360),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              final t = Curves.easeOutCubic.transform(controller.value);
              return Container(
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF8FB),
                  border: Border.all(color: Colors.black, width: 3),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: t.clamp(0.0, 1.0),
                    child: Container(
                      color: hotPink,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            "alreaddy ur love story....",
            style: GoogleFonts.nunito(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6B5E66),
            ),
          ),
          const SizedBox(height: 14),
          _PaletteRow(animation: controller),
        ],
      ),
    );
  }
}

class _PaletteRow extends StatelessWidget {
  const _PaletteRow({required this.animation});

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    const colors = [
      Color(0xFFFFD3E0),
      Color(0xFFFF8DAA),
      Color(0xFFD3B2FF),
      Color(0xFFFFD37A),
      Color(0xFFFFE7B8),
    ];

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = animation.value;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < colors.length; i++) ...[
              _PoppingBlock(
                color: colors[i],
                phase: t,
                index: i,
              ),
              if (i != colors.length - 1) const SizedBox(width: 10),
            ],
          ],
        );
      },
    );
  }
}

class _PoppingBlock extends StatelessWidget {
  const _PoppingBlock({
    required this.color,
    required this.phase,
    required this.index,
  });

  final Color color;
  final double phase;
  final int index;

  @override
  Widget build(BuildContext context) {
    // Sync pop with loading progress (same controller driving the bar).
    // Each block gets a slightly different offset so it "travels" left->right.
    final local = (phase * 4) - (index * 0.28);
    final wave = (math.sin(local * math.pi * 2) * 0.5) + 0.5; // 0..1
    final eased = Curves.easeInOut.transform(wave);
    final scale = 0.86 + (0.28 * eased);
    final lift = -3.0 * eased;

    return Transform.translate(
      offset: Offset(0, lift),
      child: Transform.scale(
        scale: scale,
        child: Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                offset: const Offset(1, 2),
                blurRadius: 0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
