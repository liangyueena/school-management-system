# UI Theme Redesign — AshaDeep Student Management System

## Overview

Overhaul the Flutter app's visual identity from a playful purple/teal palette to a classy navy/silver system with full dark mode and light mode support. Redesign the splash screen to be faster and more refined.

**Scope**: Color palette, theme system, splash screen, dark/light mode toggle. No new features, no badge/achievement systems, no structural layout changes.

---

## 1. Color Palette

### Dark Mode
| Token | Hex | Usage |
|-------|-----|-------|
| `background` | `#0A0A0A` | App scaffold |
| `surface1` | `#151515` | Cards, list items |
| `surface2` | `#1E1E1E` | Elevated cards, bottom sheets |
| `surface3` | `#282828` | Dialogs, floating panels |
| `textPrimary` | `#F5F5F5` | Headings, key content |
| `textSecondary` | `#A8A8A8` | Subtitles, descriptions |
| `textTertiary` | `#6B6B6B` | Placeholders, disabled |
| `primary` | `#5C6BC0` | Buttons, active nav, links |
| `secondary` | `#E04868` | Secondary actions, highlights |
| `silver` | `#C0C0C0` | Borders, icon accents |
| `border` | `#2A2A2A` | Card borders |
| `divider` | `#1F1F1F` | List dividers |
| `success` | `#4CAF50` | Paid, present status |
| `warning` | `#FFA726` | Late, pending status |
| `error` | `#EF5350` | Absent, overdue status |

### Light Mode
| Token | Hex | Usage |
|-------|-----|-------|
| `background` | `#FAFAFA` | App scaffold |
| `surface1` | `#FFFFFF` | Cards, list items |
| `surface2` | `#F5F5F5` | Input fields, raised areas |
| `textPrimary` | `#1A1A1A` | Headings |
| `textSecondary` | `#5F5F5F` | Subtitles |
| `textTertiary` | `#9E9E9E` | Placeholders |
| `primary` | `#1A237E` | Buttons, active nav, links |
| `secondary` | `#800020` | Secondary actions, highlights |
| `silver` | `#9E9E9E` | Borders, icon accents |
| `border` | `#E0E0E0` | Card borders |
| `divider` | `#F0F0F0` | List dividers |
| `success` | `#1B5E20` | Paid, present status |
| `warning` | `#E65100` | Late, pending status |
| `error` | `#B71C1C` | Absent, overdue status |

---

## 2. Theme Architecture

### File: `lib/utils/constants.dart`

Replace the current flat `AppColors` class with theme-aware accessors:

```dart
class AppColors {
  // Backward-compatible statics (light mode defaults) for places without context
  static const Color primary = Color(0xFF1A237E);
  static const Color secondary = Color(0xFF800020);
  // ... other statics

  // Theme-aware getters
  static Color background(BuildContext context) => Theme.of(context).scaffoldBackgroundColor;
  static Color surface(BuildContext context) => Theme.of(context).colorScheme.surface;
  static Color primaryColor(BuildContext context) => Theme.of(context).colorScheme.primary;
  // ... etc
}
```

Define both `ThemeData` variants (`_lightTheme`, `_darkTheme`) in `main.dart` using these tokens.

### File: `lib/main.dart`

- Wrap app in `ChangeNotifierProvider` for a `ThemeManager` (simple `ChangeNotifier` that toggles `ThemeMode.light` / `ThemeMode.dark`)
- Persist choice via SharedPreferences key `theme_mode`
- Apply `theme: _lightTheme`, `darkTheme: _darkTheme`, `themeMode: themeManager.mode`

---

## 3. Dark/Light Mode Toggle

### Location: Profile Screen (`lib/screens/profile_screen.dart`)

Add a **"Dark Mode" toggle switch** (Material `SwitchListTile`) at the top of the profile screen settings section. It shows:
- Icon: `Icons.dark_mode` / `Icons.light_mode`
- Label: "Dark Mode"
- Subtitle: "Switch between light and dark themes"
- Toggle state reads from `ThemeManager`, persists on change

This is the natural place for a theme preference — it's where users go to manage their account settings. No new screens needed.

---

## 4. Splash Screen Redesign

### File: `lib/screens/splash_screen.dart`

**Current**: 3-second purple-teal gradient, scale-bounce animation → slow, playful.

**New**:
- **Background**: Solid deep navy `#0D1454` (no gradient)
- **Content**: Centered app icon (80px, white), "AshaDeep" text below in silver `#C0C0C0`, Google Fonts `Outfit` Medium 28pt
- **Animation**: 400ms fade-in for both icon and text (no scale, no bounce)
- **Timing**: Auth check starts immediately (no artificial delay). Total splash time ~1-1.5 seconds depending on network.
- **Transition**: Fade to next screen

---

## 5. Screen-by-Screen Color Replacements

Every screen that uses hardcoded colors (`Colors.blue`, `Colors.green`, `Colors.white`, custom hex like `#6A11CB`, etc.) must be updated to use the theme-aware color system. Key categories:

### 5.1 AppBar
- **Current**: Purple (`AppColors.primary`) background, white text
- **Dark mode**: `#0A0A0A` background, `#F5F5F5` title, navy icons
- **Light mode**: `#FFFFFF` background, `#1A1A1A` title, navy icons, `#E0E0E0` bottom border

### 5.2 Cards & Containers
- **Current**: White background, `Colors.black12` shadow, 16px radius, varied elevations
- **Dark mode**: `#151515` background, 1px `#2A2A2A` border, no shadow, 12px radius
- **Light mode**: `#FFFFFF` background, 1px `#E0E0E0` border, subtle shadow, 12px radius

### 5.3 Buttons
- **Current**: Purple background, white text, 12px radius
- **Dark mode**: Navy `#5C6BC0` background, white text, 12px radius, no shadow
- **Light mode**: Navy `#1A237E` background, white text, 12px radius

### 5.4 Stat/Action Cards (Dashboard)
- Replace all hardcoded `Colors.blue`, `Colors.green`, `Colors.orange`, etc. with themed accent colors
- Icon backgrounds: `primary.withOpacity(0.1)` using themed primary
- Use `success`, `warning`, `error` tokens for status-specific cards

### 5.5 Profile Cards (Teacher/Parent Dashboard)
- **Current**: Blue/teal gradient backgrounds with white text
- **New**: Navy gradient (`#1A237E` to `#0D1454` light / `#5C6BC0` to `#3949AB` dark) with white text
- Remove hardcoded hex gradients (`#6A11CB`, `#2575FC`, `#11998e`, `#38ef7d`)

### 5.6 Search Bars
- **Current**: Purple container background, white text field
- **Dark mode**: `#151515` container, `#1E1E1E` text field
- **Light mode**: `#1A237E` container (kept), white text field

### 5.7 Status Indicators
- CircleAvatar backgrounds: `statusColor.withOpacity(0.1)` (theme-aware status colors)
- Text and icon colors: `success`/`warning`/`error` tokens
- Remove hardcoded `Colors.green`, `Colors.red`, `Colors.orange`

### 5.8 Navigation & Drawer
- Drawer header: Navy gradient (matching profile cards)
- Drawer items: Theme-aware text and icon colors
- Bottom navigation (if any): Navy for active, silver for inactive

### 5.9 Text Fields & Inputs
- **Dark mode**: `#1E1E1E` fill, `#2A2A2A` border, `#F5F5F5` text, `#6B6B6B` hint
- **Light mode**: `#F5F5F5` fill, `#E0E0E0` border, `#1A1A1A` text, `#9E9E9E` hint

### 5.10 Dialogs & Bottom Sheets
- **Dark mode**: `#282828` background, silver border
- **Light mode**: `#FFFFFF` background, light border

---

## 6. Files to Modify

| File | Changes |
|------|---------|
| `lib/utils/constants.dart` | Complete color system rewrite with theme tokens |
| `lib/main.dart` | Dual ThemeData, ThemeManager, SharedPreferences persistence |
| `lib/screens/splash_screen.dart` | Navy background, faster animation, silver text |
| `lib/screens/login_screen.dart` | Theme-aware colors |
| `lib/screens/profile_screen.dart` | Add dark mode toggle switch |
| `lib/features/admin/screens/dashboard_screen.dart` | Replace all hardcoded colors |
| `lib/features/admin/screens/student_list_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/student_detail_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/add_student_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/teacher_list_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/teacher_detail_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/add_teacher_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/class_management_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/bulk_import_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/reports_dashboard_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/send_notices_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/audit_log_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/edit_timetable_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/teacher_attendance_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/teacher_attendance_report_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/teacher_full_report_screen.dart` | Replace hardcoded colors |
| `lib/features/admin/screens/student_performance_screen.dart` | Replace hardcoded colors |
| `lib/features/teacher/screens/teacher_dashboard_screen.dart` | Replace hardcoded colors + gradient |
| `lib/features/teacher/screens/teacher_profile_screen.dart` | Replace hardcoded colors |
| `lib/features/teacher/screens/student_attendance_screen.dart` | Replace hardcoded colors |
| `lib/features/teacher/screens/enter_marks_screen.dart` | Replace hardcoded colors |
| `lib/features/teacher/screens/upload_marks_screen.dart` | Replace hardcoded colors |
| `lib/features/teacher/screens/timetable_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_dashboard_screen.dart` | Replace hardcoded colors + gradients |
| `lib/features/parent/screens/parent_ward_details_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_attendance_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_fees_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_marks_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_homework_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_performance_screen.dart` | Replace hardcoded colors |
| `lib/features/parent/screens/parent_timetable_screen.dart` | Replace hardcoded colors |

---

## 7. Out of Scope (Explicitly Excluded)

- No achievement badges or gold accents
- No new features or screens
- No layout restructuring
- No animation system changes beyond splash screen
- No new dependencies beyond what's needed for theme persistence (SharedPreferences already in use)

---

## 8. Verification

- Toggle dark mode on/off — every screen should switch cleanly with no white flashes or hardcoded colors breaking through
- Splash screen plays in ~1-1.5 seconds with navy background and silver text
- All buttons, cards, inputs, dialogs respect the active theme
- No purple/teal remnants from the old palette
- Theme preference persists across app restarts
