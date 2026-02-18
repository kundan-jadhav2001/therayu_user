import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/loading_state/loading_summary.dart';
import 'package:therayu_user/models/user_profile/treatment_plan_model.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileTreatmentPlanScreen extends StatefulWidget {
  final bool isLoading;
  final TreatmentPlanModel? treatmentPlanModel;
  const UserProfileTreatmentPlanScreen({
    super.key,
    this.isLoading = true,
    required this.treatmentPlanModel,
  });

  @override
  State<UserProfileTreatmentPlanScreen> createState() =>
      _UserProfileTreatmentPlanScreenState();
}

class _UserProfileTreatmentPlanScreenState
    extends State<UserProfileTreatmentPlanScreen> {
  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoadingSummary(count: 4),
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
              Container(
                height: 160,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(inactiveColor).withAlpha(40),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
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
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, _) {
                  return Container(
                    height: 56,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: const Color(inactiveColor).withAlpha(40),
                    ),
                  );
                },
                separatorBuilder: (_, _) {
                  return const SizedBox(height: 8);
                },
                itemCount: 2,
              ),
              const SizedBox(height: 16),
              LoadingSummary(count: 2),
            ],
          ),
        ),
      );
    }

    if (widget.treatmentPlanModel == null) {
      return Center(child: Text("No User Data!"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTreatmentPlanRow(
              key: "Consulting Doctor",
              value: widget.treatmentPlanModel!.consultingDoctor,
            ),
            _buildTreatmentPlanRow(
              key: "Physiotherapist",
              value: widget.treatmentPlanModel!.physiotherapist,
            ),
            _buildTreatmentPlanRow(
              key: "Mode",
              value: widget.treatmentPlanModel!.mode,
            ),
            Row(
              children: [
                _buildTreatmentPlanRow(
                  key: "Duration",
                  value: "${widget.treatmentPlanModel!.duration.inDays} Days",
                ),
                const SizedBox(width: 16),
                _buildTreatmentPlanRow(
                  key: "Frequency",
                  value:
                      "${widget.treatmentPlanModel!.frequency} sessions/week",
                ),
              ],
            ),
            const SizedBox(height: 16),
            buildTreatmentSession(widget.treatmentPlanModel!.treatmentSessions),
            const SizedBox(height: 16),
            buildExerciseAllotted(
              exerciseAllotted: widget.treatmentPlanModel!.exerciseAllotted,
            ),
            const SizedBox(height: 16),
            _buildTreatmentPlanRow(
              key: "Review Date",
              value: DateFormat(
                'dd MMM yyyy',
              ).format(widget.treatmentPlanModel!.reviewDate),
            ),
            _buildTreatmentPlanRow(
              key: "TIP",
              value: widget.treatmentPlanModel!.tip,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTreatmentPlanRow({required String key, required String? value}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$key : ",
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(0xFF797373),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
              ),
            ),
            TextSpan(
              text: "$value",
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
      ),
    );
  }

  Widget buildTreatmentSession(List<TreatmentSessionModel> treatmentSessions) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/treatment_session_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Treatment Sessions",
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
        const SizedBox(height: 16),
        _buildCommonCard(
          child: ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final treatmentSession = treatmentSessions[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Week ${index + 1}",
                        style: TextStyle(
                          fontFamily: "PoppinsRegular",
                          color: Color(primaryColor),
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.32,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            for (int i = 0; i < treatmentSessions.length; i++) {
                              treatmentSessions[i] = treatmentSessions[i]
                                  .copyWith(
                                    isExpanded: i == index
                                        ? !treatmentSessions[i].isExpanded
                                        : false,
                                  );
                            }
                          });
                        },
                        icon: SvgPicture.asset(
                          treatmentSession.isExpanded
                              ? "assets/icons/arrow_drop_down_icon.svg"
                              : "assets/icons/arrow_drop_right_icon.svg",
                        ),
                      ),
                    ],
                  ),
                  if (treatmentSession.isExpanded) ...[
                    _buildTreatmentPlanRow(
                      key: "Focus Area",
                      value: "Mobility",
                    ),
                    _buildTreatmentPlanRow(
                      key: "Key Exercises",
                      value: treatmentSession.keyExercise,
                    ),
                    _buildTreatmentPlanRow(
                      key: "Duration",
                      value: treatmentSession.duration.toString(),
                    ),
                    Text(
                      "Your Progress",
                      style: const TextStyle(
                        fontFamily: "PoppinsRegular",
                        color: Color(0xFF797373),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${treatmentSession.progress * 100}% Movement",
                      style: const TextStyle(
                        fontFamily: "PoppinsRegular",
                        color: Color(primaryColor),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(8),
                      value: treatmentSession.progress,
                      color: Color(activeColor),
                      backgroundColor: Color(0xFFD9D9D9),
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
              );
            },
            separatorBuilder: (context, index) {
              return const Divider(thickness: 1.5, color: Color(0xFFD9D9D9));
            },
            itemCount: treatmentSessions.length,
          ),
        ),
      ],
    );
  }

  Widget buildExerciseAllotted({
    required List<ExerciseModel> exerciseAllotted,
  }) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/running_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Exercise Allotted",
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
        const SizedBox(height: 16),
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (_, index) {
            final exercise = exerciseAllotted[index];
            return Container(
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
              child: ListTile(
                leading: Container(
                  height: 55,
                  width: 55,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset("assets/images/back_stretch.png"),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),
                title: Text(
                  exercise.exercise,
                  style: TextStyle(
                    fontFamily: "PoppinsRegular",
                    color: Color(primaryColor),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.32,
                  ),
                ),
                subtitle: Row(
                  children: [
                    SvgPicture.asset(
                      "assets/icons/clock_filled_icon.svg",
                      height: 11,
                      width: 11,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${exercise.duration} min",
                      style: TextStyle(
                        fontFamily: "PoppinsRegular",
                        color: Color(primaryColor),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        letterSpacing: -0.32,
                      ),
                    ),
                    const SizedBox(width: 8),
                    SvgPicture.asset(
                      "assets/icons/fired_flame_icon.svg",
                      height: 11,
                      width: 11,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${exercise.reps} Reps",
                      style: TextStyle(
                        fontFamily: "PoppinsRegular",
                        color: Color(primaryColor),
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                        letterSpacing: -0.32,
                      ),
                    ),
                  ],
                ),
                trailing: SvgPicture.asset(
                  "assets/icons/arrow_drop_right_icon.svg",
                ),
              ),
            );
          },
          separatorBuilder: (_, _) {
            return const SizedBox(height: 8);
          },
          itemCount: exerciseAllotted.length,
        ),
      ],
    );
  }

  Widget _buildCommonCard({required Widget child}) {
    return Container(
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
}
