import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_bloc.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_event.dart';
import 'package:therayu_user/blocs/user_profile/user_profile_state.dart';
import 'package:therayu_user/screens/user_profile_main_screen_components/user_profile_details_screen.dart';
import 'package:therayu_user/screens/user_profile_main_screen_components/user_profile_doctor_diagnosis_screen.dart';
import 'package:therayu_user/screens/user_profile_main_screen_components/user_profile_medical_reports_screen.dart';
import 'package:therayu_user/screens/user_profile_main_screen_components/user_profile_progress_update_screen.dart';
import 'package:therayu_user/screens/user_profile_main_screen_components/user_profile_treatment_plan_screen.dart';
import 'package:therayu_user/utils/colors.dart';

class UserProfileMainScreen extends StatelessWidget {
  const UserProfileMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UserProfileBloc()..add(LoadUserProfileData()),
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
        body: BlocBuilder<UserProfileBloc, UserProfileState>(
          builder: (context, state) {
            final bool isLoading =
                state is UserProfileLoading || state is UserProfileInitial;
            final userProfile = state is UserProfileLoaded
                ? state.userProfileModel
                : null;
            if (state is UserProfileError) {
              return Center(child: Text(state.message));
            }
            return DefaultTabController(
              length: 5,
              child: Column(
                children: [
                  _buildProfileHeader(
                    isLoading: isLoading,
                    name: userProfile?.name,
                    address: userProfile?.address,
                    height: userProfile?.height,
                    weight: userProfile?.weight,
                    age: userProfile?.age,
                    bmi: userProfile?.bmi,
                  ),
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        UserProfileDetailsScreen(
                          personalProfile: userProfile?.personalProfile,
                          isLoading: isLoading,
                        ),
                        UserProfileDoctorDiagnosisScreen(
                          doctorDiagnosis: userProfile?.doctorDiagnosisModel,
                          isLoading: isLoading,
                        ),
                        UserProfileTreatmentPlanScreen(
                          treatmentPlanModel: userProfile?.treatmentPlanModel,
                          isLoading: isLoading,
                        ),
                        UserProfileMedicalReportsScreen(
                          diagnosticReports: userProfile?.diagnosticReports,
                          clinicalTests: userProfile?.clinicalTest,
                          isLoading: isLoading,
                        ),
                        UserProfileProgressUpdateScreen(
                          progressModel: userProfile?.progressModel,
                          isLoading: isLoading,
                        ),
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

  Widget _buildProfileHeader({
    bool isLoading = true,
    required String? name,
    required String? address,
    required double? height,
    required double? weight,
    required int? age,
    required double? bmi,
  }) {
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
            child: isLoading
                ? Container(
                    height: 16,
                    width: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                : Text(
                    name ?? "",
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
            child: isLoading
                ? Container(
                    height: 14,
                    width: 200,
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        address == null ? "" : address.split(', ').first,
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
                        address == null ? "" : address.split(', ').last,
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
                  _buildUserDetailColumn(
                    isLoading: isLoading,
                    value: "$height cm",
                    label: "Height",
                  ),
                  _buildUserDetailColumn(
                    isLoading: isLoading,
                    value: "$weight kg",
                    label: "Weight",
                  ),
                  _buildUserDetailColumn(
                    isLoading: isLoading,
                    value: "$age Yrs",
                    label: "Age",
                  ),
                  _buildUserDetailColumn(
                    isLoading: isLoading,
                    value: bmi.toString(),
                    label: "BMI",
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetailColumn({
    required bool isLoading,
    required String value,
    required String label,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (isLoading)
          Container(
            height: 16,
            width: 60,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(2),
            ),
          )
        else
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
        const SizedBox(height: 4),
        if (isLoading)
          Container(
            height: 12,
            width: 30,
            decoration: BoxDecoration(
              color: const Color(inactiveColor).withAlpha(40),
              borderRadius: BorderRadius.circular(2),
            ),
          )
        else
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
