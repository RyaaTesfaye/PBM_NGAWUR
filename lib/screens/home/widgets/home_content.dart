import 'package:flutter/material.dart';

class HomeContent extends StatelessWidget {
  final int counter;
  const HomeContent({super.key, required this.counter});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- HEADER INFO (Nama & Rank Singkat) ---
          _buildMinimalHeader(),
          const SizedBox(height: 20),

          // --- KARTU STATISTIK UTAMA (Glassmorphism Style) ---
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E).withOpacity(0.85),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
                BoxShadow(
                  color: Colors.blueAccent.withOpacity(0.1),
                  blurRadius: 40,
                  spreadRadius: -10,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  context,
                  Icons.directions_run_rounded,
                  "$counter",
                  "KM LARI",
                  const Color(0xFF4CAF50),
                ),
                Container(height: 40, width: 1, color: Colors.white10),
                _buildStatItem(
                  context,
                  Icons.local_fire_department_rounded,
                  "${counter * 50}",
                  "KALORI",
                  const Color(0xFFFF7043),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // --- TODAY'S TASKS SECTION ---
          const Text(
            "TODAY'S TASKS",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 15),

          _buildTaskItem(
            icon: Icons.directions_walk,
            title: "Lari 5 KM",
            subtitle: "Track lari minimal 5 KM",
            progress: 1.0,
            xp: 150,
            isDone: true,
          ),
          _buildTaskItem(
            icon: Icons.fitness_center,
            title: "Push Up 3 Set",
            subtitle: "Lakukan push up 3 set",
            progress: 0.6,
            xp: 100,
            isDone: false,
          ),
        ],
      ),
    );
  }

  Widget _buildMinimalHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome back,",
              style: TextStyle(color: Colors.white60, fontSize: 14),
            ),
            Text(
              "Ahmad",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.amber.withOpacity(0.5)),
          ),
          child: const Row(
            children: [
              Icon(Icons.stars, color: Colors.amber, size: 18),
              SizedBox(width: 4),
              Text(
                "LV 24",
                style: TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTaskItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required double progress,
    required int xp,
    required bool isDone,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                isDone ? Colors.green.withOpacity(0.2) : Colors.white10,
            child: Icon(icon, color: isDone ? Colors.green : Colors.white70),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.white10,
                  color: isDone ? Colors.green : Colors.blueAccent,
                  minHeight: 4,
                  borderRadius: BorderRadius.circular(2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Column(
            children: [
              Text(
                "XP $xp",
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 5),
              Icon(
                isDone ? Icons.check_circle : Icons.arrow_forward_ios,
                color: isDone ? Colors.green : Colors.white24,
                size: 20,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
