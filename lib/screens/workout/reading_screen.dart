import 'package:flutter/material.dart';
import 'dart:async';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Reading / Focus screen with screen wake lock
class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});
  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  bool _isReading = false;
  int _seconds = 0;
  int _targetMinutes = 30;
  Timer? _timer;

  void _startReading() {
    WakelockPlus.enable(); // Keep screen on
    setState(() {
      _isReading = true;
      _seconds = 0;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _seconds++);
    });
  }

  void _stopReading() {
    WakelockPlus.disable();
    _timer?.cancel();
    setState(() => _isReading = false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  String _fmt(int s) => '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  double get _progress => _seconds / (_targetMinutes * 60);

  @override
  Widget build(BuildContext context) {
    final xpEarned = (_seconds ~/ 60) * 3;
    final focusGain = (_seconds ~/ 120);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () {
          _stopReading();
          Navigator.pop(context);
        }),
        title: const Text('Focus Reading', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF42A5F5).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(children: [
              Icon(Icons.psychology, color: Color(0xFF42A5F5), size: 14),
              SizedBox(width: 4),
              Text('+FOC', style: TextStyle(color: Color(0xFF42A5F5), fontSize: 12, fontWeight: FontWeight.bold)),
            ]),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Wakelock indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: _isReading ? const Color(0xFF42A5F5).withOpacity(0.12) : Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _isReading ? const Color(0xFF42A5F5).withOpacity(0.3) : Colors.white.withOpacity(0.06)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(_isReading ? Icons.lock : Icons.lock_open,
                    color: _isReading ? const Color(0xFF42A5F5) : Colors.white38, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    _isReading ? '🔒 Layar Terkunci Aktif' : 'Layar akan tetap menyala',
                    style: TextStyle(
                      color: _isReading ? const Color(0xFF42A5F5) : Colors.white38,
                      fontSize: 12, fontWeight: FontWeight.w600,
                    ),
                  ),
                ]),
              ),
              const SizedBox(height: 12),

              // Target selector
              if (!_isReading) ...[
                const Text('TARGET DURASI', style: TextStyle(color: Colors.white38, fontSize: 11, letterSpacing: 1)),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (final m in [15, 30, 45, 60])
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: GestureDetector(
                        onTap: () => setState(() => _targetMinutes = m),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: _targetMinutes == m ? const Color(0xFF42A5F5).withOpacity(0.2) : Colors.white.withOpacity(0.04),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: _targetMinutes == m
                              ? const Color(0xFF42A5F5).withOpacity(0.5) : Colors.white.withOpacity(0.06)),
                          ),
                          child: Text('${m}m', style: TextStyle(
                            color: _targetMinutes == m ? const Color(0xFF42A5F5) : Colors.white38,
                            fontWeight: FontWeight.bold, fontSize: 14,
                          )),
                        ),
                      ),
                    ),
                ]),
              ],

              const Spacer(),

              // Timer circle
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 220, height: 220,
                    child: CircularProgressIndicator(
                      value: _progress.clamp(0.0, 1.0),
                      strokeWidth: 8,
                      backgroundColor: Colors.white.withOpacity(0.06),
                      color: _progress >= 1.0 ? const Color(0xFFFFD700) : const Color(0xFF42A5F5),
                    ),
                  ),
                  Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(
                      _progress >= 1.0 ? Icons.emoji_events : Icons.menu_book,
                      color: _progress >= 1.0 ? const Color(0xFFFFD700) : const Color(0xFF42A5F5).withOpacity(0.3),
                      size: 32,
                    ),
                    const SizedBox(height: 4),
                    Text(_fmt(_seconds), style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold)),
                    Text('/ ${_targetMinutes} menit', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 13)),
                  ]),
                ],
              ),
              const SizedBox(height: 12),
              if (_isReading)
                Text('📖 Fokus membaca... jangan tutup halaman ini',
                  style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12),
                  textAlign: TextAlign.center),

              const Spacer(),

              // Start/Stop
              GestureDetector(
                onTap: _isReading ? _stopReading : _startReading,
                child: Container(
                  width: double.infinity, height: 54,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: _isReading
                      ? [const Color(0xFFEF5350), const Color(0xFFE53935)]
                      : [const Color(0xFF42A5F5), const Color(0xFF1976D2)]),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(
                      color: (_isReading ? const Color(0xFFEF5350) : const Color(0xFF42A5F5)).withOpacity(0.3),
                      blurRadius: 16,
                    )],
                  ),
                  child: Center(child: Text(
                    _isReading ? '⏹ SELESAI MEMBACA' : '📖 MULAI MEMBACA',
                    style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1),
                  )),
                ),
              ),
              const SizedBox(height: 16),

              // XP summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(16),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _rewardItem('⏱', '${_seconds ~/ 60} min', 'Durasi'),
                  Container(height: 30, width: 1, color: Colors.white.withOpacity(0.06)),
                  _rewardItem('⭐', '+$xpEarned', 'XP'),
                  Container(height: 30, width: 1, color: Colors.white.withOpacity(0.06)),
                  _rewardItem('🧠', '+$focusGain', 'Focus'),
                ]),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rewardItem(String emoji, String value, String label) {
    return Column(children: [
      Text(emoji, style: const TextStyle(fontSize: 18)),
      Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
    ]);
  }
}
