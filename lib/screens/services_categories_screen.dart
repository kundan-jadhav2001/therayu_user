import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'sub_catagories_screen.dart';

class ServicesCategoriesScreen extends StatefulWidget {
  const ServicesCategoriesScreen({super.key});

  @override
  State<ServicesCategoriesScreen> createState() => _ServicesCategoriesScreenState();
}

class _ServicesCategoriesScreenState extends State<ServicesCategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();

  // Lab Tests data
  final List<Map<String, dynamic>> labTests = [
    {
      'icon': Icons.water_drop,
      'title': 'Blood Test',
      'subtitle': 'Hematology',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.science,
      'title': 'Urine Tests',
      'subtitle': 'Urine Examination',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.biotech,
      'title': 'Stool Test',
      'subtitle': 'Stool Examination',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.favorite,
      'title': 'Cholesterol Test',
      'subtitle': 'Lipid Profile',
      'iconColor': Color(0xFFE91E63),
      'bgColor': Color(0xFFFCE4EC),
    },
    {
      'icon': Icons.water_drop,
      'title': 'Clotting Tests',
      'subtitle': 'Coagulation Studies',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.water_drop,
      'title': 'Kidney Tests',
      'subtitle': 'Renal Function Test',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.monitor_heart,
      'title': 'Diabetes Tests',
      'subtitle': 'Diabetic Profile',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.water_drop,
      'title': 'Liver Tests',
      'subtitle': 'Liver Function Test',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.add_circle,
      'title': 'Infection Tests',
      'subtitle': 'Serology',
      'iconColor': Color(0xFF4CAF50),
      'bgColor': Color(0xFFE8F5E9),
    },
    {
      'icon': FontAwesomeIcons.dna,
      'title': 'Hormone Tests',
      'subtitle': 'Hormones',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.local_hospital,
      'title': 'Cancer Screening',
      'subtitle': 'Tumor Markers',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.science,
      'title': 'Other Tests',
      'subtitle': 'Other Biochemistry',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
  ];

  // Scans data
  final List<Map<String, dynamic>> scans = [
    {
      'icon': Icons.contactless,
      'title': 'X-Ray & Basic\nImaging',
      'subtitle': '',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.water_drop,
      'title': 'Ultrasound &\nDoppler',
      'subtitle': '',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.blur_circular,
      'title': 'CT & MRI\nScans',
      'subtitle': '',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.monitor_heart,
      'title': 'Heart, Brain &\nNerve Scans',
      'subtitle': '',
      'iconColor': Color(0xFFE91E63),
      'bgColor': Color(0xFFFCE4EC),
    },
    {
      'icon': Icons.accessibility_new,
      'title': 'Bone, Joint &\nDental Scans',
      'subtitle': '',
      'iconColor': Color(0xFF4DB6AC),
      'bgColor': Color(0xFFE0F7FA),
    },
    {
      'icon': Icons.pregnant_woman,
      'title': "Women's Health\n& Pregnancy",
      'subtitle': '',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.local_hospital,
      'title': 'Cancer &\nAdvanced Scans',
      'subtitle': '',
      'iconColor': Color(0xFFFF9800),
      'bgColor': Color(0xFFFFF3E0),
    },
    {
      'icon': Icons.health_and_safety,
      'title': 'Full Body &\nPreventive Scans',
      'subtitle': '',
      'iconColor': Color(0xFF4CAF50),
      'bgColor': Color(0xFFE8F5E9),
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildCategoryItem(
      IconData icon,
      String title,
      String subtitle,
      Color iconColor,
      Color bgColor, {
        bool multiline = false,
      }) {
    // FontAwesome icons have a different fontFamily — detect and render accordingly
    final bool isFaIcon = icon.fontFamily == 'FontAwesomeSolid' ||
        icon.fontFamily == 'FontAwesomeRegular' ||
        icon.fontFamily == 'FontAwesomeBrands' ||
        icon.fontPackage == 'font_awesome_flutter';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFEEEEEE),
          width: 1,
        ),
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
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: isFaIcon
                  ? FaIcon(icon, color: iconColor, size: 20)
                  : Icon(icon, color: iconColor, size: 22),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A1A),
                    height: 1.3,
                  ),
                  maxLines: multiline ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF9E9E9E),
                      height: 1.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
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
      body: SingleChildScrollView(
        child: Column(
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

            // ── Labs Test Section ──
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 8),
              child: Text(
                'Labs Test',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 2.7,
                children: labTests.map((test) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SubCatagoriesScreen(
                            categoryTitle: test['title'],
                            categorySubtitle: test['subtitle'],
                          ),
                        ),
                      );
                    },
                    child: _buildCategoryItem(
                      test['icon'],
                      test['title'],
                      test['subtitle'],
                      test['iconColor'],
                      test['bgColor'],
                    ),
                  );
                }).toList(),
              ),
            ),

            // ── Scans Section ──
            const Padding(
              padding: EdgeInsets.only(left: 16, right: 16, top: 20, bottom: 8),
              child: Text(
                'Scans',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 2.3,
                children: scans.map((scan) {
                  return _buildCategoryItem(
                    scan['icon'],
                    scan['title'],
                    scan['subtitle'],
                    scan['iconColor'],
                    scan['bgColor'],
                    multiline: true,
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}