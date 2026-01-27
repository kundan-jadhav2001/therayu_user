import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          'About App',
          style: TextStyle(
            color: Color(0xFF1C4F65),
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Column(
          children: [
            /// MAIN CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 24,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          /// App Logo
                          Container(
                            height: 107,
                            width: 105,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1C4F65),
                              borderRadius: BorderRadius.circular(18),
                              image: const DecorationImage(
                                image: AssetImage(
                                  'assets/images/splash_screen/logo.png', // replace later
                                ),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'Developed by Therayu Team',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF1C4F65),
                            ),
                          ),

                          const SizedBox(height: 8),

                          const Text(
                            'Therayu is your all-in-one physiotherapy companionz — built to simplify online consultations, session tracking, and recovery monitoring for both doctors and patients.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 28),

                          _infoRow('Version', 'v1.2.3'),
                          _infoRow('Build', '#412'),
                          _infoRow('Last Update', '01/05/2025'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// FOOTER (BOTTOM)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                '© 2025 Therayu. All rights reserved.',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1F3D3E),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F3D3E),
            ),
          ),
        ],
      ),
    );
  }
}
