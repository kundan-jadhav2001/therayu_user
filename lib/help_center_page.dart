import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          foregroundColor: Colors.black,
          title: const Text(
            'Help Center',
            style: TextStyle(
              fontWeight: FontWeight.w600, // Semi-bold
            ),
          ),
          bottom: const TabBar(
            indicatorColor: Color(0xff3FA5B1),
            labelColor: Color(0xff3FA5B1),
            unselectedLabelColor: Colors.grey,
            labelStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            tabs: [
              Tab(text: 'FAQs'),
              Tab(text: 'Contact Us'),
            ],
          ),
        ),
        body: const TabBarView(children: [_FaqTab(), _ContactUsTab()]),
      ),
    );
  }
}

//////////////////// FAQ TAB ////////////////////

class _FaqTab extends StatelessWidget {
  const _FaqTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _FaqTile(
          question: 'How do I start a video consultation?',
          answer:
              'Tap the Start Call button on your upcoming appointment card.',
        ),
        _FaqTile(
          question: 'Can I reschedule or cancel an appointment?',
          answer:
              'Yes, you can reschedule or cancel from the appointment screen.',
        ),
        _FaqTile(
          question: 'What should I do if the patient doesn’t join?',
          answer: 'Please wait for a few minutes or contact support.',
        ),
        _FaqTile(
          question: 'How do I check patient details before the call?',
          answer: 'Patient details are available on the appointment page.',
        ),
        _FaqTile(
          question: 'Is my video consultation secure?',
          answer: 'Yes, all consultations are encrypted and secure.',
        ),
      ],
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqTile({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(
        question,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      childrenPadding: const EdgeInsets.only(bottom: 12, left: 8, right: 8),
      children: [
        Text(answer, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

//////////////////// CONTACT US TAB ////////////////////

class _ContactUsTab extends StatelessWidget {
  const _ContactUsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ContactDropdownTile(
          icon: Icons.headset_mic,
          title: 'Customer Service',
          content: 'Our support team is available 9 AM – 6 PM.',
        ),
        ContactDropdownTile(
          icon: Icons.chat,
          title: 'WhatsApp',
          content: '+91 0123456789',
        ),
        /* ContactDropdownTile(
          icon: Icons.phone,
          title: 'Call Us',
          content: '+91 0123456789',
        ),*/
        ContactDropdownTile(
          icon: Icons.language,
          title: 'Website',
          content: 'www.therayu.com',
        ),
        ContactDropdownTile(
          icon: FontAwesomeIcons.instagram,
          title: 'Instagram',
          content: '@therayu_official',
        ),
      ],
    );
  }
}

//////////////////// CONTACT DROPDOWN TILE ////////////////////

class ContactDropdownTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;

  const ContactDropdownTile({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        childrenPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Icon(icon, color: const Color(0xff3FA5B1)),
        title: Text(
          title,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              content,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
