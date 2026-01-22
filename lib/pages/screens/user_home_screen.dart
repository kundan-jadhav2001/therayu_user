import 'package:flutter/material.dart';
import 'package:therayu_user/components/cards/schedule_card.dart';

class UserHomeScreen extends StatelessWidget {
  const UserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Text("Home Screen"),
              ScheduleCard(),
            ],
          ),
        ),
      ),
    );
  }
}
