import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/components/dialogs/cancel_appointment_dialog.dart';
import 'package:therayu_user/components/dialogs/reschedule_appointment_dialog.dart';
import 'package:therayu_user/models/schedule_model.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/enums.dart';

class ScheduleCard extends StatelessWidget {
  final ScheduleModel schedule;

  const ScheduleCard({super.key, required this.schedule});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: Offset(3, 4),
            blurRadius: 18,
            spreadRadius: 0,
            color: const Color(primaryColor).withAlpha(25),
          ),
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
            color: const Color(0xFF000000).withAlpha(64),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(radius: 18),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.45,
                        child: Text(
                          schedule.title,
                          maxLines: 2,
                          overflow: TextOverflow.fade,
                          style: const TextStyle(
                            fontFamily: "PoppinsRegular",
                            color: Color(primaryColor),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -0.32,
                          ),
                        ),
                      ),
                      Text(
                        schedule.providerName,
                        style: const TextStyle(
                          fontFamily: "PoppinsRegular",
                          color: Color(0xFF5A5A5A),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                height: 24,
                width: 76,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _getAppointmentStatusColor(
                    schedule.status,
                  ).withAlpha(25),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  schedule.status.displayName,
                  style: TextStyle(
                    color: _getAppointmentStatusColor(schedule.status),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.32,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/bottom_nav_bar_icons/calendar_outlined.svg',
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat('dd MMMM').format(schedule.scheduledAt),
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1.91, color: Color(0xFFD9D9D9)),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/clock_outlined_icon.svg',
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat('hh:mm a').format(schedule.scheduledAt),
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1.91, color: Color(0xFFD9D9D9)),
                Row(
                  children: [
                    SvgPicture.asset(
                      _getAppointModeIconString(schedule.mode),
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      schedule.mode.displayName,
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(0xFFFFFFFF),
                    backgroundColor: const Color(secondaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Join Call",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  onPressed: () => showRescheduleAppointmentDialog(context),
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(secondaryColor),
                    backgroundColor: const Color(secondaryColor).withAlpha(25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Reschedule",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  onPressed: () => showCancelAppointmentDialog(context),
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(0xFFD32F2F),
                    backgroundColor: const Color(0xFFD32F2F).withAlpha(25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Cancel",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void showCancelAppointmentDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const CancelAppointmentDialog(
        doctorName: 'Cris Doe',
        appointmentDate: '1 May',
        appointmentTime: '10:30 AM',
      ),
    ).then((result) {
      if (result != null && result['cancelled'] == true) {
        debugPrint('Appointment canceled. Reason: ${result['reason']}');
      }
    });
  }

  void showRescheduleAppointmentDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const RescheduleAppointmentDialog(
        doctorName: 'Cris Doe',
        appointmentDate: '1 May',
        appointmentTime: '10:30 AM',
      ),
    ).then((result) {
      if (result != null && result['rescheduled'] == true) {
        debugPrint('Appointment Rescheduled. Reason: ${result['reason']}');
      }
    });
  }

  String _getAppointModeIconString(AppointmentMode mode) {
    switch (mode) {
      case AppointmentMode.homeConsult:
        return 'assets/icons/home_check_outlined_icon.svg';
      case AppointmentMode.labVisit:
        return 'assets/icons/home_check_outlined_icon.svg';
      case AppointmentMode.videoConsult:
        return 'assets/icons/video_calling_outlined_icon.svg';
      case AppointmentMode.onlineGroup:
        return 'assets/icons/video_calling_outlined_icon.svg';
    }
  }

  Color _getAppointmentStatusColor(AppointmentStatus status) {
    switch (status) {
      case AppointmentStatus.confirmed:
        return const Color(0xFF0AB41E);
      case AppointmentStatus.reschedule:
        return const Color(0xFFF9A825);
      case AppointmentStatus.cancelled:
        return const Color(0xFFD32F2F);
    }
  }
}
