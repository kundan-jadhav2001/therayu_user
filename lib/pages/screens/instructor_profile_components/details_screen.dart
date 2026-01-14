import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/blocs/instructor/instructor_bloc.dart';
import 'package:therayu_user/blocs/instructor/instructor_state.dart';
import 'package:therayu_user/utils/colors.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InstructorBloc, InstructorState>(
      buildWhen: (p, c) =>
          p.instructor != c.instructor ||
          p.isProfileLoading != c.isProfileLoading,
      builder: (context, state) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "About Doctor",
                  style: TextStyle(
                    fontFamily: "PoppinsRegular",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.32,
                  ),
                ),
                const SizedBox(height: 16.0),
                // bio
                _buildBioSection(state),

                const SizedBox(height: 16.0),
                if (state.isProfileLoading)
                  _buildLoadingState()
                else
                  _buildDetailContent(
                    category: "Experience",
                    title: "Senior Orthopedic Physiotherapist",
                    address: "Apollo Hospitals, Mumbai",
                    duration: "2018 – 2023",
                  ),
                const SizedBox(height: 16.0),
                if (state.isProfileLoading)
                  _buildLoadingState()
                else
                  _buildDetailContent(
                    category: "Class",
                    title: "Therayu Yoga Center",
                    address:
                        "Shop 5, 2nd Floor, Lotus Plaza, Opp. Amber Park, Kanchan Nagar Road, Bandra West, Mumbai — 400050",
                  ),
                const SizedBox(height: 16.0),
                if (state.isProfileLoading)
                  _buildLoadingState()
                else
                  _buildDetailContent(
                    category: "Education",
                    title: "Yoga Master",
                    address: "XYZ University",
                    duration: "2021 – 2023",
                  ),
                const SizedBox(height: 16.0),
                if (state.isProfileLoading)
                  _buildLoadingState()
                else
                  _buildDetailContent(
                    category: "Licensing / Registration",
                    title: "Registration Yoga Master",
                    address: "abcd...",
                    duration: "Issued 2021",
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBioSection(InstructorState state) {
    if (state.isProfileLoading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 14,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 14,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 14,
            width: 200,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      );
    }

    return Text(
      state.instructor?.bio ?? "Nothing in bio!",
      style: const TextStyle(
        color: Color(0xFF797373),
        fontFamily: "PoppinsRegular",
        fontSize: 13,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
      ),
    );
  }

  Widget _buildLoadingState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 16,
          width: 200,
          decoration: BoxDecoration(
            color: const Color(inactiveColor).withAlpha(40),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(inactiveColor).withAlpha(40),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 14,
                  width: 250,
                  decoration: BoxDecoration(
                    color: const Color(inactiveColor).withAlpha(40),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 13,
                  width: 300,
                  decoration: BoxDecoration(
                    color: const Color(inactiveColor).withAlpha(40),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 13,
                  width: 200,
                  decoration: BoxDecoration(
                    color: const Color(inactiveColor).withAlpha(40),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 13,
                  width: 150,
                  decoration: BoxDecoration(
                    color: const Color(inactiveColor).withAlpha(40),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailContent({
    required String category,
    required String title,
    required String address,
    String? duration,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category,
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.32,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFFAEBCD),
                borderRadius: BorderRadius.circular(2),
              ),
              child: SvgPicture.asset(
                "assets/icons/instructor_profile_icons/home_work_outlined.svg",
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(primaryColor),
                    fontFamily: "PoppinsRegular",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.32,
                  ),
                ),
                Text(
                  address,
                  style: const TextStyle(
                    color: Color(0xFF797373),
                    fontFamily: "PoppinsRegular",
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.32,
                  ),
                ),
                if (duration != null)
                  Text(
                    duration,
                    style: const TextStyle(
                      color: Color(primaryColor),
                      fontFamily: "PoppinsRegular",
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
