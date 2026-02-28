import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/utils/colors.dart' as AppColors;
import 'dart:math';

/// =====================
/// EVENT
/// =====================
abstract class PillEvent {}

class UpdatePillStatus extends PillEvent {
  final int index;
  final String status;

  UpdatePillStatus(this.index, this.status);
}

class UpdatePillTime extends PillEvent {
  final int index;
  final String newTime;

  UpdatePillTime(this.index, this.newTime);
}

/// =====================
/// STATE
/// =====================
class PillState {
  final List<Map<String, String>> pills;

  PillState(this.pills);
}

/// =====================
/// BLOC
/// =====================
class PillBloc extends Bloc<PillEvent, PillState> {
  PillBloc()
    : super(
        PillState([
          {
            "title": "Aspirin 100mg",
            "subtitle": "1 tablet after breakfast",
            "time": "10:25 AM • Today, Dec 28",
            "status": "Missed",
          },
          {
            "title": "Vitamin D3",
            "subtitle": "1 tablet with dinner",
            "time": "10:30 PM • Today, Dec 28",
            "status": "Scheduled",
          },
          {
            "title": "Vitamin ABC",
            "subtitle": "1 tablet with breakfast",
            "time": "08:30 PM • Today, Dec 28",
            "status": "Taken",
          },
        ]),
      ) {
    on<UpdatePillStatus>((event, emit) {
      final updated = List<Map<String, String>>.from(state.pills);
      updated[event.index]["status"] = event.status;
      emit(PillState(updated));
    });

    on<UpdatePillTime>((event, emit) {
      final updated = List<Map<String, String>>.from(state.pills);
      updated[event.index]["time"] = event.newTime;
      emit(PillState(updated));
    });
  }
}

/// =====================
/// SCREEN
/// =====================
class PillReminderScreen extends StatelessWidget {
  const PillReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PillBloc(),
      child: const _PillReminderView(),
    );
  }
}

class _PillReminderView extends StatelessWidget {
  const _PillReminderView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Pill Reminder",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BlocBuilder<PillBloc, PillState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Today's Schedule",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "${state.pills.length} Pills",
                      style: const TextStyle(color: AppColors.secondaryText),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: state.pills.length,
                    itemBuilder: (context, index) {
                      final pill = state.pills[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: PillCard(
                          index: index,
                          title: pill["title"]!,
                          subtitle: pill["subtitle"]!,
                          time: pill["time"]!,
                          status: pill["status"]!,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// =====================
/// CARD
/// =====================
class PillCard extends StatefulWidget {
  final int index;
  final String title;
  final String subtitle;
  final String time;
  final String status;

  const PillCard({
    super.key,
    required this.index,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.status,
  });

  @override
  State<PillCard> createState() => _PillCardState();
}

class _PillCardState extends State<PillCard>
    with SingleTickerProviderStateMixin {
  bool isExpanded = false;
  bool isEditMode = false;
  int? selectedMinutes;
  TimeOfDay selectedTime = const TimeOfDay(hour: 7, minute: 00);

  Color getStatusBg() {
    switch (widget.status) {
      case "Missed":
        return AppColors.missedBg;
      case "Taken":
        return AppColors.takenBg;
      default:
        return AppColors.scheduledBg;
    }
  }

  Color getStatusText() {
    switch (widget.status) {
      case "Missed":
        return AppColors.missedText;
      case "Taken":
        return AppColors.takenText;
      default:
        return AppColors.scheduledText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          /// TOP SECTION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          widget.time,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusBg(),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      widget.status,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: getStatusText(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isEditMode = !isEditMode;
                      });
                    },
                    child: SvgPicture.asset(
                      "assets/icons/edit.svg",
                      height: 18,
                      width: 18,
                      colorFilter: const ColorFilter.mode(
                        AppColors.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          /// BUTTON SECTION
          /// BUTTON SECTION
          if (isEditMode) ...[
            Column(
              children: [
                const SizedBox(height: 12),

                /// ROUTINE ROW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Set Routine",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Switch(
                      value: true,
                      activeColor: AppColors.primary,
                      onChanged: (value) {},
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                /// TIME ROW
                Row(
                  children: const [
                    Icon(Icons.access_time, size: 16, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      "06:30 AM",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                /// ADD NEW EVENT
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) => AddNewEventSheet(
                        initialTime: selectedTime,
                        onTimeSelected: (time) {
                          final formatted = "${time.format(context)} • Today";

                          context.read<PillBloc>().add(
                            UpdatePillTime(widget.index, formatted),
                          );
                        },
                      ),
                    );
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.add, color: AppColors.primary),
                      const SizedBox(width: 6),
                      const Text(
                        "Add New Event",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// SAVE BUTTON
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isEditMode = false;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      "Save",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ] else if (widget.status == "Taken") ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.takenBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                "Taken ✓",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.takenText,
                ),
              ),
            ),
          ] else if (widget.status == "Scheduled") ...[
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.scheduledBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "Scheduled",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.scheduledText,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _button("Skip", AppColors.skipBg, Colors.red, () {
                  context.read<PillBloc>().add(
                    UpdatePillStatus(widget.index, "Missed"),
                  );
                }),
              ],
            ),
          ] else ...[
            Column(
              children: [
                if (!isExpanded)
                  Row(
                    children: [
                      _button("Take Now", AppColors.primary, Colors.white, () {
                        context.read<PillBloc>().add(
                          UpdatePillStatus(widget.index, "Taken"),
                        );
                      }),
                      const SizedBox(width: 8),
                      _button(
                        "Later",
                        AppColors.laterBg,
                        AppColors.primary,
                        () {
                          setState(() {
                            isExpanded = true;
                          });
                        },
                      ),
                      const SizedBox(width: 8),
                      _button("Skip", AppColors.skipBg, Colors.red, () {
                        context.read<PillBloc>().add(
                          UpdatePillStatus(widget.index, "Missed"),
                        );
                      }),
                    ],
                  )
                else
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isExpanded = false;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Later",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: isExpanded
                      ? Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _circleOption("10"),
                              _circleOption("20"),
                              _circleOption("30"),
                            ],
                          ),
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _circleOption(String mins) {
    final int value = int.parse(mins);
    final bool isSelected = selectedMinutes == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMinutes = value;
        });

        Future.delayed(const Duration(milliseconds: 250), () {
          setState(() {
            isExpanded = false;
          });

          context.read<PillBloc>().add(
            UpdatePillStatus(widget.index, "Scheduled"),
          );
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 75,
        width: 75,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? AppColors.primary : AppColors.laterBg,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              mins,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.primary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "mins",
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(String text, Color bg, Color textColor, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// =====================
/// ADD NEW EVENT SHEET
/// =====================

class AddNewEventSheet extends StatefulWidget {
  final TimeOfDay initialTime;
  final Function(TimeOfDay) onTimeSelected;

  const AddNewEventSheet({
    super.key,
    required this.initialTime,
    required this.onTimeSelected,
  });

  @override
  State<AddNewEventSheet> createState() => _AddNewEventSheetState();
}

class _AddNewEventSheetState extends State<AddNewEventSheet> {
  final TextEditingController eventController = TextEditingController();

  late int hour;
  late int minute;
  bool isAM = true;
  bool selectingHour = true;

  @override
  void initState() {
    super.initState();
    hour = widget.initialTime.hourOfPeriod == 0
        ? 12
        : widget.initialTime.hourOfPeriod;
    minute = widget.initialTime.minute;
    isAM = widget.initialTime.period == DayPeriod.am;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 340,
        padding: const EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.zero,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// HEADER STRIP
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFF4F4F4),
                borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: const Center(
                child: Text(
                  "ADD NEW EVENT",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  /// EVENT INPUT
                  TextField(
                    controller: eventController,
                    decoration: InputDecoration(
                      hintText: "Add event name (eg. bedtime, workout)",
                      hintStyle: const TextStyle(fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFFF1F1F1),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  /// ✅ INNER WHITE CARD (STARTS RIGHT BELOW INPUT)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        /// SELECT TIME
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "SELECT TIME",
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                              letterSpacing: 1,
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        /// TIME DISPLAY
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _timeBox(
                              hour,
                              selected: selectingHour,
                              isHour: true,
                            ),
                            const SizedBox(width: 6),
                            const Text(":", style: TextStyle(fontSize: 26)),
                            const SizedBox(width: 6),
                            _timeBox(
                              minute,
                              selected: !selectingHour,
                              isHour: false,
                            ),
                            const SizedBox(width: 14),
                            Column(
                              children: [
                                _ampmButton("AM", isAM),
                                const SizedBox(height: 6),
                                _ampmButton("PM", !isAM),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// CLOCK
                        SizedBox(
                          height: 280,
                          width: 280,
                          child: AnalogClockDial(
                            selectingHour: selectingHour,
                            selectedHour: hour,
                            selectedMinute: minute,
                            onHourChanged: (h) {
                              setState(() {
                                hour = h;
                              });
                            },
                            onMinuteChanged: (m) {
                              setState(() {
                                minute = m;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  const SizedBox(height: 10),

                  /// ACTION BUTTONS
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "CANCEL",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          int finalHour = hour % 12;
                          if (!isAM) finalHour += 12;

                          widget.onTimeSelected(
                            TimeOfDay(hour: finalHour, minute: minute),
                          );

                          Navigator.pop(context);
                        },
                        child: const Text(
                          "OK",
                          style: TextStyle(color: Colors.teal),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeBox(int value, {required bool selected, required bool isHour}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectingHour = isHour;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFAEDAD7) : const Color(0xFFE6F0EF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          value.toString().padLeft(2, '0'),
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _ampmButton(String text, bool selected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isAM = text == "AM";
        });
      },
      child: Container(
        width: 45,
        padding: const EdgeInsets.symmetric(vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF009688) : const Color(0xFFE0E0E0),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

/// =====================
/// ANALOG CLOCK DIAL
/// =====================
class AnalogClockDial extends StatelessWidget {
  final bool selectingHour;
  final int selectedHour;
  final int selectedMinute;
  final Function(int) onHourChanged;
  final Function(int) onMinuteChanged;

  const AnalogClockDial({
    super.key,
    required this.selectingHour,
    required this.selectedHour,
    required this.selectedMinute,
    required this.onHourChanged,
    required this.onMinuteChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;

        final numberRadius = size.width * 0.40;
        final handRadius = size.width * 0.32;

        return GestureDetector(
          onPanStart: (d) => _handleTouch(d.localPosition, size),
          onPanUpdate: (d) => _handleTouch(d.localPosition, size),
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Background Circle
              Container(
                width: size.width,
                height: size.width,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF1F1F1),
                ),
              ),

              /// Numbers (Hour + Minute)
              ...List.generate(12, (index) {
                final angle = (2 * pi / 12) * index - pi / 2;

                final displayNumber = selectingHour
                    ? (index == 0 ? 12 : index)
                    : (index * 5);

                return Transform.translate(
                  offset: Offset(
                    numberRadius * cos(angle),
                    numberRadius * sin(angle),
                  ),
                  child: SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: Text(
                        "$displayNumber",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black, // ← STEP 5 HERE
                        ),
                      ),
                    ),
                  ),
                );
              }),

              /// Hand
              CustomPaint(
                size: size,
                painter: _HandPainter(
                  selectingHour ? (selectedHour - 1) : (selectedMinute ~/ 5),
                  handRadius,
                ),
              ),

              /// Center Dot
              Container(
                height: 6,
                width: 6,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF0E8C7E),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _handleTouch(Offset position, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final dx = position.dx - center.dx;
    final dy = position.dy - center.dy;

    double angle = atan2(dy, dx) * 180 / pi + 90;
    if (angle < 0) angle += 360;

    int index = (angle / 30).round() % 12;

    if (selectingHour) {
      int hour = index == 0 ? 12 : index;
      onHourChanged(hour);
    } else {
      onMinuteChanged(index * 5);
    }
  }
}

class _HandPainter extends CustomPainter {
  final int index;
  final double radius;

  _HandPainter(this.index, this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final radians = (index * 30) * pi / 180 - pi / 2;

    final end = Offset(
      center.dx + radius * cos(radians),
      center.dy + radius * sin(radians),
    );

    final linePaint = Paint()
      ..color = const Color(0xFF0E8C7E)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, end, linePaint);

    final circlePaint = Paint()..color = const Color(0xFF0E8C7E);

    canvas.drawCircle(end, 12, circlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
