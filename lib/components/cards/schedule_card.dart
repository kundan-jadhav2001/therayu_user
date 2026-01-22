import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/utils/colors.dart';

class ScheduleCard extends StatelessWidget {
  const ScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            offset: Offset(3, 4),
            blurRadius: 18,
            spreadRadius: 0,
            color: const Color(primaryColor).withAlpha(25),
          ),
          BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
            color: const Color(0xFF000000).withAlpha(64),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(radius: 18),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Complete Blood Count",
                        style: const TextStyle(
                          fontFamily: "PoppinsRegular",
                          color: Color(primaryColor),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          letterSpacing: -0.32,
                        ),
                      ),
                      Text(
                        "Therayu Labs",
                        style: const TextStyle(
                          fontFamily: "PoppinsRegular",
                          color: Color(0xFF5A5A5A),
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          letterSpacing: -0.32,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                height: 24,
                width: 76,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFF0AB41E).withAlpha(25),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  "Confirmed",
                  style: const TextStyle(
                    color: Color(0xFF0AB41E),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.32,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/bottom_nav_bar_icons/calendar_outlined.svg',
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "17 October",
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1.91, color: Color(0xFFD9D9D9)),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/clock_outlined_icon.svg',
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "10:25 AM",
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1.91, color: Color(0xFFD9D9D9)),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icons/home_check_outlined_icon.svg',
                      height: 16,
                      width: 16,
                      colorFilter: ColorFilter.mode(
                        const Color(secondaryColor),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Home Consult",
                      style: const TextStyle(
                        color: Color(0xFF818686),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(0xFFFFFFFF),
                    backgroundColor: const Color(secondaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Join Call",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(secondaryColor),
                    backgroundColor: const Color(secondaryColor).withAlpha(25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Reschedule",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(0xFFD32F2F),
                    backgroundColor: const Color(0xFFD32F2F).withAlpha(25),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.zero,
                    minimumSize: Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    "Cancel",
                    style: const TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
