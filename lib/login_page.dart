import 'package:flutter/material.dart';
import 'package:flutter_application_1/register_page.dart';
import 'api_service.dart';
import 'app_theme.dart';
import 'nav_shell.dart';
import 'models.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _submit() async {
    if (_user.text.trim().isEmpty || _pass.text.trim().isEmpty) {
      return _snack('Please fill in all fields');
    }
    setState(() => _loading = true);
    try {
      final r = await ApiService.login(_user.text.trim(), _pass.text.trim());
      if (!mounted) return;
      if (r['success'] == true) {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (_) => const NavShell()));
      } else {
        _snack(r['message'] ?? 'Login failed');
      }
    } catch (e) {
      _snack('Connection error');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ── Decorative top strip ──────────────────────────
          Container(
            width: double.infinity,
            color: kTerra,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 36,
              left: 28,
              right: 28,
              bottom: 36,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Wordmark
                Row(children: [
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.school_rounded,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'CAMPUS RECORDS',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white70,
                      letterSpacing: 2.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ]),
                const SizedBox(height: 28),
                const Text(
                  'Welcome back.',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    height: 1.1,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Sign in to manage your student records',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // ── Form card ─────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(28, 36, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label('Username'),
                  TextField(
                    controller: _user,
                    textInputAction: TextInputAction.next,
                    decoration:
                        const InputDecoration(hintText: 'Enter your username'),
                  ),
                  const SizedBox(height: 20),
                  _label('Password'),
                  TextField(
                    controller: _pass,
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      hintText: '••••••••',
                      suffixIcon: _eyeBtn(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  _loading
                      ? const Center(
                          child: CircularProgressIndicator(
                              color: kTerra, strokeWidth: 2))
                      : ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Sign In'),
                        ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Don't have an account? ",
                          style: TextStyle(color: kAsh, fontSize: 13)),
                      TextButton(
                        onPressed: () => Navigator.push(context,
                            MaterialPageRoute(
                                builder: (_) => const RegisterPage())),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Register'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(t,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, color: kInk)),
      );

  Widget _eyeBtn() => IconButton(
        icon: Icon(
          _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 19,
          color: kAsh,
        ),
        onPressed: () => setState(() => _obscure = !_obscure),
      );
}
