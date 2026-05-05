import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:therayu_user/blocs/doctor/doctor_bloc.dart';
import 'package:therayu_user/blocs/doctor/doctor_event.dart';
import 'package:therayu_user/blocs/doctor/doctor_state.dart';
import 'package:therayu_user/components/dialogs/appointment_book_success_dialog.dart';
import 'package:therayu_user/models/appointment/create_appointment_model.dart';
import 'package:therayu_user/models/responses/doctor_availability_model.dart';
import 'package:therayu_user/services/appointment_service.dart';
import 'package:therayu_user/utils/colors.dart';
import 'package:therayu_user/utils/enums.dart';

class DoctorAvailabilityScreen extends StatefulWidget {
  final int doctorId;
  final bool isLoading;
  final double? doctorFee;

  const DoctorAvailabilityScreen({
    super.key,
    required this.doctorId,
    this.isLoading = false,
    this.doctorFee,
  });

  @override
  State<DoctorAvailabilityScreen> createState() =>
      _DoctorAvailabilityScreenState();
}

class _DoctorAvailabilityScreenState extends State<DoctorAvailabilityScreen>
    with SingleTickerProviderStateMixin {
  // ── Date state ────────────────────────────────────────────────────────────
  final List<DateTime> _next7Days = List.generate(
    7,
    (i) => DateTime.now().add(Duration(days: i)),
  );
  late DateTime _selectedDate;

  // ── Tab controller for Online / Offline ───────────────────────────────────
  late TabController _tabController;

  // ── Slot selection ────────────────────────────────────────────────────────
  String? _selectedOnlineSlot;
  String? _selectedOfflineSlot;

  // ── Booking ───────────────────────────────────────────────────────────────
  final AppointmentService _appointmentService = AppointmentService();
  bool _isBooking = false;

  @override
  void initState() {
    super.initState();
    _selectedDate = _next7Days.first;
    _tabController = TabController(length: 2, vsync: this);
    _loadAvailability();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _loadAvailability() {
    context.read<DoctorBloc>().add(
      LoadDoctorAvailability(
        doctorId: widget.doctorId,
        selectedDate: _selectedDate,
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  String _dayOfWeek(DateTime date) =>
      DateFormat('EEEE').format(date).toUpperCase();

  /// Formats minutes-from-midnight to "hh:mm a" for display.
  String _formatMinutes(int minutes) {
    final h = (minutes ~/ 60) % 24;
    final m = minutes % 60;
    final period = h < 12 ? 'AM' : 'PM';
    final displayH = h == 0 ? 12 : (h > 12 ? h - 12 : h);
    return '${displayH.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')} $period';
  }

  DateTime _combineDateTime(DateTime date, String slotKey) {
    final parts = slotKey.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  Future<void> _bookAppointment(String slotKey, Consultation mode) async {
    setState(() => _isBooking = true);
    try {
      final slotDateTime = _combineDateTime(_selectedDate, slotKey);
      final appointmentId = await _appointmentService.createAppointment(
        drId: widget.doctorId,
        createAppointmentModel: CreateAppointmentModel(
          mode: mode,
          dayOfWeek: _dayOfWeek(_selectedDate),
          startTime: slotDateTime,
          amount: widget.doctorFee ?? 500.0,
          appointmentDateTime: slotDateTime,
        ),
      );
      if (mounted) {
        _showSuccessDialog();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Appointment booking failed: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isBooking = false);
    }
  }

  void _showSuccessDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Success Dialog',
      barrierColor: const Color(0xFFD9D9D9).withAlpha(175),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => const SizedBox.shrink(),
      transitionBuilder: (ctx, anim1, anim2, child) {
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

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    if (widget.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        _DateSelector(
          dates: _next7Days,
          selectedDate: _selectedDate,
          onDateSelected: (date) {
            setState(() {
              _selectedDate = date;
              _selectedOnlineSlot = null;
              _selectedOfflineSlot = null;
            });
            _loadAvailability();
          },
        ),
        _buildConsultationTabBar(),
        Expanded(
          child: BlocBuilder<DoctorBloc, DoctorState>(
            builder: (context, state) {
              if (state is DoctorAvailabilityLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is DoctorAvailabilityError) {
                return Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              }
              if (state is DoctorAvailabilityLoaded) {
                final dow = _dayOfWeek(_selectedDate);
                // Find the availability data for the selected day
                final dayData = state.doctorAvailability.firstWhere(
                  (availability) =>
                      availability.dayOfWeek?.toLowerCase() ==
                      dow.toUpperCase(),
                  orElse: () => state.doctorAvailability.first,
                );

                return TabBarView(
                  controller: _tabController,
                  children: [
                    // Online tab
                    _SlotPanel(
                      key: ValueKey(
                        'online-${_selectedDate.toIso8601String()}',
                      ),
                      label: 'Online',
                      availability: dayData.onlineSlots ?? [],
                      selectedDate: _selectedDate,
                      selectedSlot: _selectedOnlineSlot,
                      onSlotSelected: (slot) {
                        setState(() => _selectedOnlineSlot = slot);
                      },
                      onBook: (_selectedOnlineSlot != null && !_isBooking)
                          ? () => _bookAppointment(
                              _selectedOnlineSlot!,
                              Consultation.online,
                            )
                          : null,
                    ),
                    // Offline tab
                    _SlotPanel(
                      key: ValueKey(
                        'offline-${_selectedDate.toIso8601String()}',
                      ),
                      label: 'In-Person',
                      availability: dayData.offlineSlots ?? [],
                      selectedDate: _selectedDate,
                      selectedSlot: _selectedOfflineSlot,
                      onSlotSelected: (slot) {
                        setState(() => _selectedOfflineSlot = slot);
                      },
                      clinicAddress: dayData.offlineAddress,
                      onBook: (_selectedOfflineSlot != null && !_isBooking)
                          ? () => _bookAppointment(
                              _selectedOfflineSlot!,
                              Consultation.inPerson,
                            )
                          : null,
                    ),
                  ],
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildConsultationTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(secondaryColor).withAlpha(26),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: const Color(secondaryColor),
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: const Color(secondaryColor),
        labelStyle: const TextStyle(
          fontFamily: "PoppinsRegular",
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: "PoppinsRegular",
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        dividerColor: Colors.transparent,
        tabs: const [
          Tab(text: 'Online'),
          Tab(text: 'In-Person'),
        ],
      ),
    );
  }
}

// ── Date Selector ─────────────────────────────────────────────────────────────

class _DateSelector extends StatelessWidget {
  final List<DateTime> dates;
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const _DateSelector({
    required this.dates,
    required this.selectedDate,
    required this.onDateSelected,
  });

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final isSelected = _isSameDay(date, selectedDate);
          return GestureDetector(
            onTap: () => onDateSelected(date),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 52,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(secondaryColor)
                    : const Color(secondaryColor).withAlpha(20),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEE').format(date),
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? Colors.white
                          : const Color(inactiveColor),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? Colors.white
                          : const Color(primaryColor),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Slot Panel ────────────────────────────────────────────────────────────────

class _SlotPanel extends StatefulWidget {
  final String label;
  final List<TimeSlot> availability;
  final DateTime selectedDate;
  final String? selectedSlot;
  final ValueChanged<String> onSlotSelected;
  final String? clinicAddress;
  final VoidCallback? onBook;

  const _SlotPanel({
    super.key,
    required this.label,
    required this.availability,
    required this.selectedDate,
    required this.selectedSlot,
    required this.onSlotSelected,
    required this.onBook,
    this.clinicAddress,
  });

  @override
  State<_SlotPanel> createState() => _SlotPanelState();
}

class _SlotPanelState extends State<_SlotPanel> {
  bool _isSlotDisabled(TimeSlot slot) {
    // Booked slots are disabled
    if (slot.booked) return true;

    // Check if slot is less than 1 hour from now
    final now = DateTime.now();
    final slotTime = _parseSlotTime(widget.selectedDate, slot.startTime);

    // If slot is before now or within 1 hour from now, disable it
    return slotTime.isBefore(now.add(const Duration(hours: 1)));
  }

  DateTime _parseSlotTime(DateTime date, String timeStr) {
    final parts = timeStr.split(':');
    return DateTime(
      date.year,
      date.month,
      date.day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.availability.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 48,
              color: const Color(inactiveColor).withAlpha(120),
            ),
            const SizedBox(height: 12),
            Text(
              "No ${widget.label} slots available\nfor this day",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: "PoppinsRegular",
                color: Color(inactiveColor),
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          if (widget.clinicAddress != null &&
              widget.clinicAddress!.isNotEmpty) ...[
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: Color(secondaryColor),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    widget.clinicAddress!,
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      color: Color(inactiveColor),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const Text(
            "Select Day and Time",
            style: TextStyle(
              fontFamily: "PoppinsRegular",
              color: Color(primaryColor),
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.3,
            ),
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: widget.availability.map((slot) {
              final isDisabled = _isSlotDisabled(slot);
              final slotKey = '${slot.startTime}:${slot.endTime}';
              final isSelected = widget.selectedSlot == slotKey;

              return GestureDetector(
                onTap: isDisabled
                    ? null
                    : () {
                        widget.onSlotSelected(slotKey);
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: isDisabled
                        ? const Color(0xFFF0F0F0)
                        : isSelected
                        ? const Color(secondaryColor)
                        : const Color(secondaryColor).withAlpha(20),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isDisabled
                          ? const Color(inactiveColor).withAlpha(60)
                          : isSelected
                          ? const Color(secondaryColor)
                          : const Color(secondaryColor).withAlpha(60),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        slot.startTime,
                        style: TextStyle(
                          fontFamily: "PoppinsRegular",
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isDisabled
                              ? const Color(inactiveColor)
                              : isSelected
                              ? Colors.white
                              : const Color(primaryColor),
                          decoration: slot.booked
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      if (slot.booked) ...[
                        const SizedBox(width: 4),
                        Icon(
                          Icons.block_rounded,
                          size: 12,
                          color: isDisabled
                              ? const Color(inactiveColor).withAlpha(180)
                              : Colors.white70,
                        ),
                      ],
                      if (isDisabled && !slot.booked) ...[
                        const SizedBox(width: 4),
                        Icon(
                          Icons.lock_clock_rounded,
                          size: 12,
                          color: const Color(inactiveColor).withAlpha(180),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          // Legend
          Row(
            children: [
              _LegendDot(color: const Color(secondaryColor)),
              const SizedBox(width: 4),
              const Text(
                "Available",
                style: TextStyle(fontSize: 11, color: Color(inactiveColor)),
              ),
              const SizedBox(width: 16),
              _LegendDot(color: const Color(inactiveColor)),
              const SizedBox(width: 4),
              const Text(
                "Booked",
                style: TextStyle(fontSize: 11, color: Color(inactiveColor)),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.lock_clock_rounded,
                size: 10,
                color: const Color(inactiveColor),
              ),
              const SizedBox(width: 4),
              const Text(
                "Soon",
                style: TextStyle(fontSize: 11, color: Color(inactiveColor)),
              ),
            ],
          ),
          if (widget.selectedSlot != null)
            _buildSelectedSlotCard(widget.selectedSlot!),
          _buildBookButton(),
        ],
      ),
    );
  }

  Widget _buildSelectedSlotCard(String slotKey) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(secondaryColor).withAlpha(20),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(secondaryColor).withAlpha(80)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Color(secondaryColor),
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            "Selected: $slotKey",
            style: const TextStyle(
              fontFamily: "PoppinsRegular",
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(secondaryColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookButton() {
    final canBook = widget.selectedSlot != null && widget.onBook != null;
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: canBook ? widget.onBook : null,
        style: FilledButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: const Color(secondaryColor),
          disabledBackgroundColor: const Color(secondaryColor).withAlpha(80),
          disabledForegroundColor: Colors.white70,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          minimumSize: const Size(0, 50),
        ),
        child: const Text(
          "Book Appointment",
          style: TextStyle(
            fontFamily: "PoppinsRegular",
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  const _LegendDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
