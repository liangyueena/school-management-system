---
phase: 3
plan: 2
wave: 2
gap_closure: false
---

# Phase 3, Plan 2: Teacher Attendance & Parent View

## Objective
Build the Teacher UI to mark student attendance for their class and the associated backend bindings. Also, ensure the Parent Dashboard can view this marked attendance.

## Tasks

### <task> 1. Create Backend Bindings (AttendanceService)
- Create `lib/core/services/attendance_service.dart`
- Create `markAttendance(String studentId, String status, String date)` for teachers.
- Create `getStudentAttendance(String studentId)` for parents.

<verify>
- `attendance_service.dart` compiles correctly.
</verify>

### <task> 2. Implement Teacher Attendance Screen UI
- Modify `lib/features/teacher/screens/student_attendance_screen.dart`
- Load students using `StudentService().getStudentsByClass(...)`
- Build a toggle UI (Present/Absent/Late) for each student.
- Add a "Submit Attendance" button at the bottom that uses `AttendanceService`.

<verify>
- Screen renders correctly with student list and toggles.
</verify>

### <task> 3. Implement Parent Attendance View
- Modify `lib/features/parent/screens/parent_attendance_screen.dart`
- Fetch attendance for the student using `AttendanceService`
- Display a calendar or list of recent attendance days showing Present/Absent status.

<verify>
- Screen renders correctly reading from the mock/real service layer.
</verify>
