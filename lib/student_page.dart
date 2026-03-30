import 'package:flutter/material.dart';
import 'api_service.dart';
import 'models.dart';
import 'app_theme.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});
  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  List<Student> _all = [];
  List<Student> _shown = [];
  bool _loading = true;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
    _search.addListener(() => _filter(_search.text));
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    _all   = await ApiService.getStudents();
    _shown = List.of(_all);
    setState(() => _loading = false);
  }

  void _filter(String q) => setState(() {
        _shown = q.isEmpty
            ? List.of(_all)
            : _all
                .where((s) =>
                    s.name.toLowerCase().contains(q.toLowerCase()) ||
                    s.id.toLowerCase().contains(q.toLowerCase()))
                .toList();
      });

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _openSheet({Student? s}) async {
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _StudentSheet(student: s),
    );
    if (ok == true) _load();
  }

  Future<void> _delete(Student s) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: kPaper,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Remove student?',
            style: TextStyle(
                fontWeight: FontWeight.w700, fontSize: 17, color: kInk)),
        content: Text(
          '"${s.name}" will be permanently removed from the roster.',
          style: const TextStyle(color: kAsh, fontSize: 13, height: 1.5),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: kDanger),
            child: const Text('Remove',
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      final success = await ApiService.deleteStudent(s.id);
      if (success) _load(); else _snack('Failed to remove student');
    }
  }

  // ── palette for initials avatar ────────────────────────────
  static const _avatarColors = [
    Color(0xFFB85C3A), Color(0xFF2D5016), Color(0xFF3A5C8A),
    Color(0xFF7A4B8A), Color(0xFF8A6B2D),
  ];

  Color _avatarColor(String id) =>
      _avatarColors[id.hashCode.abs() % _avatarColors.length];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Students'),
            Text(
              '${_all.length} enrolled',
              style: const TextStyle(
                  fontSize: 11, color: kAsh, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // ── Search bar ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                hintText: 'Search name or ID…',
                prefixIcon:
                    const Icon(Icons.search_rounded, size: 20, color: kAsh),
                suffixIcon: _search.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, size: 18, color: kAsh),
                        onPressed: () {
                          _search.clear();
                          _filter('');
                        },
                      )
                    : null,
              ),
            ),
          ),

          // ── Count chip row ──────────────────────────────
          if (!_loading && _search.text.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Chip(
                  label: Text(
                      '${_shown.length} of ${_all.length} results'),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
              ),
            ),

          const Divider(),

          // ── List ─────────────────────────────────────
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                        color: kTerra, strokeWidth: 2))
                : _shown.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.person_search_rounded,
                                size: 48,
                                color: kStroke),
                            const SizedBox(height: 12),
                            Text(
                              _search.text.isEmpty
                                  ? 'No students yet.\nTap + to add one.'
                                  : 'No matches found.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: kAsh, fontSize: 14, height: 1.6),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        color: kTerra,
                        onRefresh: _load,
                        child: ListView.separated(
                          padding:
                              const EdgeInsets.fromLTRB(16, 8, 16, 100),
                          itemCount: _shown.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (_, i) {
                            final s = _shown[i];
                            return Container(
                              decoration: BoxDecoration(
                                color: kPaper,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: kStroke),
                              ),
                              child: ListTile(
                                contentPadding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 6),
                                leading: CircleAvatar(
                                  radius: 22,
                                  backgroundColor: _avatarColor(s.id),
                                  child: Text(
                                    s.initials,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                title: Text(s.name,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: kInk)),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Text('ID · ${s.id}',
                                      style: const TextStyle(
                                          fontSize: 12, color: kAsh)),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _iconBtn(Icons.edit_outlined, kAsh,
                                        () => _openSheet(s: s)),
                                    _iconBtn(Icons.delete_outline_rounded,
                                        kDanger, () => _delete(s)),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openSheet(),
        icon: const Icon(Icons.person_add_rounded, size: 20),
        label: const Text('Add Student',
            style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                letterSpacing: 0.2)),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color, VoidCallback onTap) =>
      IconButton(
          icon: Icon(icon, size: 20, color: color), onPressed: onTap);
}

// ── Student bottom sheet ──────────────────────────────────────────────────
class _StudentSheet extends StatefulWidget {
  final Student? student;
  const _StudentSheet({this.student});
  @override
  State<_StudentSheet> createState() => _StudentSheetState();
}

class _StudentSheetState extends State<_StudentSheet> {
  late final TextEditingController _id;
  late final TextEditingController _name;
  bool _saving = false;

  bool get _isEdit => widget.student != null;

  @override
  void initState() {
    super.initState();
    _id   = TextEditingController(text: widget.student?.id   ?? '');
    _name = TextEditingController(text: widget.student?.name ?? '');
  }

  @override
  void dispose() {
    _id.dispose();
    _name.dispose();
    super.dispose();
  }

  void _snack(String m) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    final id = _id.text.trim(), name = _name.text.trim();
    if (id.isEmpty || name.isEmpty) return _snack('Fill in all fields');
    setState(() => _saving = true);
    final s = Student(id: id, name: name);
    final ok =
        _isEdit ? await ApiService.editStudent(s) : await ApiService.addStudent(s);
    setState(() => _saving = false);
    if (ok) Navigator.pop(context, true);
    else _snack(_isEdit ? 'Update failed' : 'ID may already exist');
  }

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: kCream,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: kStroke)),
      ),
      padding: EdgeInsets.fromLTRB(24, 8, 24, 24 + inset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 36, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                  color: kStroke, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          // Coloured header strip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: kTerraLight,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: kTerra.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.person_rounded, color: kTerra, size: 18),
                const SizedBox(width: 10),
                Text(
                  _isEdit ? 'Edit · ${widget.student!.id}' : 'New Student',
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: kTerra),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          if (!_isEdit) ...[
            const Text('Student ID',
                style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w700, color: kInk)),
            const SizedBox(height: 8),
            TextField(
              controller: _id,
              decoration:
                  const InputDecoration(hintText: 'e.g. 2024-0001'),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
          ],
          const Text('Full Name',
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: kInk)),
          const SizedBox(height: 8),
          TextField(
            controller: _name,
            decoration:
                const InputDecoration(hintText: 'e.g. Maria Santos'),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context, false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kAsh,
                  side: const BorderSide(color: kStroke),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Cancel',
                    style: TextStyle(fontFamily: 'Georgia')),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white))
                    : Text(_isEdit ? 'Update' : 'Add Student'),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}
