import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedServiceIndex = 0;
  int selectedDoctorIndex = 0;

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                    decoration: const BoxDecoration(
                      color: Color(0x263FA5B1),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                "assets/images/profile.png",
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Hello Zoya!",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F3D3E),
                                ),
                              ),
                            ),
                            Icon(Icons.search, color: Color(0xFF1F3D3E)),
                            SizedBox(width: 10),
                            Icon(
                              Icons.notifications_none,
                              color: Color(0xFF1F3D3E),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                        Container(
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: const Row(
                            children: [
                              Icon(Icons.search, color: Colors.grey),
                              SizedBox(width: 8),
                              Text(
                                "Search Patient name / Id",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "Services",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Color(0xFF1F3D3E),
                          ),
                        ),

                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _serviceItemImage(
                              "assets/images/physiotherapy .png",
                              95,
                              47,
                            ),
                            // _serviceItemImage("assets/images/yoga.png", 82, 47),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedServiceIndex = 1;
                                });
                              },
                              child: _serviceItemImage(
                                "assets/images/yoga.png",
                                82,
                                47,
                              ),
                            ),

                            _serviceItemImage(
                              "assets/images/labbutton.png",
                              84,
                              47,
                            ),
                            _serviceItemImage(
                              "assets/images/ayurvedic.png",
                              84,
                              47,
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -90,
                    left: 16,
                    right: 16,
                    child: Container(
                      height: 176,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F3),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 12,
                            color: Colors.black.withOpacity(0.08),
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 110),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "For You",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0A3547),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  const Text(
                    "For you",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F3D3E),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6E8EC), // light blue background
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Doctor Image
                        SizedBox(
                          width: 46,
                          height: 43,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              10,
                            ), // adjust 8–12 if needed
                            child: Image.asset(
                              "assets/images/male_doctor.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(width: 14),

                        // Doctor Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                "Dr. Hamza",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              SizedBox(height: 2),

                              Text(
                                "Ortho",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF1F3D3E),
                                ),
                              ),

                              SizedBox(height: 8),

                              Row(
                                children: [
                                  Icon(Icons.access_time, size: 16),
                                  SizedBox(width: 6),
                                  Text("10:30 AM - 3:30"),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Rating + Fee
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 18),
                                SizedBox(width: 4),
                                Text("4.9"),
                              ],
                            ),

                            SizedBox(height: 18),

                            Text(
                              "Fee: ₹1000",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Quick Action",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0A3547),
                  ),
                ),
              ),

              ///
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _quickActionImage("assets/images/lab.png", "Lab", 58, 58),
                    _quickActionImage(
                      "assets/images/library.png",
                      "Exercise\nLibrary",
                      58,
                      58,
                    ),
                    _quickActionImage(
                      "assets/images/medicine.png",
                      "Medicine",
                      65,
                      65,
                    ),
                    _quickActionImage("assets/images/more.png", "More", 55, 55),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _doctorCard(
                  0,
                  "assets/images/male_doctor.png",
                  "Dr. Hamza",
                  "Ortho",
                  "10:30 AM - 3:30",
                  "₹1000",
                  "4.9",
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _doctorCard(
                  1,
                  "assets/images/female_doctor.png",
                  "Dr. Hema",
                  "Physiotherapist",
                  "10:30 AM - 3:30",
                  "₹300",
                  "5.0",
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _serviceItemImage(String imagePath, double width, double height) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(imagePath, fit: BoxFit.contain),
    );
  }

  Widget _quickActionImage(
    String imagePath,
    String label,
    int height,
    int width,
  ) {
    return Column(
      children: [
        Image.asset(imagePath, width: 58, height: 58),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0A3547),
          ),
        ),
      ],
    );
  }

  Widget _doctorCard(
    int index,
    String image,
    String name,
    String spec,
    String time,
    String fee,
    String rating,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDoctorIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              child: Image.asset(
                image,
                height: 120,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF0A3547),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Color(0xFFF5A623),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              rating,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      spec,
                      style: const TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Fee: $fee",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 14),
              child: Icon(
                Icons.arrow_forward,
                size: 22,
                color: Color(0xFF0A3547),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
