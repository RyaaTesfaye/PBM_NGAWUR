import 'package:flutter/material.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback onLoginSuccess;
  const LoginScreen({super.key, required this.onLoginSuccess});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with SingleTickerProviderStateMixin {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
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
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _login() async {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: const Text('Isi email dan password!'), backgroundColor: const Color(0xFFEF5350),
        behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))));
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 1200)); // Simulate API call
    setState(() => _loading = false);
    widget.onLoginSuccess();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: Stack(
        children: [
          // Background gradient
          Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
            gradient: RadialGradient(center: const Alignment(0, -0.5), radius: 1.2, colors: [
              const Color(0xFF1A237E).withOpacity(0.2), const Color(0xFF0D0D1A),
            ]),
          ))),
          // Particles
          ...List.generate(8, (i) => Positioned(
            left: (i * 53.0 + 30) % MediaQuery.of(context).size.width,
            top: (i * 89.0 + 60) % (MediaQuery.of(context).size.height * 0.4),
            child: Container(
              width: 3 + (i % 3) * 1.5, height: 3 + (i % 3) * 1.5,
              decoration: BoxDecoration(
                color: const Color(0xFF4FC3F7).withOpacity(0.2 + (i % 3) * 0.1),
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.3), blurRadius: 6)],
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
                  const SizedBox(height: 60),
                  // Logo
                  Container(
                    width: 90, height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [
                        const Color(0xFF4FC3F7).withOpacity(0.2), const Color(0xFF7C4DFF).withOpacity(0.15)]),
                      border: Border.all(color: const Color(0xFF4FC3F7).withOpacity(0.4), width: 2),
                      boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.15), blurRadius: 30)],
                    ),
                    child: const Icon(Icons.shield, color: Color(0xFF4FC3F7), size: 44),
                  ),
                  const SizedBox(height: 16),
                  const Text('FITQUEST', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 4)),
                  const SizedBox(height: 4),
                  Text('Welcome back, Warrior!', style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
                  const SizedBox(height: 40),

                  // Email field
                  _inputField(_emailCtrl, 'Email', Icons.email, false),
                  const SizedBox(height: 14),

                  // Password field
                  _inputField(_passCtrl, 'Password', Icons.lock, true),
                  const SizedBox(height: 8),

                  // Forgot password
                  Align(alignment: Alignment.centerRight, child: TextButton(
                    onPressed: () {},
                    child: Text('Lupa Password?', style: TextStyle(color: const Color(0xFF4FC3F7).withOpacity(0.7), fontSize: 12)),
                  )),
                  const SizedBox(height: 20),

                  // Login button
                  GestureDetector(
                    onTap: _loading ? null : _login,
                    child: Container(
                      width: double.infinity, height: 54,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF4FC3F7), Color(0xFF1976D2)]),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: const Color(0xFF4FC3F7).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 4))],
                      ),
                      child: Center(child: _loading
                        ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                        : const Text('LOGIN', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 2))),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Divider
                  Row(children: [
                    Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.06))),
                    Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('OR', style: TextStyle(color: Colors.white.withOpacity(0.25), fontSize: 11))),
                    Expanded(child: Container(height: 1, color: Colors.white.withOpacity(0.06))),
                  ]),
                  const SizedBox(height: 20),

                  // Social login
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _socialBtn(Icons.g_mobiledata, 'Google', const Color(0xFFEF5350)),
                    const SizedBox(width: 16),
                    _socialBtn(Icons.facebook, 'Facebook', const Color(0xFF42A5F5)),
                  ]),
                  const SizedBox(height: 30),

                  // Register link
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text("Belum punya akun? ", style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13)),
                    GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => RegisterScreen(onRegisterSuccess: widget.onLoginSuccess))),
                      child: const Text('Daftar', style: TextStyle(color: Color(0xFF4FC3F7), fontSize: 13, fontWeight: FontWeight.bold)),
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

  Widget _socialBtn(IconData icon, String label, Color color) {
    return GestureDetector(
      onTap: () => widget.onLoginSuccess(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}
