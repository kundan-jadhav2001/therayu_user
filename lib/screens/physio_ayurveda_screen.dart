import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:therayu_user/blocs/top_doctor/top_doctor_bloc.dart';
import 'package:therayu_user/blocs/top_doctor/top_doctor_event.dart';
import 'package:therayu_user/blocs/top_doctor/top_doctor_state.dart';
import 'package:therayu_user/screens/doctor_details_main_screen.dart';
import 'package:therayu_user/utils/colors.dart';
import 'physio_ayurved_components/treatment_tab.dart';

class PhysioAyurvedaScreen extends StatelessWidget {
  const PhysioAyurvedaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TopDoctorBloc()..add(LoadTopDoctor()),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            leading: const Icon(Icons.arrow_back, size: 22),
            title: const Text(
              "Physio and Ayurveda",
              style: TextStyle(
                fontFamily: "Poppins",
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
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    "Treatment",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: const TabBarView(children: [ExploreTab(), TreatmentTab()]),
        ),
      ),
    );
  }
}

// ================= EXPLORE TAB =================

class ExploreTab extends StatefulWidget {
  const ExploreTab({super.key});

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> {
  String? _token;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final token = await FlutterSecureStorage().read(key: "accessToken");
    if (mounted) setState(() => _token = token);
  }

  Future<void> _onRefresh() async {
    // Trigger the TopDoctorBloc to load data again
    context.read<TopDoctorBloc>().add(LoadTopDoctor());

    // Wait a bit for the data to load
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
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
                              builder: (_) => const DoctorListScreen(
                                category: "Orthopedic",
                              ),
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
                              builder: (_) => const DoctorListScreen(
                                category: "Panchkarma",
                              ),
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
            BlocBuilder<TopDoctorBloc, TopDoctorState>(
              builder: (context, state) {
                if (state is TopDoctorLoading) {
                  return SizedBox(
                    height: 162,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      itemCount: 4,
                      itemBuilder: (_, _) => _loadingDoctorCard(),
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                    ),
                  );
                }
                if (state is TopDoctorError) {
                  return Center(child: Text(state.message));
                }
                if (state is TopDoctorLoaded) {
                  if (state.topDoctorResponse.content.isEmpty) {
                    return Center(child: Text("No Top Doctor yet!"));
                  }
                  return Column(
                    children: [
                      SizedBox(
                        height: 170,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.topDoctorResponse.content.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 12),
                          padding: EdgeInsets.symmetric(vertical: 16),
                          itemBuilder: (context, index) {
                            final doctor =
                                state.topDoctorResponse.content[index];
                            return TopDoctorCard(
                              name: doctor.doctorName,
                              department: doctor.specialty,
                              rating: doctor.rating.toDouble(),
                              imagePath: doctor.profilePic,
                              doctorId: DoctorUtils.extractDoctorId(
                                doctor.profilePic,
                              ),
                              token: _token,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }
                return SizedBox.shrink();
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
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
            fontFamily: 'Poppins',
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
              color: Color(0xFF000000).withAlpha(23),
              blurRadius: 18,
              spreadRadius: 0,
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
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(primaryColor),
                  letterSpacing: -0.32,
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
  final int doctorId;
  final String? token;

  const TopDoctorCard({
    super.key,
    required this.name,
    required this.department,
    required this.rating,
    required this.imagePath,
    required this.doctorId,
    this.token,
  });

  ImageProvider _resolveImage() {
    final headers = token != null
        ? {'Authorization': 'Bearer $token'}
        : <String, String>{};
    final url = imagePath.startsWith('http')
        ? imagePath
        : "http://72.61.172.11:9001/$imagePath";
    return NetworkImage(url, headers: headers);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).pushNamed('doctor_details', arguments: doctorId),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 130,
        height: 130,
        padding: const EdgeInsets.only(top: 10, left: 7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Color(0xFF000000).withAlpha(23),
              blurRadius: 18,
              spreadRadius: 0,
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
                CircleAvatar(
                  radius: 20,
                  backgroundImage: _resolveImage(),
                  onBackgroundImageError: (exception, stackTrace) {
                    debugPrint("Error fetching image : $exception");
                  },
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2FB7B2),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.orange),
                      const SizedBox(width: 2),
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
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Doctor Name
            Text(
              "Dr. $name",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: Color(primaryColor),
                fontWeight: FontWeight.w400,
                letterSpacing: -0.32,
              ),
            ),

            const SizedBox(height: 2),

            // Department
            Text(
              department,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'Roboto',
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF939393),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _loadingDoctorCard() {
  return Container(
    width: 130,
    height: 130,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      color: const Color(inactiveColor).withAlpha(40),
    ),
  );
}

class DoctorUtils {
  static int extractDoctorId(String profilePic) {
    final parts = profilePic.split('/');
    debugPrint("extracting doctor id from profile pic link : ${parts[1]}");
    return parts.length > 1 ? int.parse(parts[1]) : 0;
  }
}
