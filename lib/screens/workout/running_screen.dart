import 'package:flutter/material.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';

/// Running screen with Strava API integration
class RunningScreen extends StatefulWidget {
  const RunningScreen({super.key});
  @override
  State<RunningScreen> createState() => _RunningScreenState();
}

class _RunningScreenState extends State<RunningScreen> {
  bool _isConnected = false;
  bool _isTracking = false;
  int _seconds = 0;
  double _distance = 0;
  Timer? _timer;

  // Mock recent activities (would come from Strava API)
  final _activities = [
    _Activity('Morning Run', 5.2, 1680, 320, DateTime.now().subtract(const Duration(hours: 2))),
    _Activity('Evening Jog', 3.1, 1200, 190, DateTime.now().subtract(const Duration(days: 1))),
    _Activity('Long Run', 10.5, 3600, 650, DateTime.now().subtract(const Duration(days: 3))),
  ];

  void _connectStrava() async {
    // In production: OAuth2 flow to Strava
    // For now: open Strava auth URL
    final uri = Uri.parse('https://www.strava.com/oauth/authorize?client_id=YOUR_CLIENT_ID&response_type=code&redirect_uri=fitquest://callback&scope=activity:read_all');
    
    setState(() => _isConnected = true);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('✅ Strava connected! (Demo mode)'),
        backgroundColor: const Color(0xFFFC4C02),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _toggleTracking() {
    if (_isTracking) {
      _timer?.cancel();
      setState(() => _isTracking = false);
    } else {
      setState(() {
        _isTracking = true;
        _seconds = 0;
        _distance = 0;
      });
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          _seconds++;
          _distance += 0.002 + (0.001 * (_seconds % 3)); // Simulate running
        });
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime(int s) {
    final m = s ~/ 60;
    final sec = s % 60;
    return '${m.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final pace = _distance > 0 ? (_seconds / 60) / _distance : 0.0;
    final calories = (_distance * 62).round();

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () {
          _timer?.cancel();
          Navigator.pop(context);
        }),
        title: const Text('Running', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(children: [
              Icon(Icons.directions_run, color: Color(0xFF4CAF50), size: 14),
              SizedBox(width: 4),
              Text('+AGI', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.bold)),
            ]),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Strava connection
            if (!_isConnected)
              Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: _connectStrava,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFFC4C02), Color(0xFFE8430A)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.directions_bike, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Connect Strava', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        Text('Sync aktivitas lari otomatis', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ])),
                      const Icon(Icons.link, color: Colors.white70),
                    ]),
                  ),
                ),
              ),

            // Map placeholder
            Expanded(
              flex: 3,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.15)),
                ),
                child: Stack(
                  children: [
                    Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.map_outlined, color: const Color(0xFF4CAF50).withOpacity(0.2), size: 64),
                      const SizedBox(height: 8),
                      Text('Google Maps / Strava Route', textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white.withOpacity(0.25), fontSize: 13)),
                    ])),
                    if (_isTracking)
                      Positioned(top: 12, right: 12, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF5350), borderRadius: BorderRadius.circular(8)),
                        child: Row(children: [
                          Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                          const SizedBox(width: 6),
                          const Text('LIVE', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                        ]),
                      )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Stats + Controls
            Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
              decoration: const BoxDecoration(
                color: Color(0xFF1A1A2E),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
              ),
              child: Column(children: [
                // Stats row
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _bigStat(_distance.toStringAsFixed(2), 'KM', const Color(0xFF4CAF50)),
                  _bigStat(_formatTime(_seconds), 'WAKTU', const Color(0xFF42A5F5)),
                  _bigStat(pace.toStringAsFixed(1), 'MIN/KM', const Color(0xFFFF7043)),
                  _bigStat('$calories', 'KCAL', const Color(0xFFFFD700)),
                ]),
                const SizedBox(height: 20),

                // Start/Stop button
                GestureDetector(
                  onTap: _toggleTracking,
                  child: Container(
                    width: double.infinity, height: 54,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: _isTracking
                        ? [const Color(0xFFEF5350), const Color(0xFFE53935)]
                        : [const Color(0xFF4CAF50), const Color(0xFF388E3C)]),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(
                        color: (_isTracking ? const Color(0xFFEF5350) : const Color(0xFF4CAF50)).withOpacity(0.3),
                        blurRadius: 16,
                      )],
                    ),
                    child: Center(child: Text(
                      _isTracking ? '⏹ STOP' : '▶ START RUN',
                      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1),
                    )),
                  ),
                ),
                const SizedBox(height: 12),

                // Strava activities
                if (_isConnected && !_isTracking) ...[
                  Row(children: [
                    const Text('STRAVA ACTIVITIES', style: TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                    const Spacer(),
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Color(0xFFFC4C02), shape: BoxShape.circle)),
                    const SizedBox(width: 4),
                    const Text('Connected', style: TextStyle(color: Color(0xFFFC4C02), fontSize: 10)),
                  ]),
                  const SizedBox(height: 8),
                  ..._activities.map((a) => _activityRow(a)),
                ],
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigStat(String value, String label, Color color) {
    return Column(children: [
      Text(value, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
      Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10, letterSpacing: 1)),
    ]);
  }

  Widget _activityRow(_Activity a) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        const Icon(Icons.directions_run, color: Color(0xFFFC4C02), size: 18),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(a.name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          Text('${a.distance.toStringAsFixed(1)} km · ${_formatTime(a.duration)}', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
        ])),
        Text('+${a.xp} XP', style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold)),
      ]),
    );
  }
}

class _Activity {
  final String name;
  final double distance;
  final int duration, xp;
  final DateTime date;
  const _Activity(this.name, this.distance, this.duration, this.xp, this.date);
}
