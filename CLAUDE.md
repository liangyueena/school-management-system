# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Student Management System with:
- **Backend**: Java/Spring Boot application (`backend/school-backend`)
- **Frontend**: Flutter mobile/web application (`frontend/lib`)
- **Database**: PostgreSQL
- **Authentication**: JWT-based security
- **Payment Integration**: Razorpay gateway

## Common Development Commands

### Backend (Java/Spring Boot)
```bash
# Build the project
./mvnw clean package

# Run the application
./mvnw spring-boot:run

# Run tests
./mvnw test

# Run a specific test class
./mvnw test -Dtest=ClassName

# Skip tests during build
./mvnw clean package -DskipTests
```

### Frontend (Flutter)
```bash
# Get dependencies
flutter pub get

# Run the app (development)
flutter run

# Run tests
flutter test

# Build APK (Android)
flutter build apk

# Build iOS
flutter build ios

# Build web
flutter build web

# Analyze code
flutter analyze

# Format code
flutter format .
```

## Code Architecture & Structure

### Backend Structure
```
backend/school-backend/
├── src/
│   ├── main/
│   │   ├── java/com/school/backend/
│   │   │   ├── SchoolBackendApplication.java    # Main application
│   │   │   ├── controller/                      # REST controllers
│   │   │   │   ├── StudentController.java       # Student endpoints
│   │   │   │   ├── TeacherController.java       # Teacher endpoints
│   │   │   │   ├── FeeController.java           # Fee management
│   │   │   │   ├── AttendanceController.java    # Attendance tracking
│   │   │   │   ├── AuthController.java          # Authentication
│   │   │   │   ├── BulkImportController.java    # Excel/CSV import
│   │   │   │   └── AdminMigrationController.java# Data migration
│   │   │   ├── model/                           # JPA entities
│   │   │   ├── repository/                      # Spring Data repositories
│   │   │   ├── service/                         # Business logic
│   │   │   ├── dto/                             # Data transfer objects
│   │   │   ├── exception/                       # Custom exceptions
│   │   │   └── security/                        # JWT security config
│   │   └── resources/
│   │       ├── application.properties           # Configuration
│   │       ├── data.sql                         # Sample data
│   │       └── schema.sql                       # Database schema
│   └── test/
│       └── java/com/school/backend/
│           └── SchoolBackendApplicationTests.java
```

### Frontend Structure
```
frontend/lib/
├── main.dart                  # App entry point
├── core/
│   ├── services/              # Service layer (API calls)
│   │   ├── auth_service.dart
│   │   ├── student_service.dart
│   │   ├── teacher_service.dart
│   │   ├── fee_service.dart
│   │   ├── attendance_service.dart
│   │   ├── assessment_service.dart
│   │   ├── marks_service.dart
│   │   └─ school_class_service.dart
│   ├── models/                # Data models
│   │   ├── student.dart
│   │   ├── teacher.dart
│   │   ├── fee.dart
│   │   ├── assessment.dart
│   │   └── school_class.dart
│   ├── utils/                 # Utilities, constants
│   │   └── constants.dart
│   └── widgets/               # Reusable widgets
│       └── fade_in_list_item.dart
├── features/                  # Feature modules
│   ├── admin/                 # Admin features
│   │   ├── screens/
│   │   │   ├── dashboard_screen.dart
│   │   │   ├── student_list_screen.dart
│   │   │   ├── add_student_screen.dart
│   │   │   ├── teacher_list_screen.dart
│   │   │   ├── reports_dashboard_screen.dart
│   │   │   └── bulk_import_screen.dart
│   ├── teacher/               # Teacher features
│   │   ├── screens/
│   │   │   ├── teacher_dashboard_screen.dart
│   │   │   ├── enter_marks_screen.dart
│   │   │   ├── upload_marks_screen.dart
│   │   │   ├── student_attendance_screen.dart
│   │   │   └── timetable_screen.dart
│   └── parent/                # Parent features
│       ├── screens/
│       │   ├── parent_dashboard_screen.dart
│       │   ├── parent_marks_screen.dart
│       │   ├── parent_attendance_screen.dart
│       │   ├── parent_fees_screen.dart
│       │   └── parent_ward_details_screen.dart
└── screens/                   # Shared screens
    ├── login_screen.dart
    ├── profile_screen.dart
    └── splash_screen.dart
```

## Key Patterns & Conventions

### Backend
- **DTO Pattern**: Controllers use DTOs for request/response validation
- **Service Layer**: Business logic separated in service classes
- **Repository Pattern**: Spring Data JPA repositories for data access
- **Validation**: Uses Spring Validation annotations (@Valid, @NotNull, etc.)
- **Security**: JWT token-based authentication in AuthController
- **Exception Handling**: Global exception handlers for consistent error responses
- **Lombok**: Used for reducing boilerplate (@Data, @NoArgsConstructor, etc.)

### Frontend
- **Provider Pattern**: State management using Flutter Provider (inferred from service usage)
- **Service Injection**: Services accessed via static instances or dependency injection
- **Screen Organization**: Feature-based organization in lib/features/
- **Reusable Widgets**: Common components in lib/core/widgets/
- **Constants**: App-wide constants in lib/utils/constants.dart
- **Navigation**: Named routes for screen navigation

## Quality Checks & Testing

### Backend Testing
- **Unit Tests**: JUnit 5 + Mockito for service/repository testing
- **Integration Tests**: SpringBootTest for controller testing
- **Test Location**: `backend/school-backend/src/test/java/`

### Frontend Testing
- **Unit Tests**: Flutter test framework for business logic
- **Widget Tests**: Testing UI components in isolation
- **Test Location**: `frontend/test/` (create as needed)

## Environment Setup

### Prerequisites
- JDK 17 (for backend)
- Flutter SDK (for frontend)
- PostgreSQL database
- Maven (wrapper provided)
- Git

### Configuration
- Backend: `backend/school-backend/src/main/resources/application.properties`
- Frontend: Environment-specific configuration in flutter environment files

## Ralph Agent System (if applicable)
This repository uses the Ralph agent system for autonomous development:
- `prd.json`: Contains user stories and their completion status
- `progress.txt`: Append-only log of implementations and learnings
- `ralph.sh`: Script to run the Ralph agent loop
- Quality gates: All tests must pass before committing

## Important Files to Reference
- `backend/school-backend/HELP.md`: Backend-specific getting started guide
- `frontend/README.md`: Flutter project overview