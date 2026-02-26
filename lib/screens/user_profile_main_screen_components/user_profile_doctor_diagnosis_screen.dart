import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/components/loading_state/loading_summary.dart';
import 'package:therayu_user/models/user_profile/doctor_diagnosis_model.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileDoctorDiagnosisScreen extends StatelessWidget {
  final bool isLoading;
  final DoctorDiagnosisModel? doctorDiagnosis;
  const UserProfileDoctorDiagnosisScreen({
    super.key,
    this.isLoading = true,
    required this.doctorDiagnosis,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              _buildCommonCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _loadingDoctorInfoSection(),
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
                    LoadingSummary(count: 5),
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
                    _loadingMedicinesSection()
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildCommonCard(child: _loadingDoctorInfoSection()),
            ],
          ),
        ),
      );
    }
    if (doctorDiagnosis == null) {
      return Center(child: Text("No User Data!"));
    }
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            _buildCommonCard(
              child: Column(
                children: [
                  _buildDoctorProfileSection(
                    isLoading: isLoading,
                    doctor: doctorDiagnosis!.doctor,
                  ),
                  const SizedBox(height: 16),
                  _buildDoctorDiagnosisDetails(
                    isLoading: isLoading,
                    diagnosisSummary: doctorDiagnosis!.diagnosisSummary,
                  ),
                  const SizedBox(height: 16),
                  _buildPrescribedMedicinesSection(
                    isLoading: isLoading,
                    prescribedMedicines: doctorDiagnosis!.prescribedMedicines,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildCommonCard(
              child: _buildDoctorProfileSection(
                isLoading: isLoading,
                doctor: doctorDiagnosis!.doctor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorProfileSection({
    required bool isLoading,
    required DoctorWithIdNameModel? doctor,
  }) {
    return Row(
      children: [
        CircleAvatar(radius: 22),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              doctor!.doctorName,
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.32,
              ),
            ),
            Text(
              doctor.speciality,
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(0xFF5A5A5A),
                fontSize: 13,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.32,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDoctorDiagnosisDetails({
    required bool isLoading,
    required DiagnosisSummaryModel diagnosisSummary,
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
              "Diagnosis Summary",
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
        Column(
          spacing: 4,
          children: [
            _buildDiagnosisSummaryRow(
              title: "Condition",
              subTitle: diagnosisSummary.condition,
            ),
            _buildDiagnosisSummaryRow(
              title: "Affected Area",
              subTitle: diagnosisSummary.affectedArea,
            ),
            _buildDiagnosisSummaryRow(
              title: "Severity",
              subTitle: diagnosisSummary.severity,
            ),
            _buildDiagnosisSummaryRow(
              title: "Duration",
              subTitle: "${diagnosisSummary.duration} months",
            ),
            _buildDiagnosisSummaryRow(
              title: "Probable Cause",
              subTitle: diagnosisSummary.probableCause,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDiagnosisSummaryRow({
    required String title,
    required String subTitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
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
        Expanded(
          child: Text(
            subTitle,
            maxLines: 2,
            overflow: TextOverflow.fade,
            style: const TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrescribedMedicinesSection({
    required bool isLoading,
    required List<MedicineModel> prescribedMedicines,
  }) {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/article_with_link_icon.svg',
              height: 22,
              width: 20,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Prescribed Medicines",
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
          itemCount: prescribedMedicines.length,
          itemBuilder: (_, index) {
            final medicine = prescribedMedicines[index];
            return _buildMedicineCard(
              name: medicine.name,
              xTimes: medicine.xTimes,
              xDays: medicine.xDays,
            );
          },
          separatorBuilder: (_, _) {
            return const SizedBox(height: 8);
          },
        ),
      ],
    );
  }

  Widget _buildMedicineCard({
    required String name,
    required int xTimes,
    required int xDays,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset("assets/images/medicine_image.png"),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Color(primaryColor),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
                  Text(
                    "$xTimes times x $xDays days",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Color(0xFF797373),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Icon(
            Icons.navigate_next_rounded,
            color: Color(0xFF5A5A5A),
            size: 24,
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

  Widget _loadingMedicinesSection() {
    return ListView.separated(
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
    );
  }

  Widget _loadingDoctorInfoSection() {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: const Color(inactiveColor).withAlpha(40),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 16,
              width: 160,
              decoration: BoxDecoration(
                color: const Color(inactiveColor).withAlpha(40),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              height: 13,
              width: 240,
              decoration: BoxDecoration(
                color: const Color(inactiveColor).withAlpha(40),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
