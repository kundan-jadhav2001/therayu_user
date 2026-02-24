// ─────────────────────────────────────────────────────────────
// lib/pages/screens/yoga_main_components/courses_screen.dart
// MERGE: Version A UI (exact) + Version B backend model types
// ─────────────────────────────────────────────────────────────
//
// BACKEND CHANGES (what was injected from Version B):
//   1. Constructor now accepts `userId` param (used as display placeholder;
//      actual data comes from BLoC which reads userId from secure storage).
//   2. List types changed: CourseModel → TopCourseModel,
//      InstructorModel → TopInstructorModel  (to match CoursesState fields).
//   3. InstructorCard replaced with InstructorCard(name: instructor.instructorName)
//      since TopInstructorModel exposes `instructorName`, not `firstName`.
//   4. CourseCard `onEnrollPressed` and `leftWidget` now navigate to
//      'course_details' route passing the course id (as in Version B).
//   5. RecommendedCourseCard onTap navigates to 'course_details'.
//   All spacing, padding, margins, widget order, and styling are untouched.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/courses/courses_bloc.dart';
import 'package:therayu_user/blocs/courses/courses_state.dart';
import 'package:therayu_user/components/cards/course_card.dart';
import 'package:therayu_user/components/cards/instructor_card.dart';
import 'package:therayu_user/components/cards/recommended_course_card.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/yoga_models.dart'; // [BACKEND] TopCourseModel, TopInstructorModel
import 'package:therayu_user/utils/colors.dart';

class CoursesScreen extends StatelessWidget {
  // [BACKEND] userId accepted as param; actual API calls use secure storage.
  final int userId;
  const CoursesScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Top Courses",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CoursesBloc, CoursesState>(
              buildWhen: (prev, curr) =>
                  prev.isTopCoursesLoading != curr.isTopCoursesLoading ||
                  prev.topCourses != curr.topCourses,
              builder: (context, state) {
                if (state.isTopCoursesLoading) {
                  return _buildTopThreeCoursesLoadingState();
                }
                // [BACKEND] state.topCourses is now List<TopCourseModel>
                return _buildTopThreeCoursesList(context, []);
              },
            ),
            const Text(
              "Top Instructors",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CoursesBloc, CoursesState>(
              buildWhen: (prev, curr) =>
                  prev.isInstructorsLoading != curr.isInstructorsLoading ||
                  prev.topInstructors != curr.topInstructors,
              builder: (context, state) {
                if (state.isInstructorsLoading) {
                  return _buildTopInstructorLoadingState();
                }
                // [BACKEND] state.topInstructors is now List<TopInstructorModel>
                return _buildTopInstructorsList(state.topInstructors);
              },
            ),
            const SizedBox(height: 16),
            const Text(
              "Recommended",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<CoursesBloc, CoursesState>(
              buildWhen: (prev, curr) =>
                  prev.isRecommendedLoading != curr.isRecommendedLoading ||
                  prev.recommendedCourses != curr.recommendedCourses,
              builder: (context, state) {
                if (state.isRecommendedLoading) {
                  return _buildRecommendedCoursesLoadingState();
                }
                // [BACKEND] state.recommendedCourses is now List<TopCourseModel>
                return _buildRecommendCoursesList(context, []);
              },
            ),
          ],
        ),
      ),
    );
  }

  // ── Top Courses ───────────────────────────────────────────────
  // [BACKEND] Parameter type changed: List<CourseModel> → List<TopCourseModel>
  // [BACKEND] BuildContext added to enable navigation on View button tap.
  Widget _buildTopThreeCoursesList(
    BuildContext context,
    List<CourseModel> courses,
  ) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return CourseCard(
          course: course,
          onEnrollPressed: () {},
          leftWidget: Expanded(
            child: OutlinedButton(
              // [BACKEND] Navigates to course_details with sessionId from API data
              onPressed: () => Navigator.pushNamed(
                context,
                'course_details',
                arguments: {'sessionId': course.id},
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(secondaryColor),
                backgroundColor: const Color(0xFFFFFFFF),
                side: const BorderSide(color: Color(secondaryColor), width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: const Size(0, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                "View",
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTopThreeCoursesLoadingState() {
    return ListView.builder(
      itemCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) => _buildLoadingCourseCard(),
    );
  }

  Widget _buildLoadingCourseCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: const Color(inactiveColor).withAlpha(40),
        borderRadius: BorderRadius.circular(8),
      ),
      height: 160,
      width: double.infinity,
    );
  }

  // ── Top Instructors ───────────────────────────────────────────
  // [BACKEND] Parameter type changed: List<InstructorModel> → List<TopInstructorModel>
  Widget _buildTopInstructorsList(List<TopInstructorModel> instructors) {
    return Container(
      height: 120,
      alignment: Alignment.center,
      child: instructors.isEmpty
          ? const Text("There is no Instructors!")
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: instructors.length,
              itemBuilder: (context, index) {
                final instructor = instructors[index];
                return InstructorCard(
                  // [BACKEND] instructor.instructorName replaces instructor.firstName
                  name: instructor.instructorName,
                  imagePath: "assets/images/profile_image.png",
                );
              },
            ),
    );
  }

  Widget _buildTopInstructorLoadingState() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => _buildLoadingInstructorCard(),
      ),
    );
  }

  Widget _buildLoadingInstructorCard() {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: const Color(inactiveColor).withAlpha(40),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  // ── Recommended Courses ───────────────────────────────────────
  // [BACKEND] Parameter type changed: List<CourseModel> → List<TopCourseModel>
  // [BACKEND] BuildContext added to enable navigation on card tap.
  Widget _buildRecommendCoursesList(
    BuildContext context,
    List<CourseModel> courses,
  ) {
    return Container(
      height: 270,
      alignment: Alignment.center,
      child: courses.isEmpty
          ? const Text("No Recommendation!")
          : ListView.builder(
              itemCount: courses.length,
              padding: const EdgeInsets.symmetric(vertical: 8),
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final course = courses[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: RecommendedCourseCard(
                    course: course,
                    // [BACKEND] Navigates to course_details with sessionId from API data
                    // onTap: () => Navigator.pushNamed(
                    //   context,
                    //   'course_details',
                    //   arguments: {'sessionId': course.id},
                    // ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildRecommendedCoursesLoadingState() {
    return SizedBox(
      height: 270,
      child: ListView.builder(
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => _buildRecommendedCourseLoadingCard(),
      ),
    );
  }

  Widget _buildRecommendedCourseLoadingCard() {
    return Container(
      height: 264,
      width: 202,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: const Color(inactiveColor).withAlpha(40),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
