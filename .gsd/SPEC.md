# SPEC.md — Project Specification

> **Status**: `FINALIZED`

## Vision
A comprehensive Student Management System built to handle student records, parental engagement, teacher duties, and administrative tasks. The system bridges a Spring Boot backend, a Flutter mobile app for parents/teachers, and a React web panel for admins.

## Goals
1. Provide a unified platform for school administration (students, staff, fees).
2. Enable parents to track their wards' progress, attendance, and pay fees seamlessly via Razorpay.
3. Allow teachers to efficiently manage classroom attendance and results.
4. Provide admins with bulk import capabilities and system-wide analytics.

## Non-Goals (Out of Scope)
- Advanced learning management system (LMS) features like video hosting or online exams.
- Transport/Bus live tracking via GPS.

## Users
- **Admins**: Manage master data, track fee collections, bulk-import data.
- **Parents**: View their wards' reports, pay fees online securely.
- **Teachers**: Take classroom attendance, upload exam marks.

## Constraints
- **Technical**: Spring Boot (Backend), Flutter (Mobile), React (Web Admin), PostgreSQL (Database).
- **Payment**: Razorpay integration.

## Success Criteria
- [x] Backend infrastructure and RBAC functional.
- [ ] Parent app successfully processes a Razorpay transaction.
- [ ] Teacher app successfully records attendance.
- [ ] Admin panel allows bulk upload of student records.
