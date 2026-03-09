# ROADMAP.md

> **Current Phase**: Phase 4 (Excel Data Migration)
> **Milestone**: v1.0

## Must-Haves
- [x] Secure Backend API with PostgreSQL
- [x] Role-Based Authentication
- [x] Razorpay Order Generation APIs
- [ ] Flutter Mobile App for Parents & Teachers
- [ ] Backend Data Migration (Excel Import)
- [ ] React Web Admin Panel

## Phases

### Phase 1: Foundation & Backend Core
**Status**: ✅ Completed
**Objective**: Setup Spring Boot, PostgreSQL, Security, and Core Entities (Students, Parents, Teachers).
**Requirements**: DB Schema, RBAC, CRUD APIs.

### Phase 2: Advanced Backend Features
**Status**: 🔄 In Progress
**Objective**: Implement business logic for Attendance, Fees, and Razorpay.
**Remaining**: 
- Finish SMS/OTP Validation flow (Fast2SMS / Firebase).
- Excel Bulk Import Logic for Admins.
- Marks/Results System API.

### Phase 3: Mobile Application (Flutter)
**Status**: ✅ Completed
**Objective**: Build Android app for Parents and Teachers.
**Remaining**:
- Fix current Dart/Gradle build errors.
- [x] Parent Dashboard: Complete Fee Payment integration (Razorpay UI)
- [x] Parent Dashboard: View Attendance & Marks.
- [x] Teacher Dashboard: UI to mark student Attendance and upload Marks.

### Phase 4: Excel Data Migration
**Status**: ✅ Completed
**Objective**: Parse St. James Excel file and upload student and parent data into the DB.
**Depends on**: Phase 3
**Tasks**:
- [ ] TBD (run /plan 4 to create)
**Verification**:
- TBD

### Phase 5: Web Admin Panel (React)
**Status**: ⬜ Not Started
**Objective**: Build Web UI for School Administrators.
**Remaining**:
- Initialize React project.
- Admin Dashboard for Student/Staff Management, Fee Reporting, Analytics.

### Phase 6: Verification & Launch
**Status**: ⬜ Not Started
**Objective**: End-to-end testing and deployment.
**Remaining**:
- Integration Testing.
- Detailed Deployment to Production server.
