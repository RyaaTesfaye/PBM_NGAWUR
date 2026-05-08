import 'package:flutter/material.dart';

/// Right side panel: Power stats only (Bronze III removed)
class StatsPanel extends StatelessWidget {
  const StatsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildStatsCard(),
        const SizedBox(height: 10),
        _buildDailyBonus(),
      ],
    );
  }

  Widget _buildStatsCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E).withOpacity(0.92),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF3A3A5E), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFFFFD700), size: 14),
              const SizedBox(width: 4),
              Text('Power', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
            ],
          ),
          const Text('1,560', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.3)),
          const SizedBox(height: 6),
          _statRow(Icons.favorite, 'HP', '850 / 850', const Color(0xFFEF5350)),
          const SizedBox(height: 4),
          _statRow(Icons.flash_on, 'Stamina', '120 / 120', const Color(0xFF4CAF50)),
          const SizedBox(height: 4),
          _statRow(Icons.shield, 'Defense', '210', const Color(0xFF64B5F6)),
          const SizedBox(height: 4),
          _statRow(Icons.star, 'Luck', '15%', const Color(0xFFFFD700)),
        ],
      ),
    );
  }

  Widget _statRow(IconData icon, String label, String value, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 12),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600)),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildDailyBonus() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2A1A).withOpacity(0.9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF4CAF50).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.card_giftcard, color: Color(0xFF4CAF50), size: 16),
          ),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Daily Bonus', style: TextStyle(color: Color(0xFF4CAF50), fontSize: 10, fontWeight: FontWeight.bold)),
              Row(children: [
                const Icon(Icons.timer, color: Colors.white38, size: 10),
                const SizedBox(width: 2),
                Text('12:45:30', style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 9)),
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
