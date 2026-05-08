import 'package:flutter/material.dart';
import 'pushup_screen.dart';
import 'running_screen.dart';
import 'reading_screen.dart';

class WorkoutHubScreen extends StatelessWidget {
  const WorkoutHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          physics: const BouncingScrollPhysics(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [
              Icon(Icons.fitness_center, color: Color(0xFFFF7043), size: 28),
              SizedBox(width: 10),
              Text('Workout', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            ]),
            const SizedBox(height: 8),
            Text('Selesaikan workout untuk meningkatkan stat!',
              style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
            const SizedBox(height: 20),

            // Summary
            _summaryCard(),
            const SizedBox(height: 20),

            const Text('PILIH AKTIVITAS', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 12),

            _workoutCard(
              context, 'Push-Up Counter', 'Hitung push-up otomatis pakai proximity sensor',
              Icons.accessibility_new, const Color(0xFFEF5350), '+Strength',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PushUpScreen())),
            ),
            const SizedBox(height: 12),
            _workoutCard(
              context, 'Running / Lari', 'Track rute lari & sync dengan Strava',
              Icons.directions_run, const Color(0xFF4CAF50), '+Agility',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RunningScreen())),
            ),
            const SizedBox(height: 12),
            _workoutCard(
              context, 'Focus Reading', 'Baca buku dengan layar terkunci menyala',
              Icons.menu_book, const Color(0xFF42A5F5), '+Focus',
              () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingScreen())),
            ),
            const SizedBox(height: 24),

            const Text('RIWAYAT TERBARU', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 12),
            _history('Push Up', '30 rep · 3 set', '+60 XP', Icons.fitness_center, const Color(0xFFEF5350), '2 jam lalu'),
            _history('Lari Pagi', '5.2 km · 28 min', '+150 XP', Icons.directions_run, const Color(0xFF4CAF50), 'Hari ini'),
            _history('Belajar', '45 min fokus', '+90 XP', Icons.menu_book, const Color(0xFF42A5F5), 'Kemarin'),
          ]),
        ),
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A1A2E), Color(0xFF1E2747)]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("TODAY'S PROGRESS", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            _stat(Icons.fitness_center, '60', 'Push-ups', const Color(0xFFEF5350)),
            _stat(Icons.directions_run, '5.2', 'KM', const Color(0xFF4CAF50)),
            _stat(Icons.local_fire_department, '320', 'Kalori', const Color(0xFFFF7043)),
            _stat(Icons.star, '300', 'XP', const Color(0xFFFFD700)),
          ]),
        ],
      ),
    );
  }

  Widget _stat(IconData i, String v, String l, Color c) {
    return Column(children: [
      Icon(i, color: c, size: 20), const SizedBox(height: 4),
      Text(v, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      Text(l, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
    ]);
  }

  Widget _workoutCard(BuildContext ctx, String title, String desc, IconData icon, Color color, String stat, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
            const SizedBox(height: 2),
            Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
            const SizedBox(height: 4),
            Text(stat, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
          ])),
          Icon(Icons.chevron_right, color: color.withOpacity(0.5)),
        ]),
      ),
    );
  }

  Widget _history(String t, String d, String xp, IconData i, Color c, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Icon(i, color: c, size: 20), const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
          Text(d, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(xp, style: const TextStyle(color: Color(0xFFFFD700), fontSize: 12, fontWeight: FontWeight.bold)),
          Text(time, style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 10)),
        ]),
      ]),
    );
  }
}
