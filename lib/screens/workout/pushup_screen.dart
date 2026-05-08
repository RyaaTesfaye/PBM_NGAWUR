import 'package:flutter/material.dart';
import 'dart:async';
import 'package:proximity_sensor/proximity_sensor.dart';

/// Push-Up Counter screen with proximity sensor
class PushUpScreen extends StatefulWidget {
  const PushUpScreen({super.key});
  @override
  State<PushUpScreen> createState() => _PushUpScreenState();
}

class _PushUpScreenState extends State<PushUpScreen> {
  int _count = 0;
  int _setNumber = 1;
  bool _isActive = false;
  bool _isNear = false;
  StreamSubscription? _proximitySub;
  final List<int> _setHistory = [];

  void _startSensor() {
    setState(() => _isActive = true);
    _proximitySub = ProximitySensor.events.listen((int event) {
      final near = event > 0;
      if (_isNear && !near) {
        // User moved away from sensor = 1 push-up completed
        setState(() => _count++);
      }
      setState(() => _isNear = near);
    });
  }

  void _stopSensor() {
    _proximitySub?.cancel();
    _proximitySub = null;
    setState(() {
      _isActive = false;
      _isNear = false;
    });
  }

  void _finishSet() {
    if (_count > 0) {
      _setHistory.add(_count);
    }
    _stopSensor();
    setState(() {
      _count = 0;
      _setNumber++;
    });
  }

  int get _totalReps => _setHistory.fold(0, (a, b) => a + b) + _count;

  @override
  void dispose() {
    _proximitySub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text('Push-Up Counter', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEF5350).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              const Icon(Icons.fitness_center, color: Color(0xFFEF5350), size: 14),
              const SizedBox(width: 4),
              const Text('+STR', style: TextStyle(color: Color(0xFFEF5350), fontSize: 12, fontWeight: FontWeight.bold)),
            ]),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Sensor status
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: _isActive
                    ? (_isNear ? const Color(0xFFFF7043).withOpacity(0.15) : const Color(0xFF4CAF50).withOpacity(0.15))
                    : Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _isActive
                    ? (_isNear ? const Color(0xFFFF7043).withOpacity(0.3) : const Color(0xFF4CAF50).withOpacity(0.3))
                    : Colors.white.withOpacity(0.08)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.sensors,
                    color: _isActive ? (_isNear ? const Color(0xFFFF7043) : const Color(0xFF4CAF50)) : Colors.white38, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    _isActive ? (_isNear ? '⬇ Turun...' : '⬆ Naik!') : 'Sensor Nonaktif',
                    style: TextStyle(
                      color: _isActive ? (_isNear ? const Color(0xFFFF7043) : const Color(0xFF4CAF50)) : Colors.white38,
                      fontSize: 13, fontWeight: FontWeight.bold,
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 8),
              Text('Set $_setNumber', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 14, letterSpacing: 1)),

              const Spacer(),

              // Big counter circle
              Container(
                width: 200, height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    const Color(0xFFEF5350).withOpacity(_isActive ? 0.2 : 0.1),
                    const Color(0xFF0D0D1A),
                  ]),
                  border: Border.all(
                    color: const Color(0xFFEF5350).withOpacity(_isActive ? 0.6 : 0.3),
                    width: _isActive ? 4 : 2,
                  ),
                  boxShadow: _isActive ? [
                    BoxShadow(color: const Color(0xFFEF5350).withOpacity(0.2), blurRadius: 30, spreadRadius: 5),
                  ] : [],
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('$_count', style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold)),
                  const Text('REPS', style: TextStyle(color: Colors.white38, fontSize: 14, letterSpacing: 2)),
                ]),
              ),
              const SizedBox(height: 16),
              Text(
                _isActive ? 'Letakkan HP di bawah wajah' : 'Tekan START untuk mulai',
                style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // Controls
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _circleBtn(Icons.refresh, 'Reset', () => setState(() => _count = 0)),
                // Big start/stop
                GestureDetector(
                  onTap: _isActive ? _stopSensor : _startSensor,
                  child: Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: _isActive
                        ? [const Color(0xFFEF5350), const Color(0xFFE53935)]
                        : [const Color(0xFF4CAF50), const Color(0xFF388E3C)]),
                      boxShadow: [BoxShadow(
                        color: (_isActive ? const Color(0xFFEF5350) : const Color(0xFF4CAF50)).withOpacity(0.35),
                        blurRadius: 20,
                      )],
                    ),
                    child: Icon(_isActive ? Icons.stop : Icons.play_arrow, color: Colors.white, size: 36),
                  ),
                ),
                _circleBtn(Icons.save_alt, 'Set', _finishSet),
              ]),
              const SizedBox(height: 20),

              // XP + Set history
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(16),
                ),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Total: $_totalReps reps', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                      child: Text('+${_totalReps * 2} XP', style: const TextStyle(color: Color(0xFFFFD700), fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ]),
                  if (_setHistory.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Row(children: _setHistory.asMap().entries.map((e) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(
                        label: Text('Set ${e.key + 1}: ${e.value}', style: const TextStyle(color: Colors.white70, fontSize: 10)),
                        backgroundColor: Colors.white.withOpacity(0.05),
                        visualDensity: VisualDensity.compact,
                        side: BorderSide.none,
                      ),
                    )).toList()),
                  ],
                ]),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _circleBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.06)),
          child: Icon(icon, color: Colors.white54, size: 24),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
      ]),
    );
  }
}
