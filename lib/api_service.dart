import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

// All API calls route through a single index.php
// endpoint: http://localhost/ERROLBADILLO_V3/index.php?r=<route>
class ApiService {
  static const _base = 'http://localhost/dexterphpapi/index.php';

  static Uri _url(String route) => Uri.parse('$_base?r=$route');

  static Future<Map<String, dynamic>> login(
      String username, String password) async {
    final res = await http.post(_url('auth/login'),
        body: {'username': username, 'password': password});
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  static Future<Map<String, dynamic>> register(
      String firstname, String lastname,
      String username, String password) async {
    final res = await http.post(_url('auth/register'), body: {
      'firstname': firstname,
      'lastname': lastname,
      'username': username,
      'password': password,
    });
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  static Future<List<Student>> getStudents() async {
    final res = await http.get(_url('students/all'));
    final List data = jsonDecode(res.body) as List;
    return data.map((e) => Student.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<bool> addStudent(Student s) async {
    final res = await http.post(_url('students/create'), body: s.toJson());
    return (jsonDecode(res.body)['success'] as bool?) ?? false;
  }

  static Future<bool> editStudent(Student s) async {
    final res = await http.post(_url('students/update'), body: s.toJson());
    return (jsonDecode(res.body)['success'] as bool?) ?? false;
  }

  static Future<bool> deleteStudent(String id) async {
    final res = await http.post(_url('students/delete'), body: {'id': id});
    return (jsonDecode(res.body)['success'] as bool?) ?? false;
  }
}
