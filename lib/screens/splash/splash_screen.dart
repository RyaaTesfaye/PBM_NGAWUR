import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onFinished;
  const SplashScreen({super.key, required this.onFinished});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _logoCtrl;
  late AnimationController _fadeCtrl;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _logoCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));

    _logoScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.elasticOut));
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoCtrl, curve: const Interval(0.0, 0.5, curve: Curves.easeIn)));
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn));

    _logoCtrl.forward();
    Future.delayed(const Duration(milliseconds: 600), () => _fadeCtrl.forward());
    Future.delayed(const Duration(milliseconds: 2800), widget.onFinished);
  }

  @override
  void dispose() {
    _logoCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: Stack(
        children: [
          // Background glow
          Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
            gradient: RadialGradient(center: Alignment.center, radius: 0.8, colors: [
              const Color(0xFF1A237E).withOpacity(0.15), const Color(0xFF0D0D1A),
            ]),
          ))),
          // Particle-like dots
          ...List.generate(12, (i) => Positioned(
            left: (i * 37.0 + 20) % MediaQuery.of(context).size.width,
            top: (i * 71.0 + 40) % MediaQuery.of(context).size.height,
            child: AnimatedBuilder(
              animation: _logoCtrl,
              builder: (_, __) => Opacity(
                opacity: (_logoCtrl.value * (0.15 + (i % 4) * 0.08)).clamp(0.0, 0.4),
                child: Container(
                  width: 4 + (i % 3) * 2.0, height: 4 + (i % 3) * 2.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4FC3F7), shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.5), blurRadius: 8)],
                  ),
                ),
              ),
            ),
          )),
          // Center content
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              AnimatedBuilder(
                animation: _logoCtrl,
                builder: (_, __) => Opacity(
                  opacity: _logoFade.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: Container(
                      width: 120, height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft, end: Alignment.bottomRight,
                          colors: [const Color(0xFF4FC3F7).withOpacity(0.2), const Color(0xFF7C4DFF).withOpacity(0.2)],
                        ),
                        border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.4), width: 2),
                        boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.15), blurRadius: 40, spreadRadius: 10)],
                      ),
                      child: const Icon(Icons.shield, color: Color(0xFF4FC3F7), size: 56),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: _fadeCtrl,
                builder: (_, __) => Opacity(
                  opacity: _textFade.value,
                  child: Column(children: [
                    const Text('FITQUEST', style: TextStyle(
                      color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold, letterSpacing: 6,
                    )),
                    const SizedBox(height: 8),
                    Text('Level Up Your Life', style: TextStyle(
                      color: Colors.white.withOpacity(0.4), fontSize: 14, letterSpacing: 3,
                    )),
                  ]),
                ),
              ),
            ]),
          ),
          // Loading bar at bottom
          Positioned(left: 60, right: 60, bottom: 80, child: AnimatedBuilder(
            animation: _logoCtrl,
            builder: (_, __) => Column(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _logoCtrl.value,
                  minHeight: 3,
                  backgroundColor: Colors.white.withOpacity(0.05),
                  color: const Color(0xFF4FC3F7).withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 12),
              Text('Loading...', style: TextStyle(color: Colors.white.withOpacity(0.2), fontSize: 11)),
            ]),
          )),
        ],
      ),
    );
  }
}

class AnimatedBuilder extends AnimatedWidget {
  final Widget Function(BuildContext, Widget?) builder;
  const AnimatedBuilder({super.key, required Animation<double> animation, required this.builder})
    : super(listenable: animation);
  @override
  Widget build(BuildContext context) => builder(context, null);
}
