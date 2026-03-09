import 'package:admin_app/models/teacher.dart';

class TeacherService {
  static final TeacherService _instance = TeacherService._internal();

  factory TeacherService() {
    return _instance;
  }

  TeacherService._internal();

  // Mock Data
  final List<Teacher> _teachers = [];

  List<Teacher> getAllTeachers() {
    return _teachers;
  }

  void addTeacher(Teacher teacher) {
    _teachers.add(teacher);
  }

  // Mock Attendance Methods
  void markAttendance(String teacherId, String date, String status) {
    final index = _teachers.indexWhere((t) => t.id == teacherId);
    if (index != -1) {
      _teachers[index].isPresent = (status == 'Present');
    }
  }

  Future<List<Map<String, String>>> getAttendance(String teacherId) async {
    // Return mock attendance history with String values to match UI
    return [];
  }
}
