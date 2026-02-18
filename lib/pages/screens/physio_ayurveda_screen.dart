import 'package:flutter/material.dart';
import 'package:therayu_user/pages/screens/doctor_details_main_screen.dart';
import 'package:therayu_user/pages/screens/doctor_details_screen_components/doctor_details_screen.dart';
import 'package:therayu_user/utils/colors.dart';
import 'physio_ayurved_components/treatment_tab.dart';
import 'physio_ayurved_components/doctor_list_screen.dart';

class PhysioAyurvedaScreen extends StatelessWidget {
  const PhysioAyurvedaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back, size: 22),
          title: const Text(
            "Physio and Ayurved",
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.32,
            ),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.search),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(
                child: Text(
                  "Explore",
                  style: TextStyle(
                    fontFamily: 'PoppinsRegular',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Tab(
                child: Text(
                  "Treatment",
                  style: TextStyle(
                    fontFamily: 'PoppinsRegular',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: const TabBarView(children: [ExploreTab(), TreatmentTab()]),
      ),
    );
  }
}

// ================= EXPLORE TAB =================

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------- Physiotherapy ----------------
          _sectionHeader("Physiotherapy"),
          const SizedBox(height: 12),

          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Orthopedic",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DoctorListScreen(category: "Orthopedic"),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Neurological",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoctorListScreen(
                              category: "Neurological",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Pediatric",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DoctorListScreen(category: "Pediatric"),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Sports",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DoctorListScreen(category: "Sports"),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ---------------- Ayurveda ----------------
          _sectionHeader("Ayurveda"),
          const SizedBox(height: 12),

          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Panchkarma",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const DoctorListScreen(category: "Panchkarma"),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Shalakyatantra",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const DoctorListScreen(
                              category: "Shalakyatantra",
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Row 1
              Row(
                children: [
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Balroga",
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Striroga",
                      onTap: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Row 2 (Manasik Rog BELOW)
              Row(
                children: [
                  Expanded(
                    child: CategoryListCard(
                      imagePath: "assets/images/bones.png",
                      title: "Manasik rog",
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),

          _sectionHeader("Top Doctors"),
          const SizedBox(height: 12),

          SizedBox(
            height: 120,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return const TopDoctorCard(
                  name: "Dr. John Doe",
                  department: "Orthopedic • Physiotherapy",
                  rating: 4.8,
                  imagePath: "assets/images/doctor_profile_image.png",
                );
              },
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'PoppinsRegular',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

//
// ================= CATEGORY LIST CARD =================
//

class CategoryListCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onTap;

  const CategoryListCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(imagePath, width: 24, height: 24, fit: BoxFit.contain),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontFamily: 'PoppinsRegular',
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class DoctorListScreen extends StatelessWidget {
  final String category;

  const DoctorListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        itemCount: 1,
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(
            backgroundImage: AssetImage(
              "assets/images/doctor_profile_image.png",
            ),
          ),
          title: const Text("Dr. John Doe"),
          subtitle: Text(category),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        ),
      ),
    );
  }
}

class TopDoctorCard extends StatelessWidget {
  final String name;
  final String department;
  final double rating;
  final String imagePath;

  const TopDoctorCard({
    super.key,
    required this.name,
    required this.department,
    required this.rating,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DoctorDetailsMainScreen())
      ),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 111,
        height: 109,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TOP ROW: Image + Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(radius: 18, backgroundImage: AssetImage(imagePath)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2FB7B2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.star, size: 12, color: Colors.orange),
                      SizedBox(width: 2),
                      Text(
                        "4.8",
                        style: TextStyle(
                          fontFamily: 'PoppinsRegular',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Doctor Name
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'PoppinsRegular',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 2),

            // Department
            Text(
              department,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'PoppinsRegular',
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
