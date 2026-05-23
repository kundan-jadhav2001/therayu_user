import 'package:flutter/material.dart';
import 'diagnostic_centers_screen.dart';

class SubCatagoriesScreen extends StatefulWidget {
  final String categoryTitle;   // e.g. "Blood Test"
  final String categorySubtitle; // e.g. "Hematology"

  const SubCatagoriesScreen({
    super.key,
    required this.categoryTitle,
    required this.categorySubtitle,
  });

  @override
  State<SubCatagoriesScreen> createState() => _SubCatagoriesScreenState();
}

class _SubCatagoriesScreenState extends State<SubCatagoriesScreen> {
  final TextEditingController _searchController = TextEditingController();

  // 1. Define list of test data at the top
  final List<Map<String, String>> labSubTests = [
    {
      'name': 'Complete Blood Count (CBC)',
      'fasting': 'Not Required',
      'sample': 'Blood',
      'report': '15 Hrs',
    },
    {
      'name': 'Hemoglobin (Hb)',
      'fasting': 'Not Required',
      'sample': 'Blood',
      'report': '12 Hrs',
    },
    {
      'name': 'P.S. for M.P (Peripheral Smear for Malarial Parasite)',
      'fasting': 'Not Required',
      'sample': 'Blood',
      'report': '15 Hrs',
    },
    {
      'name': 'Malaria Card Test',
      'fasting': 'Not Required',
      'sample': 'Blood',
      'report': '6 Hrs',
    },
    {
      'name': 'Platelet Count',
      'fasting': 'Not Required',
      'sample': 'Blood',
      'report': '12 Hrs',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildInfoColumn(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Color(0xFF9E9E9E),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1,
      height: 28,
      color: const Color(0xFFE0E0E0),
      margin: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  Widget _buildTestCard(Map<String, String> test) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFEEEEEE),
          width: 1,
        ),
        boxShadow: [
          // Ambient shadow — wide and soft, very low opacity
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
          // Key shadow — sharper, slightly stronger directly below
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Test name with icon ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F7FA),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.water_drop,
                  color: Color(0xFF4DB6AC),
                  size: 18,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  test['name']!,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Fasting / Sample / Report info row ──
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8EE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                _buildInfoColumn('Fasting', test['fasting']!),
                _buildVerticalDivider(),
                _buildInfoColumn('Sample', test['sample']!),
                _buildVerticalDivider(),
                _buildInfoColumn('Report', test['report']!),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Services Categories',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Search Bar ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  color: Color(0xFFAAAAAA),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFFAAAAAA),
                  size: 20,
                ),
                filled: true,
                fillColor: const Color(0xFFF5F5F5),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xFF1976D2),
                    width: 1,
                  ),
                ),
              ),
            ),
          ),

          // ── Breadcrumb Title ──
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 12),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
                children: [
                  const TextSpan(text: 'Labs Test > '),
                  TextSpan(
                    text: '${widget.categoryTitle} (${widget.categorySubtitle})',
                  ),
                ],
              ),
            ),
          ),

          // ── Test Cards List ──
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: labSubTests.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DiagnosticCentersScreen(
                          categoryTitle: widget.categoryTitle,
                          categorySubtitle: widget.categorySubtitle,
                          testName: labSubTests[index]['name']!,
                        ),
                      ),
                    );
                  },
                  child: _buildTestCard(labSubTests[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}