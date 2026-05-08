import 'package:flutter/material.dart';
import '../workout/pushup_screen.dart';
import '../workout/running_screen.dart';
import '../workout/reading_screen.dart';

class QuestScreen extends StatelessWidget {
  const QuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          physics: const BouncingScrollPhysics(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Header
            Row(children: [
              const Icon(Icons.auto_stories, color: Color(0xFFFFD700), size: 28),
              const SizedBox(width: 10),
              const Text('Quest Board', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFF4CAF50).withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                child: const Row(children: [
                  Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 14), SizedBox(width: 4),
                  Text('1/3', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.bold)),
                ]),
              ),
            ]),
            const SizedBox(height: 20),

            // Daily streak info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1A1A2E), Color(0xFF1E2747)]),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.white.withOpacity(0.05)),
              ),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                _stat(Icons.local_fire_department, '15', 'Streak', const Color(0xFFFF7043)),
                Container(height: 30, width: 1, color: Colors.white.withOpacity(0.06)),
                _stat(Icons.check_circle, '1/3', 'Today', const Color(0xFF4CAF50)),
                Container(height: 30, width: 1, color: Colors.white.withOpacity(0.06)),
                _stat(Icons.star, '330', 'XP Today', const Color(0xFFFFD700)),
              ]),
            ),
            const SizedBox(height: 24),

            const Text('DAILY QUEST', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 12),

            // Quest 1: Push Up
            _questCard(context, Icons.fitness_center, 'Push Up 3 Set',
              'Lakukan push up 3 set menggunakan proximity sensor. Letakkan HP di bawah wajah.',
              2, 3, 'set', 100, false, const Color(0xFFEF5350), '+Strength',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PushUpScreen()))),
            const SizedBox(height: 12),

            // Quest 2: Lari
            _questCard(context, Icons.directions_run, 'Lari 5 KM',
              'Track rute lari dengan GPS. Bisa sync dengan Strava untuk akurasi.',
              5, 5, 'km', 150, true, const Color(0xFF4CAF50), '+Agility',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RunningScreen()))),
            const SizedBox(height: 12),

            // Quest 3: Baca
            _questCard(context, Icons.menu_book, 'Baca 30 Menit',
              'Fokus membaca dengan layar tetap menyala. Timer akan track durasi baca.',
              0, 30, 'min', 80, false, const Color(0xFF42A5F5), '+Focus',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingScreen()))),

            const SizedBox(height: 24),
            // Completion reward
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withOpacity(0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.15)),
              ),
              child: Row(children: [
                const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 28),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Completion Bonus', style: TextStyle(color: Color(0xFFFFD700), fontSize: 13, fontWeight: FontWeight.bold)),
                  Text('Selesaikan semua 3 quest → +200 XP bonus!',
                    style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
                ])),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xFFFFD700).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: const Text('1/3', style: TextStyle(color: Color(0xFFFFD700), fontSize: 14, fontWeight: FontWeight.bold)),
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _stat(IconData i, String v, String l, Color c) => Column(children: [
    Icon(i, color: c, size: 20), const SizedBox(height: 4),
    Text(v, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
    Text(l, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
  ]);

  Widget _questCard(BuildContext ctx, IconData icon, String title, String desc,
    int cur, int max, String unit, int xp, bool done, Color color, String statLabel, VoidCallback onTap) {
    final prog = max > 0 ? (cur / max).clamp(0.0, 1.0) : 0.0;
    return GestureDetector(
      onTap: done ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(18),
          border: Border.all(color: done ? color.withOpacity(0.3) : Colors.white.withOpacity(0.04)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(
              color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: color, size: 26)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(color: done ? Colors.white54 : Colors.white, fontSize: 16, fontWeight: FontWeight.bold,
                decoration: done ? TextDecoration.lineThrough : null)),
              Text(statLabel, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
            ])),
            Column(children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFFFD700).withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                child: Text('+$xp XP', style: const TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold))),
              const SizedBox(height: 6),
              if (done) const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 24)
              else Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]),
                  borderRadius: BorderRadius.circular(10)),
                child: const Text('Go', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold))),
            ]),
          ]),
          const SizedBox(height: 10),
          Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.35), fontSize: 11)),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(value: prog, minHeight: 6,
                backgroundColor: Colors.white.withOpacity(0.06), color: done ? color.withOpacity(0.4) : color))),
            const SizedBox(width: 10),
            Text('$cur/$max $unit', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
          ]),
        ]),
      ),
    );
  }
}
