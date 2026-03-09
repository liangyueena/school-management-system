---
phase: 3
plan: 3
wave: 3
gap_closure: false
---

# Phase 3, Plan 3: Teacher Upload Marks & Parent View Marks

## Objective
Build the Teacher UI to upload/edit student marks for their class, and the associated backend service bindings. Ensure the Parent Dashboard can view these published marks.

## Tasks

### <task> 1. Create Backend Bindings (MarksService)
- Create `lib/core/services/marks_service.dart`
- Create `uploadClassMarks(String class, String section, String examId, Map<String, int> marks)` for teachers.
- Create `getStudentMarks(String studentId)` for parents.

<verify>
- `marks_service.dart` compiles correctly.
</verify>

### <task> 2. Implement Teacher Marks Screen UI
- Modify/Create `lib/features/teacher/screens/upload_marks_screen.dart` (or similar).
- Load students using `StudentService`.
- Build a UI with text inputs for each student to enter numerical marks.
- Add a "Submit Marks" button that uses `MarksService`.

<verify>
- Screen renders correctly with text fields for each student.
</verify>

### <task> 3. Implement Parent Marks View
- Modify/Create `lib/features/parent/screens/parent_marks_screen.dart` (or similar).
- Fetch exam results for the student using `MarksService`.
- Display a clean UI showing subjects, marks obtained, and total marks.

<verify>
- Screen renders correct data reading from the service layer.
</verify>
