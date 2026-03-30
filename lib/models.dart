// models.dart — all data models in one place
// Replaces the separate student.dart and user.dart files

class Student {
  final String id;
  final String name;

  const Student({required this.id, required this.name});

  factory Student.fromJson(Map<String, dynamic> j) =>
      Student(id: j['id'].toString(), name: j['name'] as String);

  Map<String, String> toJson() => {'id': id, 'name': name};

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class AppUser {
  final int id;
  final String firstname;
  final String lastname;
  final String username;

  const AppUser({
    required this.id,
    required this.firstname,
    required this.lastname,
    required this.username,
  });

  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
        id:        (j['id'] as num).toInt(),
        firstname: j['firstname'] as String,
        lastname:  j['lastname']  as String,
        username:  j['username']  as String,
      );

  String get fullName => '$firstname $lastname';
}
