import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// STEP 1 - HEADER
              buildHeader(),

              const SizedBox(height: 20),

              /// STEP 2 - SERVICES
              buildServices(),

              const SizedBox(height: 20),

              /// STEP 3 - BANNER
              buildBanner(),

              const SizedBox(height: 20),

              /// STEP 4 - QUICK ACCESS
              buildQuickAccess(),

              const SizedBox(height: 20),

              /// STEP 5 - OVERALL PROGRESS
              buildOverallProgress(),
            ],
          ),
        ),
      ),
    );
  }

  /// HEADER
  Widget buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage("assets/images/user.png"),
            ),

            const SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "WELCOME BACK",
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),

                Text(
                  "John Martin",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),

        Row(
          children: const [
            Icon(Icons.search),

            SizedBox(width: 16),

            Icon(Icons.notifications_none),
          ],
        ),
      ],
    );
  }

  /// SERVICES
  Widget buildServices() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Services",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            serviceItem(Icons.healing, "Physiotherapy"),
            serviceItem(Icons.spa, "Ayurveda"),
            serviceItem(Icons.biotech, "Lab & Scans"),
            serviceItem(Icons.self_improvement, "Yoga"),
          ],
        ),
      ],
    );
  }

  /// SERVICE ITEM
  Widget serviceItem(IconData icon, String title) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
            ],
          ),
          child: Icon(icon, color: const Color(0xFF0E7490), size: 26),
        ),

        const SizedBox(height: 6),

        Text(title, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  /// BANNER
  Widget buildBanner() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: const Center(
        child: Text("Banner Area", style: TextStyle(color: Colors.grey)),
      ),
    );
  }

  /// QUICK ACCESS
  Widget buildQuickAccess() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Access",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            quickAccessItem(Icons.calendar_today, "Book\nAppointment"),
            quickAccessItem(Icons.biotech, "Book\nLab Test"),
            quickAccessItem(Icons.medical_services, "Book\nScan"),
            quickAccessItem(Icons.history, "Appointments"),
          ],
        ),
      ],
    );
  }

  /// QUICK ACCESS CARD
  Widget quickAccessItem(IconData icon, String title) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
            ],
          ),
          child: Icon(icon, color: Colors.orange, size: 28),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }

  /// OVERALL PROGRESS
  Widget buildOverallProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Overall Progress",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(child: progressCard("75%", "Recovery", Colors.teal)),

            const SizedBox(width: 12),

            Expanded(child: progressCard("7/10", "Pain Level", Colors.orange)),
          ],
        ),
      ],
    );
  }

  /// PROGRESS CARD
  Widget progressCard(String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 60,
            width: 60,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: label == "Recovery" ? 0.75 : 0.7,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation(color),
                ),

                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Text(
            label,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
