import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegisterSuccess;
  const RegisterScreen({super.key, required this.onRegisterSuccess});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> with SingleTickerProviderStateMixin {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;
  late AnimationController _fadeCtrl;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose();
    _passCtrl.dispose(); _confirmCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _register() async {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      _snack('Lengkapi semua field!', const Color(0xFFEF5350)); return;
    }
    if (_passCtrl.text != _confirmCtrl.text) {
      _snack('Password tidak cocok!', const Color(0xFFEF5350)); return;
    }
    if (_passCtrl.text.length < 6) {
      _snack('Password minimal 6 karakter!', const Color(0xFFEF5350)); return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() => _loading = false);
    _snack('✅ Akun berhasil dibuat! Selamat datang, ${_nameCtrl.text}!', const Color(0xFF4CAF50));
    await Future.delayed(const Duration(milliseconds: 800));
    widget.onRegisterSuccess();
  }

  void _snack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg), backgroundColor: color,
      behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: Stack(
        children: [
          // Background
          Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
            gradient: RadialGradient(center: const Alignment(0, -0.4), radius: 1.2, colors: [
              const Color(0xFF4A148C).withOpacity(0.15), const Color(0xFF0D0D1A),
            ]),
          ))),
          // Particles
          ...List.generate(6, (i) => Positioned(
            left: (i * 67.0 + 20) % MediaQuery.of(context).size.width,
            top: (i * 97.0 + 40) % (MediaQuery.of(context).size.height * 0.35),
            child: Container(
              width: 3 + (i % 3) * 1.5, height: 3 + (i % 3) * 1.5,
              decoration: BoxDecoration(
                color: const Color(0xFF7C4DFF).withOpacity(0.25 + (i % 3) * 0.1),
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.3), blurRadius: 6)],
              ),
            ),
          )),
          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeCtrl,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(children: [
                  const SizedBox(height: 30),
                  // Back button + title
                  Row(children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.arrow_back_ios_new, color: Colors.white54, size: 18),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // Icon
                  Container(
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [
                        const Color(0xFF7C4DFF).withOpacity(0.2), const Color(0xFF4FC3F7).withOpacity(0.15)]),
                      border: Border.all(color: const Color(0xFF7C4DFF).withOpacity(0.4), width: 2),
                      boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.15), blurRadius: 30)],
                    ),
                    child: const Icon(Icons.person_add, color: Color(0xFF7C4DFF), size: 38),
                  ),
                  const SizedBox(height: 14),
                  const Text('CREATE ACCOUNT', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 3)),
                  const SizedBox(height: 4),
                  Text('Mulai petualanganmu!', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
                  const SizedBox(height: 30),

                  // Name
                  _inputField(_nameCtrl, 'Nama Karakter', Icons.badge, false),
                  const SizedBox(height: 12),

                  // Email
                  _inputField(_emailCtrl, 'Email', Icons.email, false),
                  const SizedBox(height: 12),

                  // Password
                  _inputField(_passCtrl, 'Password', Icons.lock, true),
                  const SizedBox(height: 12),

                  // Confirm
                  _inputField(_confirmCtrl, 'Konfirmasi Password', Icons.lock_outline, true),
                  const SizedBox(height: 6),
                  Align(alignment: Alignment.centerLeft, child: Text(
                    'Min. 6 karakter', style: TextStyle(color: Colors.white.withOpacity(0.2), fontSize: 11))),
                  const SizedBox(height: 24),

                  // Register button
                  GestureDetector(
                    onTap: _loading ? null : _register,
                    child: Container(
                      width: double.infinity, height: 54,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF7C4DFF), Color(0xFF536DFE)]),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: const Color(0xFF7C4DFF).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4))],
                      ),
                      child: Center(child: _loading
                        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                        : const Text('DAFTAR', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2))),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Login link
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("Sudah punya akun? ", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text('Login', style: TextStyle(color: Color(0xFF7C4DFF), fontSize: 13, fontWeight: FontWeight.bold)),
                    ),
                  ]),
                  const SizedBox(height: 30),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField(TextEditingController ctrl, String hint, IconData icon, bool isPassword) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: TextField(
        controller: ctrl,
        obscureText: isPassword ? _obscure : false,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint, hintStyle: TextStyle(color: Colors.white.withOpacity(0.25)),
          prefixIcon: Icon(icon, color: Colors.white.withOpacity(0.3), size: 20),
          suffixIcon: isPassword
            ? IconButton(
                icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility, color: Colors.white.withOpacity(0.3), size: 20),
                onPressed: () => setState(() => _obscure = !_obscure))
            : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }
}
