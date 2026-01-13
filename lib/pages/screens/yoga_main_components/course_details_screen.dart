import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therayu_user/components/dialogs/course_details_dialog.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/enums.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Yoga",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontWeight: FontWeight.w700,
            fontSize: 16,
            letterSpacing: -0.32,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildCourseImage(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCourseHeader(),
                  const SizedBox(height: 16),
                  _buildCourseDescription(),
                  _buildCourseInfo(),
                  const SizedBox(height: 16),
                  const Text(
                    "Class Overview",
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      letterSpacing: -0.32,
                    ),
                  ),
                  _buildClassOverview(),
                  _buildEnrollButton(context, CourseModel(
                    id: '4',
                    title: 'Advanced Orthopedic Rehabilitation',
                    thumbnail: '',
                    instructorId: InstructorObject(id: '1', instructorName: "Jane Smith"),
                    level: CourseLevel.advanced,
                    type: CourseType.personal,
                    mode: CourseMode.offline,
                    rating: 4.8,
                    totalReviews: 12,
                    price: 1999.00,
                    durationInMinutes: 60,
                    maxStudents: 1,
                    enrolledStudents: 0,
                    schedules: [],
                    isActive: true,
                  ),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseImage() {
    return SizedBox(
      height: 312,
      child: Stack(
        children: [
          // background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/bhramari_image.png',
              fit: BoxFit.cover,
            ),
          ),

          // gradient color
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFFFBB39).withAlpha(40),
                    const Color(0xFFFFBB39).withAlpha(80),
                  ],
                ),
              ),
            ),
          ),

          // course type
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(secondaryColor),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: const Text(
                "Intermediate",
                style: TextStyle(
                  fontFamily: 'PoppinsRegular',
                  color: Color(0xFFFFFFFF),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(primaryColor).withAlpha(180),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topLeft: Radius.circular(8),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    "assets/icons/instructor_profile_icons/rating_star_filled.svg",
                    height: 10,
                    width: 10,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    "4.5",
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    "[30 Reviews]",
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 64,
            left: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF1A3B47),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: const Text(
                "₹1800",
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Text(
                "Course Details",
                style: TextStyle(
                  fontFamily: 'PoppinsRegular',
                  color: Color(activeColor),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.32,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundImage: AssetImage('assets/images/profile_image.png'),
            ),
            SizedBox(width: 8),
            Text(
              "By Chris Doe",
              style: const TextStyle(
                fontFamily: 'PoppinsRegular',
                color: Color(secondaryColor),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCourseDescription() {
    return Text(
      "This course is designed to relieve tension, improve flexibility, and strengthen the muscles around the lower back using therapeutic yoga techniques. Ideal for people with sedentary lifestyles, desk jobs, or yoga chronic pain.",
      style: const TextStyle(
        fontFamily: 'PoppinsRegular',
        color: Color(primaryColor),
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      ),
    );
  }

  Widget _buildCourseInfo() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildInfoCard(label: 'Style', value: 'type'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfoCard(label: 'Type', value: 'Group'),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _buildInfoCard(label: 'Category', value: 'Beginner'),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfoCard(label: 'Timing', value: '45min'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoCard({required String label, required String value}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      margin: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: BoxBorder.all(
          width: 1,
          color: const Color(primaryColor).withAlpha(20),
        ),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            "assets/icons/bottom_nav_bar_icons/yoga_outlined.svg",
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              const Color(activeColor),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF939393),
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '• $value',
                style: const TextStyle(
                  fontFamily: 'PoppinsRegular',
                  color: Color(primaryColor),
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClassOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        _buildClassItem(
          title: "Foundations & Grounding",
          instructor: "Chris Doe",
          duration: "6 min",
          level: "All Level",
        ),
        _buildClassItem(
          title: "Spinal Flexibility & Back Health",
          instructor: "Chris Doe",
          duration: "6 min",
          level: "Beginner",
        ),
        _buildClassItem(
          title: "Hip Opening",
          instructor: "Chris Doe",
          duration: "5 min",
          level: "Beginner",
        ),
        _buildClassItem(
          title: "Strength & Core Stability",
          instructor: "Chris Doe",
          duration: "16 min",
          level: "Beginner",
        ),
        _buildClassItem(
          title: "Balance & Focus",
          instructor: "Chris Doe",
          duration: "5 min",
          level: "Beginner",
        ),
      ],
    );
  }

  Widget _buildClassItem({
    required String title,
    required String instructor,
    required String duration,
    required String level,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 20),
            blurRadius: 40,
            spreadRadius: 0,
            color: const Color(0xFF24201E).withAlpha(8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(primaryColor),
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Instructor : $instructor",
            style: const TextStyle(
              color: Color(primaryColor),
              fontSize: 13,
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "• $duration • $level",
            style: const TextStyle(
              fontFamily: 'PoppinsRegular',
              color: Color(0xFFAAAAAA),
              fontSize: 10,
              fontWeight: FontWeight.w400,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnrollButton(BuildContext context, CourseModel course) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: FilledButton(
        onPressed: () => showCourseDetailsDialog(context, course),
        style: FilledButton.styleFrom(
          foregroundColor: const Color(0xFFFFFFFF),
          backgroundColor: const Color(secondaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          minimumSize: const Size(0, 30),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: const Text(
          "Enroll Now",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }

  void showCourseDetailsDialog(BuildContext context, CourseModel course) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CourseDetailsDialog(course: course),
    );
  }

}
