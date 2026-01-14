import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_bloc.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_state.dart';
import 'package:therayu_user/components/buttons/slidable_button.dart';
import 'package:therayu_user/components/cards/course_card.dart';
import 'package:therayu_user/components/cards/recommended_course_card.dart';
import 'package:therayu_user/models/course_model.dart';
import 'package:therayu_user/models/course_schedule_model.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/enums.dart';

class ActiveCoursesScreen extends StatelessWidget {
  const ActiveCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Active Courses",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<ActiveCoursesBloc, ActiveCoursesState>(
              builder: (context, state) {
                if(state.isActiveCourseLoading) {
                  return _buildTopThreeCoursesLoadingState();
                }
                return _buildActiveCoursesList(state.activeCourses);
              },
            ),
            const SizedBox(height: 16),
            const Text(
              "Past Courses",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontWeight: FontWeight.w600,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 16),
            BlocBuilder<ActiveCoursesBloc, ActiveCoursesState>(
              builder: (context, state) {
                if(state.isPastCoursesLoading) {
                  return _buildPastCourseLoadingState();
                }
                return _buildPastCoursesGrid(state.pastCourses);
              },
            ),
          ],
        ),
      ),
    );
  }

  // active courses
  Widget _buildActiveCoursesList(List<CourseModel> courses) {
    return courses.isEmpty ? Text("There is no Active courses!"): ListView.builder(
      itemCount: courses.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final course = courses[index];
        return CourseCard(
          course: course,
          onEnrollPressed: () {}, // ignore for active course
          slideButton: SlideToConfirm(onConfirm: (){}),
          showExpiry: true,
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

  // past courses
  Widget _buildPastCoursesGrid(List<CourseModel> courses) {
    return GridView.builder(
      itemCount: courses.length,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1 / 1.5,
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        final course = courses[index];
        return RecommendedCourseCard(course: course);
      },
    );
  }
  Widget _buildPastCourseLoadingState() {
    return GridView.builder(
      itemCount: 4,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1 / 1.3,
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        return _buildRecommendedCourseLoadingCard();
      },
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
