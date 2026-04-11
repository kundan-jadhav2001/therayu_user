// ─────────────────────────────────────────────────────────────
// lib/pages/screens/enrollment_success_screen.dart  (NEW)
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:therayu_user/utils/colors.dart';

/// Route expects arguments:
///   {'message': String, 'transactionId': String, 'sessionId': int}
class EnrollmentSuccessScreen extends StatelessWidget {
  const EnrollmentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final message = args?['message'] as String? ?? "Enrollment successful!";
    final txnId = args?['transactionId'] as String? ?? '-';

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_outline,
                  size: 64,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                message,
                style: const TextStyle(
                  fontFamily: 'PoppinsRegular',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(primaryColor),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "Transaction ID: $txnId",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () =>
                      Navigator.pushNamedAndRemoveUntil(
                          context, 'yoga_main', (r) => false),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(secondaryColor),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text(
                    "View My Courses",
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}