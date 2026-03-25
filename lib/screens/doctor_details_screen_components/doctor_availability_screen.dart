import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/dialogs/appointment_book_success_dialog.dart';
import 'package:therayu_user/components/loading_state/loading_details_state.dart';
import 'package:therayu_user/components/overview/clinic_section.dart';
import 'package:therayu_user/components/select_date_and_time_widget.dart';
import 'package:therayu_user/models/appointment/create_appointment_model.dart';
import 'package:therayu_user/models/doctor_model.dart';
import 'package:therayu_user/screens/book_appointment_screen.dart';
import 'package:therayu_user/services/appointment_service.dart';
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
  AppointmentService appointmentService = AppointmentService();
  CreateAppointmentModel createAppointmentModel = CreateAppointmentModel(
    mode: Consultation.online,
    dayOfWeek: "MONDAY",
    startTime: DateTime.now(),
    amount: 500.0,
  );
  FlutterSecureStorage storage = FlutterSecureStorage();
  bool isBookAppointmentLoading = false;
  int? appointmentId;

  String getDayOfWeek(DateTime date) {
    return DateFormat('EEEE').format(date).toUpperCase();
  }

  DateTime combineDateAndTime(DateTime date, String time) {
    final inputFormat = DateFormat('hh:mm a');
    final parsedTime = inputFormat.parse(time);

    return DateTime(
      date.year,
      date.month,
      date.day,
      parsedTime.hour,
      parsedTime.minute,
    );
  }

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
                setState(() {
                  createAppointmentModel = createAppointmentModel.copyWith(
                    dayOfWeek: getDayOfWeek(date),
                    startTime: combineDateAndTime(date, time),
                  );
                });
              },
            ),
            const SizedBox(height: 16),
            _buildBookAppointmentButton(
              onPressed: isBookAppointmentLoading
                  ? null
                  : () async {
                      setState(() {
                        isBookAppointmentLoading = true;
                      });

                      try {
                        appointmentId = await appointmentService
                            .createAppointment(drId: 2, createAppointmentModel: createAppointmentModel);
                        if (appointmentId != null) {
                          showAnimatedSuccessDialog(context);
                        }
                      } catch (e) {
                        debugPrint(e.toString());
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Appointment Creation Failed!"),
                          ),
                        );
                      } finally {
                        setState(() {
                          isBookAppointmentLoading = false;
                        });
                      }
                    },
              isLoading: isBookAppointmentLoading
            ),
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
    final isSelected = createAppointmentModel.mode == consultation;

    return FilledButton(
      onPressed: () {
        if (createAppointmentModel.mode != consultation) {
          setState(() {
            createAppointmentModel = createAppointmentModel.copyWith(
              mode: consultation,
            );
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

  Widget _buildBookAppointmentButton({required VoidCallback? onPressed, required bool isLoading}) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          foregroundColor: const Color(0xFFFFFFFF),
          backgroundColor: const Color(secondaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          minimumSize: const Size(0, 48),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Text(
          isLoading ? "Appointment Booking..." : "Book Appointment",
          style: const TextStyle(
            fontFamily: "PoppinsRegular",
            fontSize: 16,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
          ),
        ),
      ),
    );
  }

  void showAnimatedSuccessDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Success Dialog',
      barrierColor: const Color(0xFFD9D9D9).withAlpha(175),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return const SizedBox.shrink();
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOut)),
          child: FadeTransition(
            opacity: anim1,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SuccessDialogContent(animation: anim1),
            ),
          ),
        );
      },
    );
  }
}
