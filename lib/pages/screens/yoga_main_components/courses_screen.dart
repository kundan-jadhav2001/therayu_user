import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/courses/courses_bloc.dart';
import 'package:therayu_user/blocs/courses/courses_state.dart';
import 'package:therayu_user/components/cards/course_card.dart';
import 'package:therayu_user/components/cards/instructor_card.dart';
import 'package:therayu_user/components/cards/recommended_course_card.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/instructor_model.dart';
import 'package:therayu_user/utils/colors.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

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
                return _buildTopThreeCoursesList(state.topCourses);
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
                if(state.isInstructorsLoading) {
                  return _buildTopInstructorLoadingState();
                }
                return _buildTopInstructorsList(state.topInstructors);
              }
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
                if(state.isRecommendedLoading) {
                  return _buildRecommendedCoursesLoadingState();
                }
                return _buildRecommendCoursesList(state.recommendedCourses);
              }
            ),
          ],
        ),
      ),
    );
  }

  // top three courses
  Widget _buildTopThreeCoursesList(List<CourseModel> courses) {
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
              onPressed: () => Navigator.pushNamed(context, 'course_details'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(secondaryColor),
                backgroundColor: const Color(0xFFFFFFFF),
                side: BorderSide(color: const Color(secondaryColor), width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: const Size(0, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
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
      physics: NeverScrollableScrollPhysics(),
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

  // top instructors
  Widget _buildTopInstructorsList(List<InstructorModel> instructors) {
    return Container(
      height: 120,
      alignment: Alignment.center,
      child: instructors.isEmpty
          ? Text("There is no Instructors!")
          : ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: instructors.length,
        itemBuilder: (context, index) {
          final instructor = instructors[index];
          return InstructorCard(
            name: instructor.firstName,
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

  // recommended courses
  Widget _buildRecommendCoursesList(List<CourseModel> courses) {
    return Container(
      height: 270,
      alignment: Alignment.center,
      child: courses.isEmpty ? Text("No Recommendation!") : ListView.builder(
        itemCount: courses.length,
        padding: EdgeInsets.symmetric(vertical: 8),
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: RecommendedCourseCard(course: course),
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
