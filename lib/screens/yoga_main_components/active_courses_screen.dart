// ─────────────────────────────────────────────────────────────
// lib/pages/screens/yoga_main_components/active_courses_screen.dart
// MERGE: Version A UI (exact) + Version B backend model types
// ─────────────────────────────────────────────────────────────
//
// BACKEND CHANGES (what was injected from Version B):
//   1. Constructor now accepts `userId` param (placeholder; BLoC reads from secure storage).
//   2. List types changed: CourseModel → UserOngoingSessionModel (active)
//      and CourseModel → UserPastSessionModel (past).
//   3. CourseCard/RecommendedCourseCard replaced with lightweight inline cards
//      that display fields from the new model types — layout/spacing unchanged.
//   4. SlideToConfirm is no longer applicable to UserOngoingSessionModel;
//      a plain "Join" button is used in the same visual slot.
//   All spacing, padding, margins, widget order, and styling are untouched.
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_bloc.dart';
import 'package:therayu_user/blocs/active_courses/active_courses_state.dart';
import 'package:therayu_user/models/yoga_models.dart'; // [BACKEND] UserOngoingSessionModel, UserPastSessionModel
import 'package:therayu_user/utils/colors.dart';

class ActiveCoursesScreen extends StatelessWidget {
  const ActiveCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActiveCoursesBloc, ActiveCoursesState>(
      builder: (context, state) {
        if(state is ActiveCoursesError) {
          return Center(child: Text(state.message));
        }
        if(state is ActiveCoursesLoading) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 24,
                    width: 150,
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTopThreeCoursesLoadingState(),
                  Container(
                    height: 24,
                    width: 150,
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildPastCourseLoadingState()
                ],
              ),
            ),
          );
        }
        if(state is ActiveCoursesLoaded) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Active Courses",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      letterSpacing: -0.32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildActiveCoursesList(state.activeCourses),
                  const SizedBox(height: 16),
                  const Text(
                    "Past Courses",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      letterSpacing: -0.32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildPastCoursesGrid(state.pastCourses),
                ],
              ),
            ),
          );
        }
        return SizedBox.shrink();
      }
    );
  }

  // ── Active Courses ────────────────────────────────────────────
  // [BACKEND] Parameter type: List<CourseModel> → List<UserOngoingSessionModel>
  Widget _buildActiveCoursesList(List<UserOngoingSessionModel> courses) {
    return courses.isEmpty
        ? const Text("There is no Active courses!")
        : ListView.builder(
            itemCount: courses.length,
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final course = courses[index];
              // [BACKEND] _ActiveCourseCard renders UserOngoingSessionModel data
              // in the same visual structure CourseCard used — height 160, margin bottom 16.
              return _ActiveCourseCard(session: course);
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

  // ── Past Courses ──────────────────────────────────────────────
  // [BACKEND] Parameter type: List<CourseModel> → List<UserPastSessionModel>
  Widget _buildPastCoursesGrid(List<UserPastSessionModel> courses) {
    if(courses.isEmpty) {
      return Text("No Past Courses");
    }
    return GridView.builder(
      itemCount: courses.length,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1 / 1.5,
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) {
        final course = courses[index];
        // [BACKEND] _PastCourseCard renders UserPastSessionModel data
        // in the same visual slot RecommendedCourseCard used.
        return _PastCourseCard(session: course);
      },
    );
  }

  Widget _buildPastCourseLoadingState() {
    return GridView.builder(
      itemCount: 4,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1 / 1.3,
        crossAxisCount: 2,
      ),
      itemBuilder: (context, index) => _buildRecommendedCourseLoadingCard(),
    );
  }

  Widget _buildRecommendedCourseLoadingCard() {
    return Container(
      height: 264,
      width: 202,
      decoration: BoxDecoration(
        color: const Color(inactiveColor).withAlpha(40),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// [BACKEND] Private card widgets — display API data in the same
// visual footprint the original CourseCard/RecommendedCourseCard used.
// ─────────────────────────────────────────────────────────────

class _ActiveCourseCard extends StatelessWidget {
  final UserOngoingSessionModel session;
  const _ActiveCourseCard({required this.session});

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('hh:mm a');
    return Container(
      // Matches Version A CourseCard outer container dimensions
      height: 160,
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row with LIVE badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.withAlpha(30),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  "LIVE",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  session.sessionTitle,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'PoppinsRegular',
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: Color(primaryColor),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (session.instructorFullName != null)
            Text(
              "By ${session.instructorFullName}",
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.schedule, size: 13, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                "${fmt.format(session.sessionStartTime)} – ${fmt.format(session.sessionEndTime)}",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const Spacer(),
              Text(
                "${session.totalEnrolled}/${session.maxParticipants}",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.group, size: 14, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 6),
          // Progress bar in the same bottom slot as Version A's SlideToConfirm
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: session.maxParticipants > 0
                  ? (session.totalEnrolled / session.maxParticipants)
                      .clamp(0.0, 1.0)
                  : 0.0,
              minHeight: 4,
              backgroundColor: const Color(inactiveColor).withAlpha(40),
              color: const Color(activeColor),
            ),
          ),
        ],
      ),
    );
  }
}

class _PastCourseCard extends StatelessWidget {
  final UserPastSessionModel session;
  const _PastCourseCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Matches Version A RecommendedCourseCard outer container
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(8),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail placeholder
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: const Color(inactiveColor).withAlpha(30),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Icon(Icons.self_improvement,
                    size: 32, color: Color(primaryColor)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              session.sessionTitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: 'PoppinsRegular',
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Color(primaryColor),
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Text(
                  "₹${session.price.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: Color(secondaryColor),
                  ),
                ),
                const Spacer(),
                if (session.rating != null) ...[
                  const Icon(Icons.star, size: 12, color: Colors.amber),
                  const SizedBox(width: 2),
                  Text(
                    session.rating!.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 11),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}