import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/blocs/instructor/instructor_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_event.dart';
import 'package:therayu_user/blocs/instructor/instructor_state.dart';
import 'package:therayu_user/utils/colors.dart';

import 'instructor_profile_components/details_screen.dart';
import 'instructor_profile_components/other_course_screen.dart';
import 'instructor_profile_components/review_screen.dart';

class InstructorProfileScreen extends StatelessWidget {
  const InstructorProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InstructorBloc()..add(LoadInstructorDetails('1')),
      child: Scaffold(
        body: BlocBuilder<InstructorBloc, InstructorState>(
          builder: (context, state) {
            // Handle error state
            if (state.error != null && !state.isProfileLoading) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 48,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(state.error!),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<InstructorBloc>().add(
                          LoadInstructorDetails('1'),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            return DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  _buildProfileHeader(),
                  _buildInstructorProfileComponent(),
                  const SizedBox(height: 8),
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        const DetailsScreen(),
                        const OtherCourseScreen(),
                        const ReviewScreen(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return BlocBuilder<InstructorBloc, InstructorState>(
      buildWhen: (p, c) =>
          p.instructor != c.instructor ||
          p.isProfileLoading != c.isProfileLoading,
      builder: (context, state) {
        return SizedBox(
          height: 288,
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Background Image
              Image.asset(
                'assets/images/bhramari_image.png',
                height: 216,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // back button
              Positioned(
                left: 16,
                top: 16,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    color: const Color(primaryColor),
                  ),
                ),
              ),
              // Profile Avatar
              Positioned(
                top: 152,
                left: 24,
                child: state.isProfileLoading
                    ? Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: const Color(
                            inactiveColor,
                          ).withAlpha(40),
                        ),
                      )
                    : Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const CircleAvatar(
                          radius: 60,
                          backgroundImage: AssetImage(
                            'assets/images/profile_image.png',
                          ),
                        ),
                      ),
              ),
              // name + id
              Positioned(
                top: 228,
                left: 160,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + Verified Icon
                    if (state.isProfileLoading || state.instructor == null)
                      Container(
                        height: 20,
                        width: 120,
                        decoration: BoxDecoration(
                          color: const Color(inactiveColor).withAlpha(40),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      )
                    else
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${state.instructor!.firstName} ${state.instructor!.lastName}',
                            style: const TextStyle(
                              color: Color(primaryColor),
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                              letterSpacing: 0,
                            ),
                          ),
                          const SizedBox(width: 8),
                          SvgPicture.asset(
                            "assets/icons/instructor_profile_icons/verified_icon.svg",
                            height: 20,
                            width: 20,
                          ),
                        ],
                      ),
                    const SizedBox(height: 4),
                    // ID
                    if (state.isProfileLoading || state.instructor == null)
                      Container(
                        height: 16,
                        width: 100,
                        decoration: BoxDecoration(
                          color: const Color(inactiveColor).withAlpha(40),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      )
                    else
                      Text(
                        state.instructor!.id,
                        style: const TextStyle(
                          color: Color(0xFF605E5E),
                          fontWeight: FontWeight.w400,
                          fontSize: 15,
                          letterSpacing: 0,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      indicatorWeight: 2,
      tabs: const [
        Tab(text: 'Details'),
        Tab(text: 'Other Course'),
        Tab(text: 'Review'),
      ],
    );
  }

  Widget _buildInstructorProfileComponent() {
    return BlocBuilder<InstructorBloc, InstructorState>(
      buildWhen: (p, c) =>
          p.instructor != c.instructor ||
          p.isProfileLoading != c.isProfileLoading,
      builder: (context, state) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 1, color: const Color(0xFFF1F1F1)),
          ),
          child: IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildComponentColumn(
                  iconPath:
                      "assets/icons/instructor_profile_icons/profile_filled.svg",
                  title: "No.Student",
                  subTitle: state.isProfileLoading
                      ? "---"
                      : state.instructor?.totalStudents.toString() ?? "0",
                  isLoading: state.isProfileLoading,
                ),
                const VerticalDivider(width: 1, color: Color(0xFFF1F1F1)),
                _buildComponentColumn(
                  iconPath:
                      "assets/icons/instructor_profile_icons/briefcase_filled.svg",
                  title: state.isProfileLoading
                      ? "---"
                      : "${state.instructor?.experienceYears ?? 0} Years",
                  subTitle: "Experience",
                  isLoading: state.isProfileLoading,
                ),
                const VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: Color(0xFFF1F1F1),
                ),
                _buildComponentColumn(
                  iconPath:
                      "assets/icons/instructor_profile_icons/star_filled.svg",
                  title: state.isProfileLoading
                      ? "---"
                      : state.instructor?.rating.toStringAsFixed(1) ?? "0.0",
                  subTitle: "Rating",
                  isLoading: state.isProfileLoading,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildComponentColumn({
    required String iconPath,
    required String title,
    required String subTitle,
    bool isLoading = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            SvgPicture.asset(iconPath, height: 21, width: 21),
            const SizedBox(width: 4),
            isLoading
                ? Container(
                    height: 15,
                    width: 40,
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )
                : Text(
                    title,
                    style: const TextStyle(
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      letterSpacing: 0,
                      height: 1,
                    ),
                  ),
          ],
        ),
        const SizedBox(height: 4),
        isLoading
            ? Container(
                height: 13,
                width: 60,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(4),
                ),
              )
            : Text(
                subTitle,
                style: const TextStyle(
                  color: Color(0xFFD48B00),
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  letterSpacing: 0,
                  height: 1,
                ),
              ),
      ],
    );
  }
}
