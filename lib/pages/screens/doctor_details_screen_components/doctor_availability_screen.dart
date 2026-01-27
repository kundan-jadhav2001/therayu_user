import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/loading_state/loading_details_state.dart';
import 'package:therayu_user/components/overview/clinic_section.dart';
import 'package:therayu_user/components/select_date_and_time_widget.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/pages/screens/book_appointment_screen.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/enums.dart';

class DoctorAvailabilityScreen extends StatefulWidget {
  final DoctorModel? doctor;
  final bool isLoading;
  const DoctorAvailabilityScreen({
    super.key,
    this.doctor,
    this.isLoading = true,
  });

  @override
  State<DoctorAvailabilityScreen> createState() =>
      _DoctorAvailabilityScreenState();
}

class _DoctorAvailabilityScreenState extends State<DoctorAvailabilityScreen> {
  Consultation _selectedConsultation = Consultation.online;

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: LoadingDetailsState(
            noOfOverView: 1,
            showAboutMeLoadingState: false,
          ),
        ),
      );
    }

    if (widget.doctor == null) {
      return Center(child: Text("No Doctor Data!"));
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Type of Consultation",
              style: TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(primaryColor),
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.32,
              ),
            ),
            const SizedBox(height: 10),
            _buildConsultationButtonsRow(),
            const SizedBox(height: 16),
            ClinicSection(clinics: widget.doctor!.clinics),
            SelectDateAndTimeWidget(
              onAppointmentSelected: (date, time) {
                debugPrint(
                  "Appointment Booked at Date: ${DateFormat('dd MMMM yyyy').format(date)} and Time: $time",
                );
              },
            ),
            const SizedBox(height: 16),
            _buildBookAppointmentButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildConsultationButtonsRow() {
    return Row(
      children: [
        Expanded(child: _buildConsultationButton(Consultation.online)),
        const SizedBox(width: 20),
        Expanded(child: _buildConsultationButton(Consultation.inPerson)),
      ],
    );
  }

  Widget _buildConsultationButton(Consultation consultation) {
    final isSelected = _selectedConsultation == consultation;

    return FilledButton(
      onPressed: () {
        if (_selectedConsultation != consultation) {
          setState(() {
            _selectedConsultation = consultation;
          });
        }
      },
      style: FilledButton.styleFrom(
        foregroundColor: isSelected
            ? const Color(0xFFFFFFFF)
            : const Color(secondaryColor),
        backgroundColor: isSelected
            ? const Color(secondaryColor)
            : const Color(secondaryColor).withAlpha(26),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        minimumSize: const Size(0, 36),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const EdgeInsets.symmetric(vertical: 8),
      ),
      child: Text(
        consultation.displayName,
        style: TextStyle(
          fontFamily: "PoppinsRegular",
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          letterSpacing: 0,
        ),
      ),
    );
  }

  Widget _buildBookAppointmentButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => BookAppointmentScreen()),
        ),
        style: FilledButton.styleFrom(
          foregroundColor: const Color(0xFFFFFFFF),
          backgroundColor: const Color(secondaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          minimumSize: const Size(0, 48),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: const Text(
          "Book Appointment",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }
}
