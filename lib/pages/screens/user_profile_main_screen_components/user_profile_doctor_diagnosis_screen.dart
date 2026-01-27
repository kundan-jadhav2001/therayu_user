import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileDoctorDiagnosisScreen extends StatelessWidget {
  const UserProfileDoctorDiagnosisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            _buildCommonCard(
              child: Column(
                children: [
                  _buildDoctorProfileSection(),
                  const SizedBox(height: 16),
                  _buildDoctorDiagnosisDetails(),
                  const SizedBox(height: 16),
                  _buildPrescribedMedicinesSection(),
                ],
              )
            ),
            const SizedBox(height: 16),
            _buildCommonCard(child: _buildDoctorProfileSection()) ,
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorProfileSection() {
    return Row(
      children: [
        CircleAvatar(radius: 22),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Dr. John Doe",
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.32,
              ),
            ),
            Text(
              "Orthopedic Physiotherapist",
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

  Widget _buildDoctorDiagnosisDetails() {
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
                subTitle: "Lumbar Muscle Strain",
              ),
              _buildDiagnosisSummaryRow(
                title: "Affected Area",
                subTitle: "Lower back (L3–L5)",
              ),
              _buildDiagnosisSummaryRow(
                title: "Severity",
                subTitle: "Mild to Moderate",
              ),
              _buildDiagnosisSummaryRow(
                title: "Duration",
                subTitle: "2 months",
              ),
              _buildDiagnosisSummaryRow(
                title: "Probable Cause",
                subTitle: "Prolonged sitting posture, weak core muscles",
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

  Widget _buildPrescribedMedicinesSection() {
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
        _buildMedicineCard(),
        const SizedBox(height: 10),
        _buildMedicineCard(),
        const SizedBox(height: 10),
        _buildMedicineCard(),
      ],
    );
  }

  Widget _buildMedicineCard() {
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
                    "Paracetamol 500 mg",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Color(primaryColor),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.32,
                    ),
                  ),
                  Text(
                    "2 times x 3 days",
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
}
