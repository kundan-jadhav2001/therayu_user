import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therayu_user/utils/colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _progressTab = 0;
  int _navIndex = 0;
  double _dragPosition = 0;
  bool _isCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 12),
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildServices(),
                  const SizedBox(height: 20),
                  _buildBanner(),
                  const SizedBox(height: 24),
                  _buildProgressSection(),
                  const SizedBox(height: 24),
                  const SizedBox(height: 24),
                  _buildUpcomingSessions(),
                  const SizedBox(height: 24),
                  _buildDoctors(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundImage: AssetImage('assets/images/john_martin.png'),
          backgroundColor: AppColors.teal.withOpacity(0.12),
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'WELCOME BACK,',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textSecondary,
                  letterSpacing: 0.4,
                ),
              ),
              Text(
                'John Martin',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        _topIconBtn(Icons.search),
        const SizedBox(width: 8),
        _topIconBtn(Icons.notifications_none_outlined),
      ],
    );
  }

  Widget _topIconBtn(IconData icon) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(icon, size: 19, color: AppColors.textSecondary),
    );
  }

  Widget _buildServices() {
    final services = [
      {
        'img': 'assets/images/service/physiotherapy.png',
        'label': 'Physiotherapy',
      },
      {'img': 'assets/images/service/ayurveda.png', 'label': 'Ayurveda'},
      {'img': 'assets/images/service/labscan.png', 'label': 'Lab & Scans'},
      {'img': 'assets/images/service/yoga.png', 'label': 'Yoga'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('Services'),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: services
              .map((s) => _serviceItem(s['img']!, s['label']!))
              .toList(),
        ),
      ],
    );
  }

  Widget _serviceItem(String img, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Image.asset(img, width: 30, height: 30, fit: BoxFit.contain),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  Widget _buildBanner() {
    return Container(
      width: double.infinity,
      height: 162,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [AppColors.teal, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: -24,
            child: _circle(110, Colors.white.withOpacity(0.08)),
          ),
          Positioned(
            right: 50,
            bottom: -30,
            child: _circle(80, Colors.white.withOpacity(0.06)),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Book Your Next',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Health Session',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.screenBg,
                    foregroundColor: AppColors.teal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 9,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    elevation: 0,
                  ),
                  child: const Text(
                    'Book Now',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }

  Widget _buildProgressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _heading('Overall Progress'),
        const SizedBox(height: 14),
        _buildProgressTabs(),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: KeyedSubtree(
            key: ValueKey(_progressTab),
            child: _buildProgressContent(),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressTabs() {
    const tabs = ['Physiotherapy', 'Yoga', 'Lab & Scans'];

    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: const Color(0xFFE6EEF2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final active = i == _progressTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _progressTab = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.all(3),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  tabs[i],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildProgressContent() {
    if (_progressTab == 0) return _physioProgress();
    if (_progressTab == 1) return _yogaProgress();
    return _labProgress();
  }

  Widget _physioProgress() {
    return Column(
      // ✅ CHANGED (Row → Column)
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // LEFT CARD
            Container(
              width: 160,
              padding: const EdgeInsets.all(14),
              decoration: _card(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Shoulder Rehabilitation',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: _circularProgress(
                      value: 0.75,
                      label: '75%',
                      sublabel: 'Completed',
                      color: AppColors.teal,
                      size: 82,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _infoRow('Session Completed'),
                  _infoValue('9 / 12 Sessions'),
                  const SizedBox(height: 4),
                  _infoRow('Next Session'),
                  _infoValue('Tomorrow - 08:30 AM'),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // RIGHT SIDE
            Expanded(
              child: Column(
                children: [
                  // PAIN LEVEL
                  Container(
                    height: 100,
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: _card(),
                    child: Row(
                      children: [
                        _circularProgress(
                          value: 0.7,
                          label: '7/10',
                          sublabel: '',
                          color: AppColors.warning,
                          size: 60,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Pain Level',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.warning,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // PAIN REDUCTION
                  Container(
                    height: 100, // ✅ SAME HEIGHT
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: _card(),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _statusChip('ACTIVE', AppColors.teal),
                        const SizedBox(height: 5),
                        const Text(
                          'Current Phase',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Pain Reduction',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '80% Comp. Rate',
                          style: TextStyle(fontSize: 10),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          '3 Daily Exercises',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _yogaProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 160,
                padding: const EdgeInsets.all(14),
                decoration: _card(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Warmup Workout',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 14),

                    Center(
                      child: _circularProgress(
                        value: 0.75,
                        label: '75%',
                        sublabel: 'Completed',
                        color: AppColors.teal,
                        size: 82,
                      ),
                    ),

                    const SizedBox(height: 14),

                    _infoRow('Session Completed'),
                    _infoValue('7 / 12 Sessions'),

                    const SizedBox(height: 4),

                    _infoRow('Next Session'),
                    _infoValue('Tomorrow - 08:30 AM'),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: _card(),
                        child: Row(
                          children: [
                            _circularProgress(
                              value: 0.7,
                              label: '7/10',
                              sublabel: '',
                              color: Colors.orange,
                              size: 60,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Progress Level',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: _card(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Current Phase',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                _statusChip('ACTIVE', Colors.green),
                              ],
                            ),

                            const Text(
                              'Flexibility',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/Icon.svg',
                                  height: 14,
                                  width: 14,
                                  color: AppColors.teal,
                                ),
                                const SizedBox(width: 6),

                                const Text(
                                  "80% Comp. Rate'\n 4 Daily Exercises",
                                  style: TextStyle(fontSize: 11),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        _slideToStart(),
      ],
    );
  }

  Widget _slideToStart() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth - 50;

        return Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFF4F6F8), // light grey background
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: const Color(0xFF0E3B43), // dark teal border
              width: 1.5,
            ),
          ),
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              // TEXT
              Center(
                child: Text(
                  _isCompleted
                      ? "Session Started ✅"
                      : "Slide to start your session",
                  style: const TextStyle(fontSize: 12),
                ),
              ),

              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                left: _dragPosition,
                child: GestureDetector(
                  onHorizontalDragUpdate: (details) {
                    setState(() {
                      _dragPosition += details.delta.dx;

                      if (_dragPosition < 0) _dragPosition = 0;
                      if (_dragPosition > maxWidth) {
                        _dragPosition = maxWidth;
                      }
                    });
                  },

                  onHorizontalDragEnd: (_) {
                    if (_dragPosition > maxWidth * 0.8) {
                      setState(() {
                        _dragPosition = maxWidth;
                        _isCompleted = true;
                      });

                      Future.delayed(const Duration(seconds: 1), () {
                        setState(() {
                          _dragPosition = 0;
                          _isCompleted = false;
                        });
                      });
                    } else {
                      // ❌ RESET
                      setState(() {
                        _dragPosition = 0;
                      });
                    }
                  },

                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E3B43),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.call,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _labProgress() {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: _card(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Apollo Diagnostics",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Center(
                          child: CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage(
                              "assets/images/doctor_profile_image.png",
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "2.1 km",
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "Test At Home",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Time",
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 2),

                        const Text(
                          "7:00 AM - 9:00 PM",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          "Location",
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.textSecondary,
                          ),
                        ),

                        const SizedBox(height: 2),

                        const Text(
                          "Pcmc Pune",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: _card(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Out For Take Sample",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Expanded(
                                    child: Text(
                                      "Veer is on the way to\nCollect your Sample",
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.teal,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      "12\nMin",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: _card(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text(
                                    "Name Of Test",
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  Text(
                                    "ACTIVE",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.warning,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const Text(
                                "Full Body Checkup",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const Text(
                                "Pay 500₹",
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Report Progress',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          _buildReportStepper(),
        ],
      ),
    );
  }

  Widget _buildReportStepper() {
    const labels = [
      'Sample\nCollection',
      'Lab\nProcessing',
      'Report\nPreparation',
      'Report\nAvailable',
    ];

    const activeIndex = 0;

    return Row(
      children: List.generate(labels.length, (i) {
        final isActive = i == activeIndex;
        final isCompleted = i < activeIndex;
        final isLast = i == labels.length - 1;

        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (i != 0)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: (i <= activeIndex)
                            ? AppColors.warning
                            : Colors.grey.shade300,
                      ),
                    ),
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: isActive ? AppColors.warning : Colors.white,
                      border: Border.all(
                        color: (isActive || isCompleted)
                            ? AppColors.warning
                            : Colors.grey.shade300,
                        width: 2,
                      ),
                    ),
                    child: isActive
                        ? Center(
                            child: Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          )
                        : null,
                  ),

                  if (!isLast)
                    Expanded(
                      child: Container(
                        height: 2,
                        color: (i < activeIndex)
                            ? const Color(0xFFF5A623)
                            : Colors.grey.shade300,
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 8),

              Text(
                labels[i],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.3,
                  color: (isActive || isCompleted)
                      ? const Color(0xFF0F2A2A)
                      : Colors.grey,
                  fontWeight: (isActive || isCompleted)
                      ? FontWeight.w600
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildUpcomingSessions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _heading('Upcoming Sessions'),
            const Text(
              'See All',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _sessionCard(
                title: 'Blood Profile',
                category: 'LAB TEST',
                date: 'Oct 24, 08:30 AM',
                location: 'City Lab Clinic',
                icon: Icons.science_outlined,
                color: AppColors.teal,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _sessionCard(
                title: 'Pranayama Session',
                category: 'YOGA',
                date: 'Oct 24, 08:30',
                location: 'City Lab Clinic',
                icon: Icons.self_improvement_outlined,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _sessionCard({
    required String title,
    required String category,
    required String date,
    required String location,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: _card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 14, color: color),
              ),
              const SizedBox(width: 6),
              Text(
                category,
                style: TextStyle(
                  fontSize: 10,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          _iconRow(Icons.calendar_today_outlined, date),
          const SizedBox(height: 5),
          _iconRow(Icons.location_on_outlined, location),
        ],
      ),
    );
  }

  Widget _buildDoctors() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _heading('Doctors for you'),
            const Text(
              'See All',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 130,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, __) => _doctorCard(),
          ),
        ),
      ],
    );
  }

  Widget _doctorCard() {
    return Container(
      width: 112,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: _card(),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: AssetImage(
                  'assets/images/doctor_profile_image.png',
                ),
                backgroundColor: AppColors.teal.withOpacity(0.12),
              ),
              const SizedBox(height: 8),
              const Text(
                'Dr. John Doe',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                'Orthopedic\nPhysiotherapist',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  color: AppColors.textSecondary,
                  height: 1.3,
                ),
              ),
            ],
          ),
          // Rating badge
          Positioned(
            top: -6,
            right: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.teal.withOpacity(0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: const [
                  Icon(Icons.star, size: 9, color: AppColors.warning),
                  SizedBox(width: 2),
                  Text(
                    '4.8',
                    style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: AppColors.textPrimary,
    ),
  );
  Widget _infoRow(String text) => Text(
    text,
    style: const TextStyle(fontSize: 9, color: AppColors.textSecondary),
  );

  Widget _infoValue(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 10,
      color: AppColors.textPrimary,
      fontWeight: FontWeight.w500,
    ),
  );

  Widget _iconRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _statusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 8, // 🔥 smaller
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _circularProgress({
    required double value,
    required String label,
    required String sublabel,
    required Color color,
    required double size,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value,
              strokeWidth: 6, // 🔥 thicker → matches figma
              backgroundColor: AppColors.screenBg,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              strokeCap: StrokeCap.round,
            ),
          ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: size * 0.22, // 🔥 dynamic scaling
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              if (sublabel.isNotEmpty)
                Text(
                  sublabel,
                  style: TextStyle(
                    fontSize: size * 0.12,
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _card() {
    return BoxDecoration(
      color: AppColors.cardBg,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}
