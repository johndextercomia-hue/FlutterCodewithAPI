import 'package:flutter/material.dart';
import 'api_service.dart';
import 'app_theme.dart';
import 'nav_shell.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _first = TextEditingController();
  final _last  = TextEditingController();
  final _user  = TextEditingController();
  final _pass  = TextEditingController();
  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _first.dispose(); _last.dispose();
    _user.dispose();  _pass.dispose();
    super.dispose();
  }

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _submit() async {
    if ([_first, _last, _user, _pass].any((c) => c.text.trim().isEmpty)) {
      return _snack('Please fill in all fields');
    }
    setState(() => _loading = true);
    try {
      final r = await ApiService.register(
          _first.text.trim(), _last.text.trim(),
          _user.text.trim(),  _pass.text.trim());
      if (!mounted) return;
      if (r['success'] == true) {
        _snack(r['message'] ?? 'Account created!');
        final login = await ApiService.login(
            _user.text.trim(), _pass.text.trim());
        if (mounted && login['success'] == true) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const NavShell()),
            (_) => false,
          );
        }
      } else {
        _snack(r['message'] ?? 'Registration failed');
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
          // ── Terracotta header ─────────────────────────────
          Container(
            width: double.infinity,
            color: kForest,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 20,
              left: 28, right: 28, bottom: 28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_rounded,
                      color: Colors.white70, size: 22),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Create account.',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Join Campus Records today',
                  style: TextStyle(fontSize: 14, color: Colors.white60),
                ),
              ],
            ),
          ),

          // ── Form ─────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Step label
                  _step('01', 'Personal Info'),
                  const SizedBox(height: 16),
                  Row(children: [
                    Expanded(child: _field('First name', _first)),
                    const SizedBox(width: 12),
                    Expanded(child: _field('Last name', _last)),
                  ]),
                  const SizedBox(height: 28),
                  _step('02', 'Account Details'),
                  const SizedBox(height: 16),
                  _field('Username', _user),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _pass,
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: '••••••••',
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 19, color: kAsh,
                        ),
                        onPressed: () =>
                            setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  _loading
                      ? const Center(
                          child: CircularProgressIndicator(
                              color: kTerra, strokeWidth: 2))
                      : ElevatedButton(
                          onPressed: _submit,
                          child: const Text('Create Account'),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _step(String num, String label) => Row(children: [
        Container(
          width: 26, height: 26,
          decoration: const BoxDecoration(
            color: kTerraLight,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(num,
              style: const TextStyle(
                  fontSize: 10, color: kTerra, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(width: 10),
        Text(label,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w700, color: kInk)),
      ]);

  Widget _field(String label, TextEditingController ctrl) => TextField(
        controller: ctrl,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(labelText: label),
      );
}
