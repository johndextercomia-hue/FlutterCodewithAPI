import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'student_page.dart';
import 'login_page.dart';

/// NavShell wraps the main content behind a bottom navigation bar.
/// New structural addition — neither v1 nor v2 had this.
class NavShell extends StatefulWidget {
  const NavShell({super.key});
  @override
  State<NavShell> createState() => _NavShellState();
}

class _NavShellState extends State<NavShell> {
  int _index = 0;

  static const _pages = <Widget>[
    StudentPage(),
    _AboutTab(),
  ];

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Each child page is responsible for its own AppBar
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: kStroke, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) {
            if (i == 2) return _logout();
            setState(() => _index = i);
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline_rounded),
              activeIcon: Icon(Icons.people_rounded),
              label: 'Students',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info_outline_rounded),
              activeIcon: Icon(Icons.info_rounded),
              label: 'About',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.logout_rounded),
              label: 'Sign out',
            ),
          ],
        ),
      ),
    );
  }
}

// ── Simple about tab ────────────────────────────────────────────────────────
class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kTerraLight,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: kTerra.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.school_rounded, color: kTerra, size: 36),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Campus Records',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: kInk)),
                      SizedBox(height: 2),
                      Text('Student management system',
                          style: TextStyle(fontSize: 13, color: kAsh)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            _row(Icons.people_rounded, 'Manage student records with ease'),
            _row(Icons.search_rounded, 'Search by name or ID'),
            _row(Icons.edit_rounded, 'Add, edit, and remove entries'),
            _row(Icons.lock_rounded, 'Secure login & registration'),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 18, color: kTerra),
            const SizedBox(width: 14),
            Text(text, style: const TextStyle(fontSize: 14, color: kInk)),
          ],
        ),
      );
}
