import 'package:flutter/material.dart';

class LabAndScansScreen extends StatefulWidget {
  const LabAndScansScreen({super.key});

  @override
  State<LabAndScansScreen> createState() => _LabSearchBarState();
}

class _LabSearchBarState extends State<LabAndScansScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (mounted) {
      setState(() {
        _hasText = _controller.text.isNotEmpty;
      });
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    super.dispose();
  }

  Widget _buildStep(bool isDone, bool isCurrent) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFFF9800) : isCurrent ? const Color(0xFFFF9800) : Colors.grey.shade300,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Icon(isDone ? Icons.check : Icons.square, color: Colors.white, size: 10),
    );
  }

  Widget _buildLine(bool isDone) {
    return Expanded(
      child: Container(height: 3, color: isDone ? const Color(0xFFFF9800) : Colors.grey.shade300),
    );
  }

  // NO fixed height — wraps content naturally
  Widget _buildPrescribedTestItem(String testName, String subtitle) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.12), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 40,
            child: Stack(
              children: [
                Positioned(
                  top: 0, left: 6,
                  child: Icon(Icons.water_drop, color: const Color(0xFF4DB6AC).withOpacity(0.5), size: 22),
                ),
                Positioned(
                  bottom: 0, left: 0,
                  child: Container(
                    width: 22, height: 22,
                    decoration: const BoxDecoration(color: Color(0xFF26A69A), shape: BoxShape.circle),
                    child: const Icon(Icons.add, color: Colors.white, size: 13),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(testName, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }

  // Uses Expanded — never overflows right
  Widget _buildServiceCategory(IconData icon, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 60,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Icon(icon, color: const Color(0xFF1976D2), size: 28)),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularTestItem({
    required String testName, required String labName, required String price,
    required String originalPrice, required String discount,
    required String fasting, required String sampleType, required String reportTime,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(testName, style: const TextStyle(fontFamily: 'Poppins', fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black)),
          const SizedBox(height: 2),
          Text(labName, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, color: Colors.grey)),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('₹$price', style: const TextStyle(fontFamily: 'Poppins', fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
              const SizedBox(width: 8),
              Text('₹$originalPrice', style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.grey, decoration: TextDecoration.lineThrough)),
              const SizedBox(width: 8),
              Text(discount, style: const TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.green, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTestDetail('Fasting', fasting),
              _buildTestDetail('Sample', sampleType),
              _buildTestDetail('Report', reportTime),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTestDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Poppins', fontSize: 10, color: Colors.grey)),
        Text(value, style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87)),
      ],
    );
  }

  Widget _buildTopLabItem({required String labName, required double rating, required String imageUrl}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 70, height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE8E8E8), width: 1),
              ),
              child: ClipOval(
                child: Image.network(imageUrl, width: 70, height: 70, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: const Color(0xFFE3F2FD),
                    child: const Icon(Icons.science_outlined, color: Color(0xFF1976D2), size: 32),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0, left: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 10),
                    const SizedBox(width: 2),
                    Text(rating.toString(), style: const TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(labName, textAlign: TextAlign.center,
            style: const TextStyle(fontFamily: 'Poppins', fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: PreferredSize(
        preferredSize: const Size(393, 62),
        child: AppBar(
          title: const Text('Lab and Scans',
              style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                  color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(color: const Color(0xFFE8E8E8), height: 1),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ── Search Bar ──
            Padding(
              padding: const EdgeInsets.only(left: 21, right: 21, top: 12, bottom: 8),
              child: SizedBox(
                height: 44,
                child: TextField(
                  controller: _controller,
                  style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Search tests, labs & more',
                    hintStyle: const TextStyle(fontFamily: 'Poppins', color: Color(0xFFAAAAAA), fontSize: 14),
                    prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF9E9E9E)),
                    prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 44),
                    suffixIcon: _hasText
                        ? IconButton(icon: const Icon(Icons.clear_rounded, color: Color(0xFF9E9E9E)), onPressed: () => _controller.clear())
                        : const Icon(Icons.mic_none_rounded, color: Color(0xFF1976D2)),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.only(top: 12, right: 8, bottom: 12, left: 8),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE8E8E8))),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE8E8E8))),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF1976D2))),
                    isDense: true,
                  ),
                ),
              ),
            ),

            // ── Full Body Checkup Card ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Full body checkup',
                            style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                                color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                        const SizedBox(height: 4),
                        const Text('Get tested in 60 minutes', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 4),
                        const Text('Starting at', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Colors.grey)),
                        const Text('₹500 /-', style: TextStyle(fontFamily: 'Poppins', fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1976D2),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Book now', style: TextStyle(fontFamily: 'Poppins', color: Colors.white, fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        'https://img.freepik.com/free-photo/female-doctor-hospital-with-stethoscope_23-2148827757.jpg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Report Progress — NO fixed height, wraps content ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20, right: 20, bottom: 8),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Report Progress',
                      style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                          color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildStep(true, false), _buildLine(true),
                      _buildStep(true, false), _buildLine(true),
                      _buildStep(false, true), _buildLine(false),
                      _buildStep(false, false),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text('Sample\nCollection', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.black, fontWeight: FontWeight.w600))),
                      Expanded(child: Text('Lab\nProcessing', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.black, fontWeight: FontWeight.w600))),
                      Expanded(child: Text('Report\nPreparation', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.black, fontWeight: FontWeight.w600))),
                      Expanded(child: Text('Report\nAvailable', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Poppins', fontSize: 9, color: Colors.black, fontWeight: FontWeight.w600))),
                    ],
                  ),
                ],
              ),
            ),

            // ── Prescribed Tests — NO fixed height on items ──
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Prescribed Tests',
                      style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                          color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                  const SizedBox(height: 10),
                  _buildPrescribedTestItem('Fasting Blood Sugar', 'Diabetes Tests'),
                  _buildPrescribedTestItem('Fasting Blood Sugar', 'Diabetes Tests'),
                ],
              ),
            ),

            // ── Service Categories — Expanded children, no fixed widths ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Services Categories',
                          style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                              color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                      GestureDetector(
                        onTap: () {},
                        child: const Text('View All >', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Color(0xFF1976D2), fontWeight: FontWeight.w500)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildServiceCategory(Icons.bloodtype_outlined, 'Blood Tests'),
                      const SizedBox(width: 8),
                      _buildServiceCategory(Icons.document_scanner_outlined, 'Scans &\nImaging'),
                      const SizedBox(width: 8),
                      _buildServiceCategory(Icons.science_outlined, 'Blood HS'),
                    ],
                  ),
                ],
              ),
            ),

            // ── Popular Tests ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Popular Tests',
                          style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                              color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                      GestureDetector(
                        onTap: () {},
                        child: const Text('View All >', style: TextStyle(fontFamily: 'Poppins', fontSize: 12, color: Color(0xFF1976D2), fontWeight: FontWeight.w500)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildPopularTestItem(testName: 'Erythrocyte Sedimentation Rate (ESR) Test', labName: 'D&D Labs', price: '499', originalPrice: '999', discount: '50% OFF', fasting: 'Not Required', sampleType: 'Blood', reportTime: '15 Hrs'),
                  _buildPopularTestItem(testName: 'Erythrocyte Sedimentation Rate (ESR) Test', labName: 'D&D Labs', price: '499', originalPrice: '999', discount: '50% OFF', fasting: 'Not Required', sampleType: 'Blood', reportTime: '15 Hrs'),
                ],
              ),
            ),

            // ── Top Labs — NO fixed height, wraps naturally ──
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE8E8E8), width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Top Labs',
                      style: TextStyle(fontFamily: 'Poppins', fontSize: 16, fontWeight: FontWeight.w600,
                          color: Colors.black, height: 22 / 16, letterSpacing: -0.32)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildTopLabItem(labName: 'Martin Labs\n& Scans', rating: 4.8, imageUrl: 'https://images.unsplash.com/photo-1551190822-a9333d879b1f?w=200'),
                      _buildTopLabItem(labName: 'Martin Labs\n& Scans', rating: 4.8, imageUrl: 'https://images.unsplash.com/photo-1551190822-a9333d879b1f?w=200'),
                      _buildTopLabItem(labName: 'Martin Labs\n& Scans', rating: 4.8, imageUrl: 'https://images.unsplash.com/photo-1551190822-a9333d879b1f?w=200'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}