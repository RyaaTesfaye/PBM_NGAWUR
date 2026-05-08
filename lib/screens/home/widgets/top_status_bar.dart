import 'package:flutter/material.dart';

/// Top bar: Avatar info + Resource counters
class TopStatusBar extends StatelessWidget {
  const TopStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          // Avatar + Name + Level
          _buildAvatarInfo(),
          const Spacer(),
          // Resources
          _buildResourceChip(Icons.flash_on, const Color(0xFF4CAF50), '120/120', const Color(0xFF1A2A1A)),
          const SizedBox(width: 6),
          _buildResourceChip(Icons.monetization_on, const Color(0xFFFFD700), '12,450', const Color(0xFF2A2A1A)),
          const SizedBox(width: 6),
          _buildResourceChip(Icons.diamond, const Color(0xFF64B5F6), '320', const Color(0xFF1A1A2A)),
        ],
      ),
    );
  }

  Widget _buildAvatarInfo() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E).withOpacity(0.9),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFF3A3A5E), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFFD700), width: 2),
              image: const DecorationImage(image: AssetImage('assets/profile/pp.jpg'), fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Aoi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
              const Text('Level 24', style: TextStyle(color: Color(0xFF4FC3F7), fontSize: 10, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              SizedBox(
                width: 70,
                child: Stack(children: [
                  Container(height: 6, decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(3))),
                  FractionallySizedBox(widthFactor: 0.625, child: Container(height: 6, decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    gradient: const LinearGradient(colors: [Color(0xFF4CAF50), Color(0xFF81C784)]),
                  ))),
                ]),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildResourceChip(IconData icon, Color iconColor, String value, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.8), borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: iconColor, size: 13),
        const SizedBox(width: 3),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
      ]),
    );
  }
}
