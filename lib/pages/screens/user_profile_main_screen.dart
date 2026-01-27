import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen_components/user_profile_details_screen.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen_components/user_profile_doctor_diagnosis_screen.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen_components/user_profile_medical_reports_screen.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen_components/user_profile_progress_update_screen.dart';
import 'package:therayu_user/pages/screens/user_profile_main_screen_components/user_profile_treatment_plan_screen.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileMainScreen extends StatelessWidget {
  const UserProfileMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Profile Page",
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.32,
            ),
          ),
          actionsPadding: const EdgeInsets.symmetric(horizontal: 24),
          actions: [
            SvgPicture.asset(
              'assets/icons/six_gear_setting_icon.svg',
              height: 20,
              width: 20,
            ),
          ],
        ),
        body: Column(
          children: [
            _buildProfileHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  UserProfileDetailsScreen(),
                  UserProfileDoctorDiagnosisScreen(),
                  UserProfileTreatmentPlanScreen(),
                  UserProfileMedicalReportsScreen(),
                  UserProfileProgressUpdateScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return SizedBox(
      height: 192,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            left: 0,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [Color(0xFF239CAE), Color(0xFF46C2CC)],
                ),
              ),
            ),
          ),
          Positioned(top: 40, left: 24, child: CircleAvatar(radius: 40)),
          Positioned(
            top: 50,
            left: 118,
            child: Text(
              "Marie John Doe",
              style: const TextStyle(
                color: Color(0xFFFFFFFF),
                fontFamily: "PoppinsRegular",
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: -0.32,
              ),
            ),
          ),
          Positioned(
            top: 88,
            left: 118,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Mumbai, India",
                  style: const TextStyle(
                    color: Color(0xFF939393),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 10),
                const CircleAvatar(
                  radius: 2,
                  backgroundColor: Color(primaryColor),
                ),
                const SizedBox(width: 10),
                Text(
                  "PT-10245",
                  style: const TextStyle(
                    color: Color(0xFF939393),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 16,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildUserDetailColumn(value: "164 cm", label: "Height"),
                  _buildUserDetailColumn(value: "64 kg", label: "Weight"),
                  _buildUserDetailColumn(value: "52 yrs", label: "Age"),
                  _buildUserDetailColumn(value: "22.1", label: "BMI"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetailColumn({
    required String value,
    required String label,
}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(primaryColor),
            fontWeight: FontWeight.w500,
            fontSize: 16,
            letterSpacing: -0.32,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            color: Color(0xFF979797),
            fontWeight: FontWeight.w600,
            fontSize: 12,
            letterSpacing: -0.32,
          ),
        ),
      ],
    );
  }

  Widget _buildTabBar() {
    return SizedBox(
      height: kTextTabBarHeight,
      child: TabBar(
        isScrollable: true,
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        indicatorColor: const Color(secondaryColor),
        tabAlignment: TabAlignment.start,
        indicatorWeight: 2,
        tabs: const [
          Tab(text: 'Personal Profile'),
          Tab(text: 'Doctor Diagnosis'),
          Tab(text: 'Treatment Plan'),
          Tab(text: 'Medical Reports'),
          Tab(text: 'Progress Update'),
        ],
      ),
    );
  }
}
