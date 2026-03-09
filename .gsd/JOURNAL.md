# Development Journal

## [2026-02-27] - Flutter UX Polishing
- **Implemented:** Added double back to exit on all dashboard screens via `PopScope`.
- **Implemented:** Persisted login state avoiding splash screen replay and skipping login via `SharedPreferences`. 
- **Implemented:** Admin & Teacher dashboards now have a working logout button clearing auth state.
- **Implemented:** Auto-focus on OTP input upon successful dispatch in LoginScreen.
- **Implemented:** Mapped backend specific "Not found" message to frontend error toast for incorrect numbers.
- **Fixed:** Replaced `Navigator.pop()` and `SystemNavigator.pop()` with an Android platform MethodChannel calling `moveTaskToBack(true)`. This fixes the black screen bug and prevents the Splash Screen from re-playing when resuming from the background, keeping the app alive in RAM.
