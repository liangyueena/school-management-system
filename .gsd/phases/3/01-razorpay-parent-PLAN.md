---
phase: 3
plan: 1
wave: 1
gap_closure: false
---

# Phase 3, Plan 1: Parent Razorpay Integration

## Objective
Integrate the official `razorpay_flutter` plugin into the Parent App to enable fee payments, calling backend endpoints for order generation and verification.

## Tasks

### <task> 1. Install Razorpay Plugin
- Add `razorpay_flutter: ^1.3.6` to `pubspec.yaml`
- Run `flutter pub get`

<verify>
- Check if `pubspec.lock` contains `razorpay_flutter`
</verify>

### <task> 2. Update Backend Service
- Modify `lib/core/services/backend_service.dart`
- Add `getFeeStatement(String studentId)`
- Add `createRazorpayOrder(String studentId, double amount)`
- Add `verifyPayment(String orderId, String paymentId, String signature)`

<verify>
- Check if `backend_service.dart` compiles successfully.
</verify>

### <task> 3. Implement Razorpay UI in Parent Fees Screen
- Modify `lib/features/parent/screens/parent_fees_screen.dart`
- Import `razorpay_flutter`
- Change dummy bottom sheet to natively open `Razorpay().open(options)`
- Provide a placeholder `RAZORPAY_KEY` that the user can replace later.
- Implement success/error event listeners tracking verification.

<verify>
- Screen compiles and the "Pay Now" button triggers the Razorpay lifecycle.
</verify>
