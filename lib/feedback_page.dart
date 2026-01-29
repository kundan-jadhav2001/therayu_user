import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  int selectedLevel = 2;
  int appRating = 0;

  final List<String> emojiImages = [
    'assets/images/worst.png',
    'assets/images/not_good.png',
    'assets/images/fine.png',
    'assets/images/look_good.png',
    'assets/images/very_good.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(226, 255, 255, 255),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 18),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'feedback',
          style: TextStyle(
            color: Color(0xFF1C4F65),
            fontWeight: FontWeight.w700,
            fontFamily: 'PoppinsRegular',
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Instructor Rating
              const Text(
                'Yoga rating',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontFamily: 'PoppinsRegular',
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Share your experience with Yoga instructor',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontSize: 12,
                  fontFamily: 'PoppinsRegular',
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(5, (index) {
                  bool isActive = index <= selectedLevel;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedLevel = index;
                      });
                    },
                    child: Column(
                      children: [
                        AnimatedScale(
                          scale: isActive ? 1.2 : 1.0,
                          duration: const Duration(milliseconds: 200),
                          child: Opacity(
                            opacity: isActive ? 1.0 : 0.3,
                            child: Image.asset(
                              emojiImages[index],
                              width: 36,
                              height: 36,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ),
                  );
                }),
              ),

              const SizedBox(height: 20),

              Slider(
                value: selectedLevel.toDouble(),
                min: 0,
                max: 4,
                divisions: 4,
                activeColor: const Color(0xff3FA5B1),
                onChanged: (value) {
                  setState(() {
                    selectedLevel = value.round();
                  });
                },
              ),

              const SizedBox(height: 16),

              /// Instructor Feedback
              const Text(
                'Additional feedback',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Add your comments...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xFFB0B0B0),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// App Rating
              const Text(
                'App rating',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'Your service rating',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(
                      Icons.star,
                      color: index < appRating ? Colors.amber : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        appRating = index + 1;
                      });
                    },
                  );
                }),
              ),

              const SizedBox(height: 8),

              /// App Feedback
              const Text(
                'Additional feedback,',
                style: TextStyle(
                  color: Color(0xFF1C4F65),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Add your comments...',
                  hintStyle: const TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Color(0xFFB0B0B0),
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff3FA5B1),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // submit logic
                  },
                  child: const Text(
                    'Submit feedback',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
