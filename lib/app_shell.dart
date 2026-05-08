import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';
import 'screens/quest/quest_screen.dart';
import 'screens/workout/workout_hub_screen.dart';
import 'screens/social/leaderboard_screen.dart';
import 'screens/character/character_screen.dart';

final GlobalKey<AppShellState> appShellKey = GlobalKey<AppShellState>();

class AppShell extends StatefulWidget {
  final VoidCallback? onLogout;
  const AppShell({super.key, this.onLogout});
  @override
  AppShellState createState() => AppShellState();
}

class AppShellState extends State<AppShell> {
  int _currentIndex = 2; // Home is at center (index 2)

  void switchTab(int index) => setState(() => _currentIndex = index);

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const QuestScreen(),       // 0
      const WorkoutHubScreen(),  // 1
      const HomeScreen(),        // 2 (CENTER)
      const LeaderboardScreen(), // 3
      CharacterScreen(onLogout: widget.onLogout), // 4
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF0D0D1A),
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(0, Icons.auto_stories, 'Quests'),
                _navItem(1, Icons.fitness_center, 'Workout'),
                _homeBtn(),
                _navItem(3, Icons.leaderboard, 'Social'),
                _navItem(4, Icons.person, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _homeBtn() {
    final active = _currentIndex == 2;
    return GestureDetector(
      onTap: () => switchTab(2),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50, height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: active
                ? const LinearGradient(colors: [Color(0xFF4FC3F7), Color(0xFF1976D2)])
                : null,
              color: active ? null : const Color(0xFF1A1A2E),
              border: Border.all(color: active ? const Color(0xFF4FC3F7) : Colors.white.withOpacity(0.1), width: 2),
              boxShadow: active ? [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.35), blurRadius: 12)] : [],
            ),
            child: Icon(Icons.home_filled, color: active ? Colors.white : Colors.white38, size: 26),
          ),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final active = _currentIndex == index;
    return GestureDetector(
      onTap: () => switchTab(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: active ? const Color(0xFF4FC3F7) : Colors.white38, size: 22),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(
              color: active ? const Color(0xFF4FC3F7) : Colors.white38,
              fontSize: 10, fontWeight: active ? FontWeight.bold : FontWeight.normal,
            )),
            if (active) Container(
              margin: const EdgeInsets.only(top: 3), width: 16, height: 2,
              decoration: BoxDecoration(color: const Color(0xFF4FC3F7), borderRadius: BorderRadius.circular(1)),
            ),
          ],
        ),
      ),
    );
  }
}
