import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PillListScreen extends StatelessWidget {
  const PillListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Pill Reminder",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            /// Today's Schedule Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Today's Schedule",
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "3 Pills",
                  style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Pills List
            Expanded(
              child: ListView(
                children: const [
                  PillCard(
                    name: "Aspirin 100mg",
                    subtitle: "1 tablet after breakfast",
                    time: "10 : 25 AM",
                    status: "missed",
                  ),
                  SizedBox(height: 14),
                  PillCard(
                    name: "Aspirin 100mg",
                    subtitle: "1 tablet after breakfast",
                    time: "10 : 25 AM",
                    status: "missed",
                  ),
                  SizedBox(height: 14),
                  PillCard(
                    name: "Vitamin D3",
                    subtitle: "1 tablet with dinner",
                    time: "10 : 30 PM",
                    status: "scheduled",
                  ),
                  SizedBox(height: 14),
                  PillCard(
                    name: "Vitamin ABC",
                    subtitle: "1 tablet with breakfast",
                    time: "08 : 30 PM",
                    status: "taken",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PillCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final String time;
  final String status;

  const PillCard({
    super.key,
    required this.name,
    required this.subtitle,
    required this.time,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              _buildStatus(),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 8),

          /// Time Row
          Row(
            children: [
              const Icon(Icons.access_time, size: 14, color: Color(0xFF3FA5B1)),
              const SizedBox(width: 6),
              Text(
                "$time • Today, Dec 28",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// Action Buttons
          if (status != "taken")
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    "Take Now",
                    const Color(0xFF3FA5B1),
                    Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _actionButton(
                    "Later",
                    const Color(0xFFE8EFF2),
                    Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _actionButton(
                    "Skip",
                    const Color(0xFFFBE4E6),
                    Colors.red,
                  ),
                ),
              ],
            ),

          if (status == "taken")
            Container(
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE6E6E6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check, size: 16),
                  const SizedBox(width: 6),
                  Text("Taken", style: GoogleFonts.poppins(fontSize: 12)),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatus() {
    if (status == "missed") {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFFBE4E6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          "Missed",
          style: GoogleFonts.poppins(fontSize: 11, color: Colors.red),
        ),
      );
    }
    return const SizedBox();
  }

  Widget _actionButton(String text, Color bgColor, Color textColor) {
    return Container(
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
    );
  }
}
