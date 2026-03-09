import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:admin_app/models/student.dart';
import 'package:admin_app/utils/constants.dart';
import 'package:admin_app/core/services/auth_service.dart';

class StudentService {
  static final StudentService _instance = StudentService._internal();

  factory StudentService() {
    return _instance;
  }

  StudentService._internal();

  Future<List<Student>> getAllStudents() async {
    final token = await AuthService().getToken();
    final url = Uri.parse('${ApiConstants.baseUrl}/students');

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Student.fromJson(json)).toList();
      } else {
        print('Failed to fetch students: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching students: $e');
      return [];
    }
  }

  Future<bool> addStudent(Student student) async {
    final token = await AuthService().getToken();
    final url = Uri.parse('${ApiConstants.baseUrl}/students');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(student.toJson()), // User model needs toJson
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print('Failed to add student: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error adding student: $e');
      return false;
    }
  }

  // Restored for Teacher Dashboard
  Future<List<Student>> getStudentsByClass(String className) async {
    final allStudents = await getAllStudents();
    return allStudents.where((s) => s.className == className).toList();
  }

  Future<bool> deleteStudent(int id) async {
    final token = await AuthService().getToken();
    final url = Uri.parse('${ApiConstants.baseUrl}/students/$id');
    print('[DELETE] Attempting to delete student ID: $id at $url');

    try {
      final response = await http.delete(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print(
        '[DELETE] Response status: ${response.statusCode}, body: ${response.body}',
      );
      return response.statusCode == 200;
    } catch (e) {
      print('[DELETE] Error deleting student $id: $e');
      return false;
    }
  }

  Future<int> deleteStudents(List<int> ids) async {
    int successCount = 0;
    for (final id in ids) {
      if (await deleteStudent(id)) {
        successCount++;
      }
    }
    return successCount;
  }
}
