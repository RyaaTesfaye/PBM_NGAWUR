import 'package:flutter/material.dart';
import 'dart:math';

class CharacterScreen extends StatelessWidget {
  final VoidCallback? onLogout;
  const CharacterScreen({super.key, this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
              Row(children: [
                const Icon(Icons.person, color: Color(0xFF4FC3F7), size: 28),
                const SizedBox(width: 10),
                const Text('Character Profile', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const Spacer(),
                GestureDetector(
                  onTap: () => _showSettings(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.settings, color: Colors.white38, size: 20),
                  ),
                ),
              ]),
              const SizedBox(height: 20),

              // Avatar card
              _buildAvatarCard(),
              const SizedBox(height: 16),

              // Stats card
              _buildStatsCard(),
              const SizedBox(height: 16),

              // Title collection
              _buildTitleSection(),
              const SizedBox(height: 16),

              // Achievements
              _buildAchievements(),
              const SizedBox(height: 16),

              // Logout button
              GestureDetector(
                onTap: () => _confirmLogout(context),
                child: Container(
                  width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF5350).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFEF5350).withOpacity(0.2)),
                  ),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.logout, color: Color(0xFFEF5350), size: 20),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: Color(0xFFEF5350), fontSize: 14, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),
              const SizedBox(height: 8),
              Text('FitQuest v1.0.0', style: TextStyle(color: Colors.white.withOpacity(0.15), fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          const Text('Settings', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _settingTile(Icons.edit, 'Edit Profile', Colors.white54),
          _settingTile(Icons.notifications, 'Notifications', Colors.white54),
          _settingTile(Icons.language, 'Language', Colors.white54),
          _settingTile(Icons.info_outline, 'About', Colors.white54),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () { Navigator.pop(context); _confirmLogout(context); },
            child: _settingTile(Icons.logout, 'Logout', const Color(0xFFEF5350)),
          ),
          const SizedBox(height: 12),
        ]),
      ),
    );
  }

  Widget _settingTile(IconData icon, String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(icon, color: color, size: 20), const SizedBox(width: 12),
        Text(label, style: TextStyle(color: color, fontSize: 14)),
        const Spacer(),
        Icon(Icons.chevron_right, color: color.withOpacity(0.3), size: 20),
      ]),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: const Color(0xFF1A1A2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Logout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      content: const Text('Yakin ingin logout?', style: TextStyle(color: Colors.white54)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('Batal', style: TextStyle(color: Colors.white38))),
        TextButton(onPressed: () { Navigator.pop(context); onLogout?.call(); },
          child: const Text('Logout', style: TextStyle(color: Color(0xFFEF5350), fontWeight: FontWeight.bold))),
      ],
    ));
  }

  Widget _buildAvatarCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A1A2E), Color(0xFF1E2747)]),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          // Avatar
          Stack(
            children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFFD700), width: 3),
                  image: const DecorationImage(image: AssetImage('assets/profile/pp.jpg'), fit: BoxFit.cover),
                ),
              ),
              Positioned(
                bottom: 0, right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt, color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Aoi', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text('[Iron Will]', style: TextStyle(color: Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              Row(children: [
                _miniStat('Level', '24', const Color(0xFF4FC3F7)),
                const SizedBox(width: 12),
                _miniStat('Power', '1,560', const Color(0xFFFF7043)),
                const SizedBox(width: 12),
                _miniStat('Rank', '#12', const Color(0xFFFFD700)),
              ]),
            ],
          )),
        ],
      ),
    );
  }

  Widget _miniStat(String label, String value, Color color) {
    return Column(children: [
      Text(value, style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold)),
      Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
    ]);
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('CHARACTER STATS', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 16),
          _statBar('Strength', 78, const Color(0xFFEF5350), Icons.fitness_center, 'Workout & Push-up'),
          _statBar('Focus', 52, const Color(0xFF42A5F5), Icons.psychology, 'Belajar & Produktivitas'),
          _statBar('Endurance', 65, const Color(0xFF66BB6A), Icons.local_fire_department, 'Streak Konsistensi'),
          _statBar('Agility', 43, const Color(0xFFFFCA28), Icons.directions_run, 'Lari & GPS Tracking'),
          const SizedBox(height: 12),
          // Battle stats derived
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03), borderRadius: BorderRadius.circular(12),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _derivedStat('ATK', '195', const Color(0xFFEF5350)),
              _derivedStat('DEF', '117', const Color(0xFF42A5F5)),
              _derivedStat('SPD', '64', const Color(0xFFFFCA28)),
              _derivedStat('SKL', '156', const Color(0xFF7C4DFF)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _statBar(String name, int value, Color color, IconData icon, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(name, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold)),
            const Spacer(),
            Text('$value', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            Text(' / 100', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11)),
          ]),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / 100, minHeight: 8,
              backgroundColor: color.withOpacity(0.1), color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 9)),
        ],
      ),
    );
  }

  Widget _derivedStat(String label, String value, Color color) {
    return Column(children: [
      Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10, fontWeight: FontWeight.bold)),
      Text(value, style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
    ]);
  }

  Widget _buildTitleSection() {
    final titles = [
      ('Iron Will', 'Streak 100 hari', true, 'legendary'),
      ('The Beginning', 'Streak 3 hari', true, 'common'),
      ('Iron Fist', '100 push-up', true, 'rare'),
      ('Unbroken', 'Streak 30 hari', true, 'epic'),
      ('Dungeon Crawler', 'Clear 1 dungeon', false, 'rare'),
      ('Arise', 'Login jam 3 pagi', false, 'legendary'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            const Text('TITLE COLLECTION', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const Spacer(),
            Text('${titles.where((t) => t.$3).length}/${titles.length}', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 12)),
          ]),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: titles.map((t) => _titleChip(t.$1, t.$2, t.$3, t.$4)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _titleChip(String name, String desc, bool unlocked, String rarity) {
    final colors = {
      'common': Colors.grey, 'rare': const Color(0xFF42A5F5),
      'epic': const Color(0xFF7C4DFF), 'legendary': const Color(0xFFFFD700),
    };
    final c = colors[rarity] ?? Colors.grey;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: unlocked ? c.withOpacity(0.1) : Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: unlocked ? c.withOpacity(0.4) : Colors.white.withOpacity(0.05)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(unlocked ? Icons.stars : Icons.lock, color: unlocked ? c : Colors.white24, size: 14),
        const SizedBox(width: 4),
        Text('[$name]', style: TextStyle(
          color: unlocked ? c : Colors.white24, fontSize: 11, fontWeight: FontWeight.bold,
        )),
      ]),
    );
  }

  Widget _buildAchievements() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('QUICK STATS', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 12),
          Row(children: [
            _achieveCard('Total XP', '12,450', Icons.star, const Color(0xFFFFD700)),
            const SizedBox(width: 10),
            _achieveCard('Streak', '15 days', Icons.local_fire_department, const Color(0xFFFF7043)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            _achieveCard('Push-ups', '1,230', Icons.fitness_center, const Color(0xFFEF5350)),
            const SizedBox(width: 10),
            _achieveCard('KM Run', '87.5', Icons.directions_run, const Color(0xFF4CAF50)),
          ]),
        ],
      ),
    );
  }

  Widget _achieveCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.15)),
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
          ]),
        ]),
      ),
    );
  }
}
