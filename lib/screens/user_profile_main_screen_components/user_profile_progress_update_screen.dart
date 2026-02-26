import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:therayu_user/components/loading_state/loading_summary.dart';
import 'package:therayu_user/models/user_profile/progress_model.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileProgressUpdateScreen extends StatelessWidget {
  final bool isLoading;
  final ProgressModel? progressModel;
  const UserProfileProgressUpdateScreen({
    super.key,
    this.isLoading = true,
    required this.progressModel,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              _loadingProgressGrids(2, 174 / 62),
              const SizedBox(height: 16),
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              _loadingProgressGrids(4, 174 / 62),
              const SizedBox(height: 16),
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              _loadingProgressGrids(2, 168 / 84),
              const SizedBox(height: 16),
              _buildCommonCard(child: LoadingSummary(count: 1)),
              const SizedBox(height: 8),
              _buildCommonCard(child: LoadingSummary(count: 1)),
              const SizedBox(height: 16),
              Container(
                height: 20,
                width: 160,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 8),
              _loadingProgressGrids(2, 168 / 84),
              const SizedBox(height: 16),
              _buildCommonCard(child: LoadingSummary(count: 1)),
              const SizedBox(height: 8),
              _buildCommonCard(child: LoadingSummary(count: 1)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    }

    if (progressModel == null) {
      return Center(child: Text("No user Data!"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            _buildProgressTrackingSection(),
            const SizedBox(height: 8),
            _buildOverallProgressSection(),
            const SizedBox(height: 8),
            _buildCurrentProgressSection(),
            const SizedBox(height: 8),
            _buildProgressInfoSection(
              key: "Progress",
              value: "Awareness Improved",
            ),
            const SizedBox(height: 8),
            _buildProgressInfoSection(
              key: "Function Activity",
              value: "Smooth transitions (sit to stand)",
            ),
            const SizedBox(height: 8),
            _buildLastWeekProgressSection(),
            const SizedBox(height: 8),
            _buildProgressInfoSection(
              key: "Focus",
              value: "Core strengthening & mobility",
            ),
            const SizedBox(height: 8),
            _buildProgressInfoSection(
              key: "Improvement",
              value: "Better lumbar control, less stiffness",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressInfoSection({
    required String key,
    required String value,
  }) {
    return _buildCommonCard(
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$key: ",
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(0xFF797373),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressTrackingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/progress_graph_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Progress Tracking",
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
        const SizedBox(height: 8),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: 2,
          childAspectRatio: 174 / 62,
          crossAxisSpacing: 8,
          children: [
            _buildProgressKeyValueCard(
              key: "Exercise Allotted",
              value: "${progressModel!.exerciseAllotted}",
            ),
            _buildProgressKeyValueCard(
              key: "Exercise Done",
              value: "${progressModel!.exerciseDone}",
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildOverallProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Overall Progress",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.32,
          ),
        ),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: 2,
          childAspectRatio: 174 / 62,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          children: [
            _buildOverallProgressKeyValueCard(
              key: "Pain Reduced",
              pastValue: "${progressModel!.pastPain}",
              presentValue: "${progressModel!.presentPain}",
            ),
            _buildOverallProgressKeyValueCard(
              key: "Mobility Improved",
              pastValue: "${(progressModel!.pastMobility * 100).toInt()}%",
              presentValue:
                  "${(progressModel!.presentMobility * 100).toInt()}%",
            ),
            _buildOverallProgressKeyValueCard(
              key: "Forward Bend",
              pastValue: "${progressModel!.pastForwardBend}°",
              presentValue:
                  "+${progressModel!.presentForwardBend - progressModel!.pastForwardBend}°",
            ),
            _buildOverallProgressKeyValueCard(
              key: "Backward Bend",
              pastValue: "${progressModel!.pastBackwardBend}°",
              presentValue:
                  "+${progressModel!.presentBackwardBend - progressModel!.pastBackwardBend}°",
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCurrentProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Current Progress",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.32,
          ),
        ),
        const SizedBox(height: 8),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: 2,
          childAspectRatio: 168 / 85,
          crossAxisSpacing: 8,
          children: [
            _commonPercentIndicatorCard(
              title: "Pain Level",
              valueInPercent: progressModel!.pastPain == 0
                  ? 0
                  : progressModel!.presentPain / progressModel!.pastPain,
              subTitle:
                  "${progressModel!.presentPain} of ${progressModel!.pastPain}",
              foregroundColor: Color(activeColor),
              backgroundColor: Color(activeColor).withAlpha(90),
            ),
            _commonPercentIndicatorCard(
              title: "Mobility",
              valueInPercent: progressModel!.presentMobility,
              subTitle: "${progressModel!.presentMobility * 100}%",
              foregroundColor: Color(secondaryColor),
              backgroundColor: Color(secondaryColor).withAlpha(90),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLastWeekProgressSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Last Week",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.32,
              ),
            ),
            const Text(
              "(15 May - 21 May)",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(0xFF939393),
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: 2,
          childAspectRatio: 168 / 85,
          crossAxisSpacing: 8,
          children: [
            _commonPercentIndicatorCard(
              title: "Pain Level",
              valueInPercent: 2 / 8,
              subTitle: "2 of 8",
              foregroundColor: Color(activeColor),
              backgroundColor: Color(activeColor).withAlpha(90),
            ),
            _commonPercentIndicatorCard(
              title: "Mobility",
              valueInPercent: progressModel!.pastMobility,
              subTitle: "${(progressModel!.pastMobility * 100).toInt()}%",
              foregroundColor: Color(secondaryColor),
              backgroundColor: Color(secondaryColor).withAlpha(90),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressKeyValueCard({
    required String key,
    required String value,
  }) {
    return _buildCommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            key,
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(0xFF5A5A5A),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.32,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallProgressKeyValueCard({
    required String key,
    required String pastValue,
    required String presentValue,
  }) {
    return _buildCommonCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            key,
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(0xFF5A5A5A),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.32,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                pastValue,
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(primaryColor),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.32,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded),
              const SizedBox(width: 8),
              Text(
                presentValue,
                style: TextStyle(
                  fontFamily: "PoppinsRegular",
                  color: Color(primaryColor),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.32,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _commonPercentIndicatorCard({
    required String title,
    required double valueInPercent,
    required String subTitle,
    required Color foregroundColor,
    required Color backgroundColor,
  }) {
    return _buildCommonCard(
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: 32,
            percent: valueInPercent,
            center: Text(
              subTitle,
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.32,
              ),
            ),
            backgroundColor: backgroundColor,
            progressColor: foregroundColor,
          ),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: foregroundColor,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommonCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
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

  Widget _loadingProgressGrids(int count, double aspectRatio) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: aspectRatio,
      ),
      itemCount: count,
      itemBuilder: (_, _) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(inactiveColor).withAlpha(40),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}
