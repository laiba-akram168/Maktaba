import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController _mainController;
  late final AnimationController _pulseController;
  late final AnimationController _rotateController;

  late final Animation<double> _ringScale;
  late final Animation<double> _ringOpacity;
  late final Animation<double> _bismillahOpacity;
  late final Animation<Offset> _bismillahSlide;
  late final Animation<double> _starRotation;
  late final Animation<double> _starOpacity;
  late final Animation<double> _logoOpacity;
  late final Animation<Offset> _logoSlide;
  late final Animation<double> _taglineOpacity;
  late final Animation<double> _outerRingOpacity;
  late final Animation<double> _pulse;
  late final Animation<double> _continuousRotation;

  @override
  void initState() {
    super.initState();
    _setupSystemUI();
    _initAnimations();
    _startSequence();
  }

  void _setupSystemUI() {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.inkDark,
    ));
  }

  void _initAnimations() {
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 2800),
      vsync: this,
    );

    _ringScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack)),
    );
    _ringOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.30, curve: Curves.easeOut)),
    );
    _outerRingOpacity = Tween<double>(begin: 0.0, end: 0.3).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.1, 0.4, curve: Curves.easeOut)),
    );
    _bismillahOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.20, 0.50, curve: Curves.easeOut)),
    );
    _bismillahSlide = Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.20, 0.50, curve: Curves.easeOutCubic)),
    );
    _starRotation = Tween<double>(begin: -0.3, end: 0.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.35, 0.65, curve: Curves.easeOutBack)),
    );
    _starOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.35, 0.60, curve: Curves.easeOut)),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.50, 0.78, curve: Curves.easeOut)),
    );
    _logoSlide = Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.50, 0.78, curve: Curves.easeOutCubic)),
    );
    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.72, 1.0, curve: Curves.easeOut)),
    );

    _pulseController = AnimationController(duration: const Duration(milliseconds: 2000), vsync: this)..repeat(reverse: true);
    _pulse = Tween<double>(begin: 1.0, end: 1.06).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _rotateController = AnimationController(duration: const Duration(milliseconds: 20000), vsync: this)..repeat();
    _continuousRotation = Tween<double>(begin: 0, end: 2 * math.pi).animate(CurvedAnimation(parent: _rotateController, curve: Curves.linear));
  }

  Future<void> _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    _mainController.forward();
    await Future.delayed(const Duration(milliseconds: 3400));
    if (!mounted) return;
    _navigate();
  }

  Future<void> _navigate() async {
    final prefs = await SharedPreferences.getInstance();
    final seenOnboarding = prefs.getBool('seen_onboarding') ?? false;
    if (!mounted) return;
    context.go(seenOnboarding ? RouteNames.home : RouteNames.onboarding);
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.inkDark,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 60),
            AnimatedBuilder(
              animation: _mainController,
              builder: (_, __) => FadeTransition(
                opacity: _bismillahOpacity,
                child: SlideTransition(
                  position: _bismillahSlide,
                  child: const Text('بِسْمِ اللهِ الرَّحْمٰنِ الرَّحِيْمِ',
                    style: TextStyle(fontFamily: 'Amiri', fontSize: 18, color: AppColors.goldLight, letterSpacing: 1.5, height: 2.0),
                    textDirection: TextDirection.rtl, textAlign: TextAlign.center),
                ),
              ),
            ),
            const SizedBox(height: 48),
            AnimatedBuilder(
              animation: Listenable.merge([_mainController, _pulseController, _rotateController]),
              builder: (_, __) => Transform.scale(
                scale: _ringScale.value,
                child: Opacity(
                  opacity: _ringOpacity.value,
                  child: SizedBox(width: 180, height: 180,
                    child: Stack(alignment: Alignment.center, children: [
                      Opacity(opacity: _outerRingOpacity.value,
                        child: Transform.rotate(angle: _continuousRotation.value,
                          child: CustomPaint(size: const Size(180, 180),
                            painter: _DashedRingPainter(radius: 88, dashCount: 24, color: AppColors.gold.withOpacity(0.5), strokeWidth: 0.8)))),
                      Transform.scale(scale: _pulse.value,
                        child: CustomPaint(size: const Size(180, 180),
                          painter: _RingPainter(radius: 72, color: AppColors.gold, strokeWidth: 1.0))),
                      Transform.rotate(angle: _starRotation.value + _continuousRotation.value * 0.08,
                        child: Opacity(opacity: _starOpacity.value,
                          child: CustomPaint(size: const Size(180, 180),
                            painter: _StarPainter(points: 8, outerRadius: 52, innerRadius: 24, color: AppColors.gold)))),
                      Transform.scale(scale: _pulse.value,
                        child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.goldLight, shape: BoxShape.circle))),
                    ])),
                ),
              ),
            ),
            const SizedBox(height: 44),
            AnimatedBuilder(
              animation: _mainController,
              builder: (_, __) => FadeTransition(
                opacity: _logoOpacity,
                child: SlideTransition(
                  position: _logoSlide,
                  child: Column(children: [
                    const Text('مكتبة', style: TextStyle(fontFamily: 'Amiri', fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.goldLight, height: 1.2), textDirection: TextDirection.rtl),
                    const SizedBox(height: 6),
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      _ornamentDot(), const SizedBox(width: 8),
                      RichText(text: const TextSpan(children: [
                        TextSpan(text: 'Makt', style: TextStyle(fontFamily: 'Amiri', fontSize: 42, fontWeight: FontWeight.w700, color: Colors.white, height: 1.0)),
                        TextSpan(text: 'a', style: TextStyle(fontFamily: 'Amiri', fontSize: 42, fontWeight: FontWeight.w700, color: AppColors.gold, height: 1.0)),
                        TextSpan(text: 'ba', style: TextStyle(fontFamily: 'Amiri', fontSize: 42, fontWeight: FontWeight.w700, color: Colors.white, height: 1.0)),
                      ])),
                      const SizedBox(width: 8), _ornamentDot(),
                    ]),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedBuilder(
              animation: _mainController,
              builder: (_, __) => FadeTransition(
                opacity: _taglineOpacity,
                child: Column(children: [
                  Container(width: 40, height: 0.5, color: AppColors.gold.withOpacity(0.6)),
                  const SizedBox(height: 10),
                  const Text('YOUR ISLAMIC LIBRARY', style: TextStyle(fontSize: 11, color: AppColors.muted, letterSpacing: 3.5)),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ornamentDot() => Container(width: 4, height: 4, decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle));
}

class _RingPainter extends CustomPainter {
  final double radius; final Color color; final double strokeWidth;
  _RingPainter({required this.radius, required this.color, required this.strokeWidth});
  @override void paint(Canvas canvas, Size size) {
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), radius, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = strokeWidth);
  }
  @override bool shouldRepaint(_RingPainter old) => true;
}

class _DashedRingPainter extends CustomPainter {
  final double radius; final int dashCount; final Color color; final double strokeWidth;
  _DashedRingPainter({required this.radius, required this.dashCount, required this.color, required this.strokeWidth});
  @override void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.round;
    final angleStep = (2 * math.pi) / dashCount;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), i * angleStep, angleStep * 0.45, false, paint);
    }
  }
  @override bool shouldRepaint(_DashedRingPainter old) => true;
}

class _StarPainter extends CustomPainter {
  final int points; final double outerRadius, innerRadius; final Color color;
  _StarPainter({required this.points, required this.outerRadius, required this.innerRadius, required this.color});
  @override void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final path = Path();
    for (int i = 0; i < points * 2; i++) {
      final angle = (-math.pi / 2) + i * (math.pi / points);
      final r = i.isEven ? outerRadius : innerRadius;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color..style = PaintingStyle.fill);
  }
  @override bool shouldRepaint(_StarPainter old) => true;
}
