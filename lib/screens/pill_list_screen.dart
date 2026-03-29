import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:therayu_user/blocs/pill_reminder/pill_reminder_bloc.dart';
import 'package:therayu_user/blocs/pill_reminder/pill_reminder_event.dart';
import 'package:therayu_user/blocs/pill_reminder/pill_reminder_state.dart';
import 'package:therayu_user/utils/colors.dart' as app_colors;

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
      backgroundColor: app_colors.screenBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Pill Reminder",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: BlocBuilder<PillBloc, PillState>(
        builder: (context, state) {
          if (state is PillLoading) {
            return const Center(
              child: CircularProgressIndicator(color: app_colors.primary),
            );
          }

          if (state is PillLoaded) {
            final pills = state.pills;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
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
                        "${pills.length} Pills",
                        style: const TextStyle(color: app_colors.secondaryText),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Expanded(
                    child: ListView.builder(
                      itemCount: pills.length,
                      itemBuilder: (context, index) {
                        final pill = pills[index];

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
              ),
            );
          }

          if (state is PillError) {
            return Center(
              child: Text(state.message, style: const TextStyle(fontSize: 16)),
            );
          }

          return const Center(child: Text("No data"));
        },
      ),
    );
  }
}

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

class _PillCardState extends State<PillCard> {
  Color getStatusBg() {
    switch (widget.status) {
      case "Missed":
        return app_colors.missedBg;
      case "Taken":
        return app_colors.takenBg;
      default:
        return app_colors.scheduledBg;
    }
  }

  Color getStatusText() {
    switch (widget.status) {
      case "Missed":
        return app_colors.missedText;
      case "Taken":
        return app_colors.takenText;
      default:
        return app_colors.scheduledText;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: app_colors.cardBackground,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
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
                        color: app_colors.secondaryText,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 16,
                          color: app_colors.primary,
                        ),

                        const SizedBox(width: 6),

                        Text(
                          widget.time,
                          style: const TextStyle(
                            fontSize: 13,
                            color: app_colors.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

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
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _button(
                  "Take Now",
                  app_colors.primary,
                  Colors.white,
                  () {
                    context.read<PillBloc>().add(
                      UpdatePillStatus(widget.index, "Taken"),
                    );
                  },
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _button("Skip", app_colors.skipBg, Colors.red, () {
                  context.read<PillBloc>().add(
                    UpdatePillStatus(widget.index, "Missed"),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _button(String text, Color bg, Color textColor, VoidCallback onTap) {
    return GestureDetector(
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
    );
  }
}
