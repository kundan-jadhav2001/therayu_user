// ─────────────────────────────────────────────────────────────
// lib/pages/screens/payment_screen.dart  (NEW)
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:therayu_user/models/yoga_models.dart';
import 'package:therayu_user/services/yoga_service.dart';
import 'package:therayu_user/utils/colors.dart';

/// Route expects arguments:  {'sessionId': int, 'userId': int}
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _api = YogaApiService();

  SessionDetailsModel? _session;
  bool _isLoadingDetails = true;
  bool _isEnrolling = false;
  String? _errorMessage;

  late int _sessionId;
  late int _userId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    _sessionId = args?['sessionId'] as int? ?? 0;
    _userId = args?['userId'] as int? ?? 0;
    _loadSessionDetails();
  }

  Future<void> _loadSessionDetails() async {
    setState(() {
      _isLoadingDetails = true;
      _errorMessage = null;
    });
    try {
      final data = await _api.getSessionDetails(_sessionId);
      if (mounted) setState(() => _session = data);
    } catch (e) {
      if (mounted) setState(() => _errorMessage = e.toString());
    } finally {
      if (mounted) setState(() => _isLoadingDetails = false);
    }
  }

  Future<void> _onPayPressed() async {
    if (_isEnrolling) return;

    setState(() {
      _isEnrolling = true;
      _errorMessage = null;
    });

    try {
      // ── Razorpay is mocked on the backend for now.
      // When Razorpay is live, collect real payment_id / order_id / signature
      // from the Razorpay SDK here and pass them in razorpayPayload.
      final result = await _api.enrollToSession(
        _userId,
        _sessionId,
        razorpayPayload: {
          'razorpay_payment_id': '',
          'razorpay_order_id': '',
          'razorpay_signature': '',
        },
      );

      if (!mounted) return;
      // Navigate to success screen
      Navigator.pushNamedAndRemoveUntil(
        context,
        'enrollment_success',
        (route) => route.settings.name == 'yoga_main',
        arguments: {
          'message': result.message,
          'transactionId': result.transactionId,
          'sessionId': result.sessionId,
        },
      );
    } on YogaApiException catch (e) {
      if (!mounted) return;
      // Surface "already enrolled" or any other backend error
      setState(() => _errorMessage = e.message);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message),
          backgroundColor:
              e.message.toLowerCase().contains('already enrolled')
                  ? Colors.orange
                  : Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Payment failed. Please try again."),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isEnrolling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Checkout",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
      body: _isLoadingDetails
          ? const Center(child: CircularProgressIndicator())
          : _session == null
              ? _buildError()
              : _buildContent(),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 40),
          const SizedBox(height: 12),
          Text(_errorMessage ?? "Could not load session details.",
              textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
              onPressed: _loadSessionDetails,
              child: const Text("Retry")),
        ],
      ),
    );
  }

  Widget _buildContent() {
    final session = _session!;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Session Summary Card ──────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withAlpha(10),
                    blurRadius: 16,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.sessionTitle,
                  style: const TextStyle(
                    fontFamily: 'PoppinsRegular',
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Color(primaryColor),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "By ${session.instructorFullName ?? 'Unknown'}",
                  style: TextStyle(
                      fontSize: 13, color: Colors.grey.shade600),
                ),
                const Divider(height: 24),
                _SummaryRow(
                    label: "Category",
                    value: session.sessionCategory),
                _SummaryRow(
                    label: "Level",
                    value: session.difficultyLevel),
                _SummaryRow(
                    label: "Type", value: session.sessionType),
                _SummaryRow(
                    label: "Duration",
                    value: session.readableDuration),
                if (session.rating != null)
                  _SummaryRow(
                      label: "Rating",
                      value: session.rating!.toStringAsFixed(1)),
              ],
            ),
          ),

          const Spacer(),

          // ── Price + Pay button ─────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Total",
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(
                    "₹${session.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 24,
                      color: Color(primaryColor),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 50,
                width: 180,
                child: FilledButton(
                  onPressed: _isEnrolling ? null : _onPayPressed,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(secondaryColor),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: _isEnrolling
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2.5),
                        )
                      : const Text(
                          "Pay & Enroll",
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            "* Payment is currently in test mode. "
            "No real charges will be applied.",
            style: TextStyle(fontSize: 11, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 13, color: Colors.grey)),
          Text(value,
              style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(primaryColor))),
        ],
      ),
    );
  }
}