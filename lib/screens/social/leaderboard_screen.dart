import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  final _users = const [
    _U(1, 'ShadowBlade', 52, '[Monarch]', 'legendary'),
    _U(2, 'NovaStrike', 48, '[Eternal Flame]', 'legendary'),
    _U(3, 'FrostByte', 45, '[Conqueror]', 'epic'),
    _U(4, 'ThunderX', 40, '[Iron Will]', 'epic'),
    _U(5, 'BlazeKing', 38, '[Unbroken]', 'rare'),
    _U(6, 'StormRider', 35, '[Iron Fist]', 'rare'),
    _U(7, 'Phoenix', 32, '[Blazer]', 'rare'),
    _U(8, 'DragonSlayer', 30, '[The Beginning]', 'common'),
    _U(12, 'Aoi', 24, '[Iron Will]', 'legendary'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 0), child: Row(children: [
          const Icon(Icons.leaderboard, color: Color(0xFFFFD700), size: 28),
          const SizedBox(width: 10),
          const Text('Leaderboard', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GuildScreen())),
            child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF7C4DFF), Color(0xFF536DFE)]),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.3), blurRadius: 8)]),
              child: const Row(children: [
                Icon(Icons.groups, color: Colors.white, size: 16), SizedBox(width: 4),
                Text('Guild', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ])),
          ),
        ])),
        const SizedBox(height: 16),

        // Podium
        _buildPodium(),
        const SizedBox(height: 16),

        // Ranking header
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Row(children: [
          const Text('RANKING', style: TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const Spacer(),
          Text('By Level', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11)),
        ])),
        const SizedBox(height: 8),

        Expanded(child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: _users.length - 3,
          itemBuilder: (_, i) => _row(_users[i + 3]),
        )),
      ])),
    );
  }

  Widget _buildPodium() {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _podium(_users[1], 2, 75, const Color(0xFFC0C0C0)),
        _podium(_users[0], 1, 95, const Color(0xFFFFD700)),
        _podium(_users[2], 3, 60, const Color(0xFFCD7F32)),
      ],
    ));
  }

  Widget _podium(_U u, int rank, double h, Color color) {
    return Expanded(child: Column(children: [
      // Crown for #1
      if (rank == 1) const Icon(Icons.workspace_premium, color: Color(0xFFFFD700), size: 24)
      else const SizedBox(height: 24),
      const SizedBox(height: 4),
      Container(
        width: rank == 1 ? 60 : 48, height: rank == 1 ? 60 : 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle, color: color.withOpacity(0.15),
          border: Border.all(color: color, width: 2.5),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 12)],
        ),
        child: Center(child: Text(u.name[0], style: TextStyle(
          color: color, fontWeight: FontWeight.bold, fontSize: rank == 1 ? 22 : 18))),
      ),
      const SizedBox(height: 6),
      Text(u.name, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
        overflow: TextOverflow.ellipsis),
      const SizedBox(height: 2),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
        child: Text('Lv.${u.level}', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
      const SizedBox(height: 6),
      Container(height: h, width: 56, decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [color.withOpacity(0.3), color.withOpacity(0.08)]),
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
        border: Border.all(color: color.withOpacity(0.3)),
      ), child: Center(child: Text('#$rank', style: TextStyle(
        color: color, fontSize: 20, fontWeight: FontWeight.bold)))),
    ]));
  }

  Widget _row(_U u) {
    final rc = {'common': Colors.grey, 'rare': const Color(0xFF42A5F5),
      'epic': const Color(0xFF7C4DFF), 'legendary': const Color(0xFFFFD700)}[u.rarity] ?? Colors.grey;
    final isMe = u.name == 'Aoi';
    return Container(
      margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isMe ? const Color(0xFF4FC3F7).withOpacity(0.08) : const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(14),
        border: isMe ? Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.3)) : null),
      child: Row(children: [
        SizedBox(width: 30, child: Text('#${u.rank}', style: TextStyle(
          color: Colors.white.withOpacity(0.5), fontSize: 14, fontWeight: FontWeight.bold))),
        Container(width: 38, height: 38, decoration: BoxDecoration(
          shape: BoxShape.circle, color: Colors.white.withOpacity(0.08),
          border: Border.all(color: isMe ? const Color(0xFF4FC3F7).withOpacity(0.4) : Colors.white.withOpacity(0.08))),
          child: Center(child: Text(u.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(u.name, style: TextStyle(color: isMe ? const Color(0xFF4FC3F7) : Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            if (isMe) const Text(' (You)', style: TextStyle(color: Color(0xFF4FC3F7), fontSize: 10)),
          ]),
          Text(u.title, style: TextStyle(color: rc, fontSize: 10, fontWeight: FontWeight.bold)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
          child: Text('Lv.${u.level}', style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
        ),
      ]),
    );
  }
}

class _U {
  final int rank, level; final String name, title, rarity;
  const _U(this.rank, this.name, this.level, this.title, this.rarity);
}

// ===================== GUILD SCREEN (PRETTIER) =====================
class GuildScreen extends StatelessWidget {
  const GuildScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text('Guild', style: TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(padding: const EdgeInsets.all(20), physics: const BouncingScrollPhysics(), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Guild banner
          Container(
            width: double.infinity, padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [Color(0xFF2E1A47), Color(0xFF1A1A3E), Color(0xFF1A2A3E)]),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.3)),
              boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.1), blurRadius: 20)],
            ),
            child: Column(children: [
              // Guild emblem
              Container(
                width: 72, height: 72, decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(colors: [const Color(0xFF7C4DFF).withOpacity(0.3), const Color(0xFF536DFE).withOpacity(0.1)]),
                  border: Border.all(color: const Color(0xFF7C4DFF), width: 2),
                  boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.3), blurRadius: 16)],
                ),
                child: const Icon(Icons.shield, color: Color(0xFF7C4DFF), size: 36),
              ),
              const SizedBox(height: 12),
              const Text('Phoenix Rising', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              Text('"From ashes, we rise stronger"', style: TextStyle(
                color: Colors.white.withOpacity(0.4), fontSize: 12, fontStyle: FontStyle.italic)),
              const SizedBox(height: 16),
              // Stats
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(14)),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  _gStat('Members', '12/20', const Color(0xFF4FC3F7), Icons.people),
                  _gStat('Guild Lv', '8', const Color(0xFFFFD700), Icons.star),
                  _gStat('Rank', '#5', const Color(0xFFFF7043), Icons.leaderboard),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 24),

          // Guild perks
          const Text('GUILD PERKS', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 10),
          Row(children: [
            _perk(Icons.auto_awesome, '+10% XP', const Color(0xFFFFD700)),
            const SizedBox(width: 8),
            _perk(Icons.shield, '+5 DEF', const Color(0xFF42A5F5)),
            const SizedBox(width: 8),
            _perk(Icons.local_fire_department, 'Streak Shield', const Color(0xFFFF7043)),
          ]),
          const SizedBox(height: 24),

          // Members
          Row(children: [
            const Text('MEMBERS', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const Spacer(),
            Text('12/20', style: TextStyle(color: Colors.white.withOpacity(0.3), fontSize: 11)),
          ]),
          const SizedBox(height: 10),
          ...[
            _M('ShadowBlade', 52, 'Leader', const Color(0xFFFFD700)),
            _M('NovaStrike', 48, 'Officer', const Color(0xFF7C4DFF)),
            _M('Aoi', 24, 'Member', const Color(0xFF4FC3F7)),
            _M('FrostByte', 45, 'Officer', const Color(0xFF7C4DFF)),
            _M('ThunderX', 40, 'Member', Colors.white54),
          ].map((m) => _memberCard(m)),

          const SizedBox(height: 24),

          // Guild Feed
          const Text('GUILD FEED', style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 10),
          _feedPost('🏆', 'Aoi', 'Menyelesaikan Daily Quest: Push Up 3 Set!', '2 jam lalu', const Color(0xFFEF5350)),
          _feedPost('🏃', 'NovaStrike', 'Lari 10 km! Personal record baru! 🎉', '5 jam lalu', const Color(0xFF4CAF50)),
          _feedPost('⚔️', 'ShadowBlade', 'Guild quest selesai. GG semua!', 'Kemarin', const Color(0xFF7C4DFF)),
          _feedPost('📖', 'FrostByte', 'Membaca 2 jam non-stop. Focus +10!', 'Kemarin', const Color(0xFF42A5F5)),
        ]),
      ),
    );
  }

  Widget _gStat(String label, String value, Color color, IconData icon) => Column(children: [
    Icon(icon, color: color, size: 20),
    const SizedBox(height: 4),
    Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
    Text(label, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10)),
  ]);

  Widget _perk(IconData icon, String label, Color color) => Expanded(child: Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14),
      border: Border.all(color: color.withOpacity(0.15))),
    child: Column(children: [
      Icon(icon, color: color, size: 22),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    ]),
  ));

  Widget _memberCard(_M m) => Container(
    margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: m.name == 'Aoi' ? const Color(0xFF4FC3F7).withOpacity(0.06) : const Color(0xFF1A1A2E),
      borderRadius: BorderRadius.circular(14),
      border: m.name == 'Aoi' ? Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.2)) : null),
    child: Row(children: [
      Container(width: 40, height: 40, decoration: BoxDecoration(
        shape: BoxShape.circle, color: Colors.white.withOpacity(0.08),
        border: Border.all(color: m.roleColor.withOpacity(0.4))),
        child: Center(child: Text(m.name[0], style: TextStyle(color: m.roleColor, fontWeight: FontWeight.bold, fontSize: 16)))),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(m.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
          if (m.name == 'Aoi') const Text(' (You)', style: TextStyle(color: Color(0xFF4FC3F7), fontSize: 10)),
        ]),
        Text(m.role, style: TextStyle(color: m.roleColor, fontSize: 10, fontWeight: FontWeight.bold)),
      ])),
      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
        child: Text('Lv.${m.level}', style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold))),
    ]),
  );

  Widget _feedPost(String emoji, String user, String msg, String time, Color accent) => Container(
    margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(14),
      border: Border.all(color: accent.withOpacity(0.08))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        Text(emoji, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 8),
        Text(user, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
        const Spacer(),
        Text(time, style: TextStyle(color: Colors.white.withOpacity(0.25), fontSize: 10)),
      ]),
      const SizedBox(height: 6),
      Text(msg, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 12)),
    ]),
  );
}

class _M { final String name, role; final int level; final Color roleColor;
  const _M(this.name, this.level, this.role, this.roleColor); }
