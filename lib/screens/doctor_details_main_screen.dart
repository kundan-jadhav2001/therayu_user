import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/models/responses/doctor_profile_response_model.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_availability_screen.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_details_screen.dart';
import 'package:therayu_user/screens/doctor_details_screen_components/doctor_review_screen.dart';
import 'package:therayu_user/utils/colors.dart';

class DoctorDetailsMainScreen extends StatefulWidget {
  final int doctorId;
  const DoctorDetailsMainScreen({super.key, required this.doctorId});

  @override
  State<DoctorDetailsMainScreen> createState() =>
      _DoctorDetailsMainScreenState();
}

class _DoctorDetailsMainScreenState extends State<DoctorDetailsMainScreen> {
  // Cached so availability/review state changes never wipe it
  DoctorProfileResponseModel? _cachedDoctor;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return BlocProvider(
      create: (_) =>
          DoctorBloc()..add(LoadDoctorDetails(doctorId: widget.doctorId)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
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
        body: BlocConsumer<DoctorBloc, DoctorState>(
          // Cache the doctor only when DoctorLoaded arrives.
          // Availability states must NOT clear _cachedDoctor.
          listener: (context, state) {
            if (state is DoctorLoaded) {
              setState(() => _cachedDoctor = state.doctorDetails);
            }
          },
          builder: (context, state) {
            final isLoading = state is DoctorLoading || state is DoctorInitial;

            if (state is DoctorError) {
              return Center(child: Text(state.message));
            }

            return DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  _buildDoctorProfileHeader(
                    screenWidth: screenWidth,
                    doctor: _cachedDoctor,
                    isLoading: isLoading,
                  ),
                  _buildTabBar(),
                  Expanded(
                    child: TabBarView(
                      children: [
                        DoctorDetailsScreen(
                          doctor: _cachedDoctor,
                          isLoading: isLoading,
                        ),
                        DoctorAvailabilityScreen(
                          doctorId: widget.doctorId,
                          isLoading: isLoading,
                          doctorFee: _cachedDoctor?.basicDetails.fees,
                        ),
                        DoctorReviewScreen(
                          reviews: _cachedDoctor?.reviews,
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
      width: double.maxFinite,
      height: 200,
      child: Stack(
        children: [
          // background
          Container(
            height: 70,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [const Color(0xFF0A3547), const Color(0xFF195459)],
              ),
            ),
          ),
          // profile pic
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              height: 100,
              width: 100,
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFFFFFF),
              ),
              child: isLoading || doctor == null
                  ? CircleAvatar(
                      backgroundColor: const Color(inactiveColor).withAlpha(40),
                      child: (Icon(Icons.person, size: 40)),
                    )
                  : CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage:
                          (doctor.basicDetails.profilePic.isNotEmpty &&
                              doctor.basicDetails.profilePic.startsWith('http'))
                          ? NetworkImage(doctor.basicDetails.profilePic)
                          : null,
                      child: doctor.basicDetails.profilePic.isEmpty
                          ? const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.grey,
                            )
                          : null,
                    ),
            ),
          ),

          Positioned(
            top: 80,
            child: Container(
              width: 300,
              padding: EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isLoading) ...[
                    // name loading
                    Container(
                      height: 24,
                      width: 150,
                      margin: const EdgeInsets.only(bottom: 6),
                      decoration: BoxDecoration(
                        color: const Color(inactiveColor).withAlpha(40),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // specilization loading
                    Container(
                      height: 16,
                      width: 200,
                      decoration: BoxDecoration(
                        color: const Color(inactiveColor).withAlpha(40),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ] else if (doctor != null) ...[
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
                  ] else
                    SizedBox(child: Text("Error loading data")),
                ],
              ),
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
