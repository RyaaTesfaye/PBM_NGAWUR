import 'package:flutter/material.dart';
import 'package:fitquest/app_shell.dart';
import 'widgets/top_status_bar.dart';
import 'widgets/level_streak_bar.dart';
import '../workout/pushup_screen.dart';
import '../workout/running_screen.dart';
import '../workout/reading_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: Column(
        children: [
          // ===== TOP: Background + Character centered =====
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset('assets/images/backgrounds/village.png', fit: BoxFit.cover),
                ),
                Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    stops: const [0.0, 0.2, 0.6, 1.0],
                    colors: [Colors.black.withOpacity(0.5), Colors.transparent, Colors.transparent, const Color(0xFF0D0D1A)],
                  ),
                ))),
                // Glow
                Positioned(bottom: 70, left: 0, right: 0, child: Center(
                  child: Container(width: 180, height: 180, decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.08), blurRadius: 60, spreadRadius: 30)],
                  )),
                )),
                // Character centered
                Positioned(bottom: 50, left: 0, right: 0, child: Center(
                  child: Image.asset('assets/images/characters/hero.png', height: 280, fit: BoxFit.contain),
                )),
                // Top bar
                SafeArea(bottom: false, child: const TopStatusBar()),
                // Level bar
                const Positioned(left: 0, right: 0, bottom: 0, child: LevelStreakBar()),
              ],
            ),
          ),
          // ===== BOTTOM: Quick Actions + Quests =====
          Expanded(
            flex: 4,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Adventure button (full width, prominent)
                _adventureBtn(context),
                const SizedBox(height: 12),
                // Quick action row: Inventory, Shop, Guild
                Row(children: [
                  _quickAction(context, Icons.backpack, 'Inventory', const Color(0xFFFF7043),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InventoryPage()))),
                  const SizedBox(width: 10),
                  _quickAction(context, Icons.store, 'Shop', const Color(0xFF7C4DFF),
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ShopPage()))),
                  const SizedBox(width: 10),
                  _quickAction(context, Icons.groups, 'Guild', const Color(0xFF42A5F5),
                    () => appShellKey.currentState?.switchTab(3)),
                ]),
                const SizedBox(height: 16),
                // Daily training header
                Row(children: [
                  const Text('DAILY TRAINING', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  const Spacer(),
                  Text('1/3 selesai', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
                ]),
                const SizedBox(height: 10),
                // 3 quest cards
                _questRow(context, Icons.fitness_center, 'Push Up 3 Set', '2/3 set', 0.66, const Color(0xFFEF5350), '+100 XP',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PushUpScreen()))),
                const SizedBox(height: 8),
                _questRow(context, Icons.directions_run, 'Lari 5 KM', '5/5 km ✓', 1.0, const Color(0xFF4CAF50), '+150 XP', null),
                const SizedBox(height: 8),
                _questRow(context, Icons.menu_book, 'Baca 30 Menit', '0/30 min', 0.0, const Color(0xFF42A5F5), '+80 XP',
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReadingScreen()))),
                const SizedBox(height: 16),
                // Daily tip card (replaces Event)
                _dailyTipCard(),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _adventureBtn(BuildContext ctx) {
    return GestureDetector(
      onTap: () => ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
        content: const Text('⚔️ Adventure akan diintegrasikan via Godot!'),
        backgroundColor: const Color(0xFF7C4DFF), behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      )),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF7C4DFF), Color(0xFF536DFE), Color(0xFF7C4DFF)]),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 4))],
          border: Border.all(color: Colors.white.withOpacity(0.15)),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.catching_pokemon, color: Colors.white, size: 24),
          const SizedBox(width: 10),
          const Text('⚔️ Adventure Mode', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
            child: const Text('PLAY', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ),
        ]),
      ),
    );
  }

  Widget _quickAction(BuildContext ctx, IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
        ]),
      ),
    ));
  }

  Widget _questRow(BuildContext ctx, IconData icon, String title, String progress, double prog, Color color, String xp, VoidCallback? onTap) {
    final done = prog >= 1.0;
    return GestureDetector(
      onTap: done ? null : onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(14),
          border: Border.all(color: done ? color.withOpacity(0.3) : Colors.white.withOpacity(0.04)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: TextStyle(color: done ? Colors.white54 : Colors.white, fontWeight: FontWeight.bold, fontSize: 13,
              decoration: done ? TextDecoration.lineThrough : null)),
            const SizedBox(height: 4),
            ClipRRect(borderRadius: BorderRadius.circular(3), child: LinearProgressIndicator(
              value: prog, minHeight: 5,
              backgroundColor: Colors.white.withOpacity(0.06), color: done ? color.withOpacity(0.4) : color,
            )),
          ])),
          const SizedBox(width: 10),
          Column(children: [
            Text(xp, style: TextStyle(color: const Color(0xFFFFD700), fontSize: 11, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            if (done) const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 20)
            else Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(gradient: LinearGradient(colors: [color, color.withOpacity(0.7)]), borderRadius: BorderRadius.circular(8)),
              child: const Text('Go', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
            ),
          ]),
        ]),
      ),
    );
  }

  Widget _dailyTipCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A2A3A), Color(0xFF1A1A2E)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.15)),
      ),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: const Color(0xFF4FC3F7).withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
          child: const Icon(Icons.lightbulb, color: Color(0xFFFFD700), size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('💡 Tips Hari Ini', style: TextStyle(color: Color(0xFFFFD700), fontSize: 12, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text('Konsistensi > Intensitas. Lakukan sedikit setiap hari, dan streak-mu akan meningkatkan semua stat!',
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 11)),
        ])),
      ]),
    );
  }
}

// ===================== INVENTORY PAGE =====================
class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      _Itm('HP Potion', 'Recover 50 HP', Icons.favorite, const Color(0xFFEF5350), 3, 'common'),
      _Itm('Stamina Drink', 'Recover 30 Stamina', Icons.flash_on, const Color(0xFF4CAF50), 5, 'common'),
      _Itm('XP Booster', '2x XP 1 jam', Icons.auto_awesome, const Color(0xFFFFD700), 1, 'rare'),
      _Itm('Iron Shield', 'Defense +20', Icons.shield, const Color(0xFF42A5F5), 1, 'rare'),
      _Itm('Focus Scroll', 'Focus +5 permanent', Icons.psychology, const Color(0xFF7C4DFF), 1, 'epic'),
      _Itm('Lucky Charm', 'Luck +3%', Icons.star, const Color(0xFFFFCA28), 2, 'common'),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text('Inventory', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16), itemCount: items.length,
        itemBuilder: (_, i) {
          final it = items[i];
          final rc = {'common': Colors.grey, 'rare': const Color(0xFF42A5F5), 'epic': const Color(0xFF7C4DFF)}[it.rarity] ?? Colors.grey;
          return Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(14),
              border: Border.all(color: rc.withOpacity(0.2))),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(
                color: it.color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                child: Icon(it.icon, color: it.color, size: 24)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(it.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(it.desc, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
                child: Text('x${it.qty}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
            ]),
          );
        },
      ),
    );
  }
}
class _Itm { final String name, desc, rarity; final IconData icon; final Color color; final int qty;
  const _Itm(this.name, this.desc, this.icon, this.color, this.qty, this.rarity); }

// ===================== SHOP PAGE =====================
class ShopPage extends StatelessWidget {
  const ShopPage({super.key});
  @override
  Widget build(BuildContext context) {
    final items = [
      _Sh('HP Potion', 'Recover 50 HP', Icons.favorite, const Color(0xFFEF5350), 100, 'gold'),
      _Sh('XP Booster', '2x XP 1 jam', Icons.auto_awesome, const Color(0xFFFFD700), 50, 'gem'),
      _Sh('Stamina Drink', '+30 Stamina', Icons.flash_on, const Color(0xFF4CAF50), 80, 'gold'),
      _Sh('Iron Sword', 'ATK +15', Icons.gpp_good, const Color(0xFFFF7043), 500, 'gold'),
      _Sh('Focus Scroll', 'Focus +5', Icons.psychology, const Color(0xFF7C4DFF), 30, 'gem'),
      _Sh('Lucky Ring', 'Luck +5%', Icons.star, const Color(0xFFFFCA28), 800, 'gold'),
    ];
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios), onPressed: () => Navigator.pop(context)),
        title: const Text('Shop', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 16), child: Row(children: [
            const Icon(Icons.monetization_on, color: Color(0xFFFFD700), size: 16),
            const SizedBox(width: 4),
            const Text('12,450', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(width: 12),
            const Icon(Icons.diamond, color: Color(0xFF64B5F6), size: 16),
            const SizedBox(width: 4),
            const Text('320', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
          ])),
        ]),
      body: ListView.builder(
        padding: const EdgeInsets.all(16), itemCount: items.length,
        itemBuilder: (_, i) {
          final s = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFF1A1A2E), borderRadius: BorderRadius.circular(14)),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(
                color: s.color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                child: Icon(s.icon, color: s.color, size: 24)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(s.desc, style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11)),
              ])),
              GestureDetector(
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('✅ ${s.name} dibeli!'), backgroundColor: const Color(0xFF4CAF50),
                  behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: s.currency == 'gem'
                      ? [const Color(0xFF42A5F5), const Color(0xFF1976D2)]
                      : [const Color(0xFFFFD700), const Color(0xFFFFA000)]),
                    borderRadius: BorderRadius.circular(10)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(s.currency == 'gem' ? Icons.diamond : Icons.monetization_on, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text('${s.price}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ]),
                ),
              ),
            ]),
          );
        },
      ),
    );
  }
}
class _Sh { final String name, desc, currency; final IconData icon; final Color color; final int price;
  const _Sh(this.name, this.desc, this.icon, this.color, this.price, this.currency); }
