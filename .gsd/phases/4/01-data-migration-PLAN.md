---
phase: 4
plan: 1
wave: 1
gap_closure: false
---

# Plan 4.1: Excel Data Migration

## Objective
Read `St. james Convent School Student details.xlsx`, extract student and parent information, and seed the PostgreSQL database. Use parent phone numbers as their login identifier.

## Context
- `d:/misc/Java/Student Management System/St. james Convent School Student details.xlsx`
- `d:/misc/Java/Student Management System/backend/school-backend/pom.xml` (Has Apache POI)
- Backend Entities (Student, Parent, User)

## Tasks

<task type="auto">
  <name>Implement Excel Parsing Logic</name>
  <files>
    d:/misc/Java/Student Management System/backend/school-backend/src/main/java/com/school/backend/services/DataMigrationService.java
  </files>
  <action>
    - Write a temporary script if necessary to analyze the exact column headers of `St. james Convent School Student details.xlsx`.
    - Create `DataMigrationService.java` parsing the specified Excel file using Apache POI.
    - Extract Student Name, Roll No, Class, and Parent Phone Number.
    - **CRITICAL**: The phone numbers are going to be used as login for parents. If multiple numbers exist for a student, grab ONLY the **first** one.
    - Extract these into `User` format (role PARENT, default password `123456`, username = phone).
    - Save to `ParentRepository` and `StudentRepository` cleanly avoiding duplicates if possible.
  </action>
  <verify>
    - Backend compiles successfully.
  </verify>
  <done>
    - Multi-phone number logic works and captures single digit strings.
  </done>
</task>

<task type="auto">
  <name>Build Migration Admin Trigger</name>
  <files>
    d:/misc/Java/Student Management System/backend/school-backend/src/main/java/com/school/backend/controllers/AdminMigrationController.java
  </files>
  <action>
    - Build `POST /api/admin/migrate-data` in a new `AdminMigrationController`.
    - Call the `DataMigrationService` parsing function.
    - Return a string/JSON about completion metrics (e.g. "Imported 150 students").
  </action>
  <verify>
    - Check that controller compiles.
  </verify>
  <done>
    - API responds correctly and is bounded appropriately.
  </done>
</task>

## Success Criteria
- [ ] Backend contains a robust `DataMigrationService` that parses POI.
- [ ] Parent logic uses the extracted phone numbers as their primary identifying details.
- [ ] Migration can be invoked via an Admin endpoint.
