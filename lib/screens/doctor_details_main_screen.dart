import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/models/responses/doctor_profile_response_model.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_availability_screen.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_details_screen.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_review_screen.dart';
import 'package:therayu_user/utils/colors.dart';

class DoctorDetailsMainScreen extends StatelessWidget {
  final int doctorId;
  const DoctorDetailsMainScreen({super.key, required this.doctorId});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (_) => DoctorBloc()..add(LoadDoctorDetails(doctorId: doctorId)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back),
          ),
          title: const Text(
            "Doctor Details",
            style: TextStyle(
              fontFamily: "Poppins",
              color: Color(primaryColor),
              fontWeight: FontWeight.w700,
              fontSize: 16,
              letterSpacing: -0.32,
            ),
          ),
        ),
        body: BlocBuilder<DoctorBloc, DoctorState>(
          builder: (context, state) {
            final isLoading = state is DoctorLoading || state is DoctorInitial;
            final doctor = state is DoctorLoaded ? state.doctorDetails : null;

            if (state is DoctorError) {
              return Center(child: Text(state.message));
            }
            return DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  _buildDoctorProfileHeader(
                    screenWidth: screenWidth,
                    doctor: doctor,
                    isLoading: isLoading,
                  ),
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        DoctorDetailsScreen(
                          doctor: doctor,
                          isLoading: isLoading,
                        ),
                        DoctorAvailabilityScreen(
                          doctorId: this.doctorId,
                          isLoading: isLoading,
                        ),
                        DoctorReviewScreen(
                          reviews: doctor?.reviews,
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

  Widget _buildDoctorProfileHeader({
    required double screenWidth,
    required DoctorProfileResponseModel? doctor,
    bool isLoading = true,
  }) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          // banner
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 94,
            child: Container(
              color: const Color(primaryColor),
              child: Image.asset(
                'assets/images/doctor_screen_banner.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          // profile image
          Positioned(
            bottom: 75,
            left: (screenWidth / 2) - 50,
            child: Container(
              height: 100,
              width: 100,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFFFFF),
              ),
              child: isLoading
                  ? CircleAvatar(
                      backgroundColor: const Color(inactiveColor).withAlpha(40),
                    )
                  : doctor?.basicDetails.profilePic == null
                  ? CircleAvatar(
                      backgroundColor: const Color(inactiveColor).withAlpha(40),
                    )
                  : CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage:
                          (doctor?.basicDetails.profilePic != null &&
                              doctor!.basicDetails.profilePic.isNotEmpty &&
                              doctor.basicDetails.profilePic.startsWith('http'))
                          ? NetworkImage(doctor.basicDetails.profilePic)
                          : null,
                      child:
                          (doctor?.basicDetails.profilePic == null ||
                              doctor!.basicDetails.profilePic.isEmpty)
                          ? const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.grey,
                            )
                          : null,
                    ),
            ),
          ),
          // name + speciality
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (isLoading)
                  Container(
                    height: 24,
                    width: 150,
                    margin: const EdgeInsets.only(bottom: 6),
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                else if (doctor != null)
                  Text(
                    "Dr. ${doctor.basicDetails.fullName}",
                    style: const TextStyle(
                      fontFamily: "Poppins",
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      letterSpacing: -0.32,
                    ),
                  ),
                if (isLoading)
                  Container(
                    height: 16,
                    width: 200,
                    decoration: BoxDecoration(
                      color: const Color(inactiveColor).withAlpha(40),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  )
                else if (doctor != null)
                  Text(
                    doctor.basicDetails.specialisation,
                    style: const TextStyle(
                      fontFamily: "Poppins",
                      color: Color(primaryColor),
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      letterSpacing: -0.32,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      indicatorWeight: 2,
      tabs: const [
        Tab(text: 'Details'),
        Tab(text: 'Availability'),
        Tab(text: 'Review'),
      ],
    );
  }
}
