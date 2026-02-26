import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/loading_state/loading_summary.dart';
import 'package:therayu_user/models/user_profile/medical_report_model.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileMedicalReportsScreen extends StatelessWidget {
  final bool isLoading;
  final List<MedicalReportModel>? diagnosticReports;
  final List<MedicalReportModel>? clinicalTests;
  const UserProfileMedicalReportsScreen({
    super.key,
    this.isLoading = true,
    required this.diagnosticReports,
    required this.clinicalTests,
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
              _buildCommonCard(child: LoadingSummary(count: 4)),
              const SizedBox(height: 8),
              _buildCommonCard(child: LoadingSummary(count: 4)),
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
              _buildCommonCard(child: LoadingSummary(count: 4)),
            ],
          ),
        ),
      );
    }

    if (diagnosticReports == null && clinicalTests == null) {
      return Center(child: Text("No User Data!"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            _buildDiagnosticReportSection(),
            const SizedBox(height: 16),
            _buildClinicalTestSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosticReportSection() {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/diagnostic_report_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Diagnostic Reports",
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
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (_, index) {
            final report = diagnosticReports![index];
            return _buildCommonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMedicalReportRow(key: "Type", value: report.type),
                  _buildMedicalReportRow(key: "Reported By", value: report.reportedBy),
                  _buildMedicalReportRow(key: "Date", value: DateFormat('dd MMM yyyy').format(report.date)),
                  _buildMedicalReportRow(key: "File", value: report.file, valueColor: Color(activeColor)),
                ],
              ),
            );
          },
          separatorBuilder: (_, _) {
            return const SizedBox(height: 8);
          },
          itemCount: diagnosticReports!.length,
        ),
      ],
    );
  }

  Widget _buildClinicalTestSection() {
    return Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/icons/user_profile_page_icons/clinical_test_icon.svg',
              height: 20,
              width: 16,
              colorFilter: ColorFilter.mode(
                Color(secondaryColor),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              "Clinical Tests",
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
        ListView.separated(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (_, index) {
            final report = clinicalTests![index];
            return _buildCommonCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMedicalReportRow(key: "Type", value: report.type),
                  _buildMedicalReportRow(key: "Reported By", value: report.reportedBy),
                  _buildMedicalReportRow(key: "Date", value: DateFormat('dd MMM yyyy').format(report.date)),
                  _buildMedicalReportRow(key: "File", value: report.file, valueColor: Color(secondaryColor)),
                ],
              ),
            );
          },
          separatorBuilder: (_, _) {
            return const SizedBox(height: 8);
          },
          itemCount: clinicalTests!.length,
        ),
      ],
    );
  }

  Widget _buildMedicalReportRow({
    required String key,
    required String? value,
    Color? valueColor,
  }) {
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
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: valueColor ?? Color(primaryColor),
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
}
