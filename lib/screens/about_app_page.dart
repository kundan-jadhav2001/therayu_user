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
        titleSpacing: 18,
        title: SizedBox(
          width: 121,
          height: 24,
          child: const Text(
            'About App',
            style: TextStyle(
              fontFamily: 'PoppinsRegular',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0A3547),
            ),
          ),
        ),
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
                          Container(
                            height: 107,
                            width: 105,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1C4F65),
                              borderRadius: BorderRadius.circular(18),
                              image: const DecorationImage(
                                image: AssetImage('assets/images/logo.png'),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          SizedBox(
                            width: 231,
                            height: 24,
                            child: Text(
                              'Developed By Therayu Team',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'PoppinsRegular',
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                height: 1.0,
                                letterSpacing: 0,
                                color: Color(0xFF0A3547),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          SizedBox(
                            width: 352,
                            height: 48,
                            child: Text(
                              'Therayu is your all-in-one physiotherapy companion — built to simplify online consultations, session tracking, and recovery monitoring for both doctors and patients.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontFamily: 'Roboto',
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                fontStyle: FontStyle.italic,
                                height: 1.0,
                                letterSpacing: 0,
                                color: Color(0xFFAFAFB0),
                              ),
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
            const SizedBox(height: 80),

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
      padding: const EdgeInsets.symmetric(vertical: 6),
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
