import 'package:flutter/material.dart';
import 'doctor_details_screen.dart';

class DiagnosticCentersScreen extends StatefulWidget {
  final String categoryTitle;    // e.g. "Blood Test"
  final String categorySubtitle; // e.g. "Hematology"
  final String testName;         // e.g. "CBC"

  const DiagnosticCentersScreen({
    super.key,
    required this.categoryTitle,
    required this.categorySubtitle,
    required this.testName,
  });

  @override
  State<DiagnosticCentersScreen> createState() =>
      _DiagnosticCentersScreenState();
}

class _DiagnosticCentersScreenState extends State<DiagnosticCentersScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> diagnosticCenters = [
    {
      'name': 'Apollo Diagnostics',
      'distance': '2.1 km',
      'time': '7:00 AM – 9:00 PM',
      'location': 'Pune, Maharashtra',
      'rating': 4.8,
      'showRatingBadge': true,
      'image': 'assets/images/doctor_profile_image.png',
    },
    {
      'name': 'Apollo Diagnostics',
      'distance': '2.1 km',
      'time': '7:00 AM – 9:00 PM',
      'location': 'Pune, Maharashtra',
      'rating': 4.8,
      'showRatingBadge': false,
      'image': 'assets/images/doctor_profile_image.png',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildCenterCard(Map<String, dynamic> center) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DoctorDetailsScreen(
              centerName: center['name'],
              testName: widget.testName,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEEEEEE), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 4,
              spreadRadius: 0,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Center Image / Avatar ──
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(26),
              ),
              child: center['image'] != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.asset(
                  center['image'],
                  fit: BoxFit.cover,
                ),
              )
                  : const Icon(
                Icons.person,
                color: Colors.white,
                size: 30,
              ),
            ),

            const SizedBox(width: 12),

            // ── Center Details ──
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          center['name'],
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      center['showRatingBadge']
                          ? _buildRatingBadge(center['rating'])
                          : _buildRatingInline(center['rating']),
                    ],
                  ),

                  const SizedBox(height: 2),

                  // Distance
                  Text(
                    center['distance'],
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // Time
                  _buildInfoRow('Time', center['time']),

                  const SizedBox(height: 4),

                  // Location
                  _buildInfoRow('Location', center['location']),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Orange badge style rating (top right corner)
  Widget _buildRatingBadge(double rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFF9800),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, color: Colors.white, size: 12),
          const SizedBox(width: 3),
          Text(
            rating.toString(),
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Inline star + rating + "Rating" label style
  Widget _buildRatingInline(double rating) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: Color(0xFFFF9800), size: 14),
            const SizedBox(width: 3),
            Text(
              rating.toString(),
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
        const Text(
          'Rating',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: Color(0xFF9E9E9E),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 55,
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: Color(0xFF9E9E9E),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ),
      ],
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
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1A1A),
                ),
                children: [
                  const TextSpan(text: 'Labs Test > '),
                  TextSpan(
                    text: '${widget.categoryTitle} (${widget.categorySubtitle}) > ',
                  ),
                  TextSpan(text: widget.testName),
                ],
              ),
            ),
          ),

          // ── Diagnostic Centers List ──
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: diagnosticCenters.length,
              itemBuilder: (context, index) {
                return _buildCenterCard(diagnosticCenters[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}