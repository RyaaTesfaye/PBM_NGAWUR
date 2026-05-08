import 'package:flutter/material.dart';
import 'package:fitquest/app_shell.dart';

/// Left side floating menu with navigation
class SideMenuButtons extends StatelessWidget {
  const SideMenuButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _btn(context, Icons.auto_stories, 'Quest', 1),
          const SizedBox(height: 8),
          _btn(context, Icons.fitness_center, 'Workout', 2),
          const SizedBox(height: 8),
          _btn(context, Icons.leaderboard, 'Social', 3),
        ],
      ),
    );
  }

  Widget _btn(BuildContext context, IconData icon, String label, int tabIndex) {
    return GestureDetector(
      onTap: () => appShellKey.currentState?.switchTab(tabIndex),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E).withOpacity(0.85),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF3A3A5E), width: 1),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 6, offset: const Offset(0, 3))],
        ),
        child: Column(children: [
          Icon(icon, color: const Color(0xFFFFD700), size: 24),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.w500)),
        ]),
      ),
    );
  }
}
