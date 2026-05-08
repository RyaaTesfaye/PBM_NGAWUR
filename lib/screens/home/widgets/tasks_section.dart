import 'package:flutter/material.dart';
import 'package:fitquest/app_shell.dart';
import '../../workout/pushup_screen.dart';
import '../../workout/running_screen.dart';
import '../../workout/reading_screen.dart';

/// Today's Tasks section + Event card
class TasksSection extends StatelessWidget {
  const TasksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: const BoxDecoration(
        color: Color(0xFF0D0D1A),
        borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("TODAY'S TASKS", style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 1)),
            Row(children: [
              Icon(Icons.timer, color: Colors.white.withOpacity(0.4), size: 14),
              const SizedBox(width: 4),
              Text('Reset in 12:45:30', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
            ]),
          ]),
          const SizedBox(height: 12),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 3, child: Column(children: [
              _taskCard(context, Icons.directions_run, const Color(0xFF1B5E20), 'Lari 5 KM', 'Track lari minimal 5 KM', 5, 5, 150, true,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RunningScreen()))),
              const SizedBox(height: 8),
              _taskCard(context, Icons.fitness_center, const Color(0xFF4E342E), 'Push Up 3 Set', 'Lakukan push up 3 set', 2, 3, 100, false,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PushUpScreen()))),
              const SizedBox(height: 8),
              _taskCard(context, Icons.menu_book, const Color(0xFF0D47A1), 'Baca 30 Menit', 'Fokus membaca buku', 15, 30, 80, false,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingScreen()))),
            ])),
            const SizedBox(width: 10),
            Expanded(flex: 2, child: _eventCard(context)),
          ]),
        ],
      ),
    );
  }

  Widget _taskCard(BuildContext ctx, IconData icon, Color bgColor, String title, String sub, int cur, int max, int xp, bool done, VoidCallback onGo) {
    final prog = max > 0 ? (cur / max).clamp(0.0, 1.0) : 0.0;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(16),
        border: Border.all(color: done ? const Color(0xFF4CAF50).withOpacity(0.3) : Colors.white.withOpacity(0.05)),
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: bgColor.withOpacity(0.5), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
          Text(sub, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
          const SizedBox(height: 6),
          Row(children: [
            Expanded(child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: prog, minHeight: 8,
                backgroundColor: Colors.white.withOpacity(0.08),
                color: done ? const Color(0xFF4CAF50) : const Color(0xFFFFA726),
              ),
            )),
            const SizedBox(width: 8),
            Text('$cur / $max', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 10, fontWeight: FontWeight.w600)),
          ]),
        ])),
        const SizedBox(width: 8),
        Column(children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            const Text('XP', style: TextStyle(color: Color(0xFFFFD700), fontSize: 10, fontWeight: FontWeight.bold)),
            const SizedBox(width: 2),
            Text('$xp', style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 4),
          if (done)
            const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 24)
          else
            GestureDetector(
              onTap: onGo,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Go', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
        ]),
      ]),
    );
  }

  Widget _eventCard(BuildContext ctx) {
    return GestureDetector(
      onTap: () => appShellKey.currentState?.switchTab(1), // Go to quests
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2E1A47), Color(0xFF1A1A2E)]),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.3)),
        ),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFFFF7043), borderRadius: BorderRadius.circular(6)),
            child: const Text('EVENT', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ),
          const SizedBox(height: 10),
          Container(
            height: 80, width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: const Color(0xFF2A1A3E)),
            child: const Icon(Icons.auto_awesome, color: Color(0xFFFFD700), size: 36),
          ),
          const SizedBox(height: 8),
          const Text('Spring Challenge', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text('Selesaikan quest dan dapatkan hadiah spesial!', textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 9)),
          const SizedBox(height: 8),
          Container(
            width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFFFF7043), Color(0xFFFF8A65)]),
              borderRadius: BorderRadius.circular(10)),
            child: const Text('Go Now', textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ]),
      ),
    );
  }
}
