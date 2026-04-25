import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/loading_state/loading_dr_info_state.dart';
import 'package:therayu_user/components/loading_state/loading_summary.dart';
import 'package:therayu_user/models/user_profile/personal_profile_model.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileDetailsScreen extends StatelessWidget {
  final PersonalProfileModel? personalProfile;
  final bool isLoading;
  const UserProfileDetailsScreen({
    super.key,
    required this.personalProfile,
    this.isLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoadingDrInfoState(),
              const SizedBox(height: 16),
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              _buildCommonCard(child: LoadingSummary(count: 5)),
              const SizedBox(height: 16),
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 3,
                itemBuilder: (_, _) {
                  return _buildCommonCard(child: LoadingSummary(count: 2));
                },
                separatorBuilder: (_, _) {
                  return const SizedBox(height: 8);
                },
              ),
            ],
          ),
        ),
      );
    }

    if (personalProfile == null) {
      return Center(child: Text("No User Data!"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserInfoCard(
              noOfVisit: personalProfile!.visitsDone ?? 0,
              lastVisit: personalProfile!.lastVisit ?? DateTime(2025),
              rating: personalProfile!.healthRating ?? 0,
            ),
            const SizedBox(height: 16),
            _buildHealthSummarySection(
              healthSummary: personalProfile!.healthSummary,
            ),
            const SizedBox(height: 16),
            _buildPreviousReportsSection(
              previousReports: personalProfile!.reports ?? [],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoCard({
    required int noOfVisit,
    required DateTime lastVisit,
    required double rating,
  }) {
    return _buildCommonCard(
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildUserInfoColumn(
              value: noOfVisit >= 150
                  ? '$noOfVisit'
                  : noOfVisit >= 100
                  ? '100+'
                  : noOfVisit >= 50
                  ? '50+'
                  : '$noOfVisit',
              label: "Visits Done",
            ),
            const VerticalDivider(color: Color(0xFFD9D9D9), thickness: 2),
            _buildUserInfoColumn(
              value: DateFormat('dd MMM yyyy').format(lastVisit),
              label: "Last Visit",
            ),
            const VerticalDivider(color: Color(0xFFD9D9D9), thickness: 2),
            _buildUserInfoColumn(
              value: '$rating',
              label: "Health Rating",
              showStar: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoColumn({
    required String value,
    required String label,
    bool showStar = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            if (showStar)
              SvgPicture.asset(
                "assets/icons/instructor_profile_icons/rating_star_filled.svg",
                height: 11,
                width: 11,
              ),
            if (showStar) const SizedBox(width: 6),
            Text(
              value,
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(0xFF939393),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.32,
          ),
        ),
      ],
    );
  }

  Widget _buildHealthSummarySection({
    required HealthSummaryModel? healthSummary,
  }) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/clipboard_article_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Health Summary",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _buildCommonCard(
          child: Column(
            spacing: 4,
            children: [
              _buildSummaryRow(
                title: "Issue",
                subTitle: healthSummary!.issue ?? "",
              ),
              _buildSummaryRow(
                title: "Allergies",
                subTitle: healthSummary.allergies ?? "",
              ),
              _buildSummaryRow(
                title: "Medications",
                subTitle: healthSummary.medications ?? "",
              ),
              _buildSummaryRow(
                title: "Life Style",
                subTitle: healthSummary.lifeStyle ?? "",
              ),
              _buildSummaryRow(
                title: "sleep Duration",
                subTitle:
                    "${healthSummary.minSleep} - ${healthSummary.maxSleep} hrs",
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow({required String title, required String subTitle}) {
    return Row(
      children: [
        Text(
          '$title : ',
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(0xFF797373),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
        ),
        Text(
          subTitle,
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }

  Widget _buildPreviousReportsSection({
    required List<ProfileReportModel> previousReports,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/life_line_report_icon.svg',
              height: 20,
              width: 18,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Previous Reports",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: previousReports.length,
          itemBuilder: (_, index) {
            final report = previousReports[index];
            return _buildReportCard(
              date: report.date ?? DateTime(2025),
              fileName: report.file ?? "",
            );
          },
          separatorBuilder: (_, _) {
            return const SizedBox(height: 8);
          },
        ),
      ],
    );
  }

  Widget _buildReportCard({required DateTime date, required String fileName}) {
    return _buildCommonCard(
      child: Column(
        children: [
          Row(
            children: [
              const Text(
                'Date : ',
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(0xFF797373),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
              Text(
                DateFormat('dd MMMM yyyy').format(date),
                style: const TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(primaryColor),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Text(
                'File : ',
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(0xFF797373),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
              Text(
                fileName,
                style: const TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(activeColor),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCommonCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 4),
            blurRadius: 18,
            spreadRadius: 0,
            color: const Color(primaryColor).withAlpha(25),
          ),
        ],
      ),
      child: child,
    );
  }
}
