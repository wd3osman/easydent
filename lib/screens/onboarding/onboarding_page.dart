import 'package:flutter/material.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  int currentPage = 0;
final List<Map<String, dynamic>> pages = [
  {
    "image": "assets/illustrations/appointment.png",
    "title": "احجز موعدك بسهولة",
    "subtitle":
        "ابحث عن طبيب الأسنان المناسب \nواحجز موعدك خلال ثوانٍ.",
  },
  {
    "image": "assets/illustrations/dentist.png",
    "title": "أفضل أطباء الأسنان",
    "subtitle":
        "تصفح الأطباء والخدمات \nواختر الطبيب الأقرب إليك.",
  },
  {
    "image": "assets/illustrations/reminder.png",
    "title": "تابع علاجك باستمرار",
    "subtitle":
        "استقبل التذكيرات والإشعارات\n الخاصة بمواعيدك وعلاجك.",
  },
];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage == pages.length - 1) {
      Navigator.pushReplacementNamed(context, "/login");
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF0E8C8B);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    "/login",
                  );
                },
                child: const Text(
                  "تخطي",
                  style: TextStyle(
                    fontSize: 16,
                    color: primaryColor,
                  ),
                ),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [TweenAnimationBuilder(
  duration: const Duration(milliseconds: 500),
  tween: Tween<double>(begin: 0.8, end: 1),
  builder: (context, value, child) {
    return Transform.scale(
      scale: value,
      child: Image.asset(
        pages[index]["image"],
        height: 260,
        fit: BoxFit.contain,
      ),
    );
  },
),

                        const SizedBox(height: 50),

                        Text(
                          pages[index]["title"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Text(
                          pages[index]["subtitle"],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.8,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) {
                  return AnimatedContainer(
                    duration:
                        const Duration(milliseconds: 300),
                    margin:
                        const EdgeInsets.symmetric(horizontal: 4),
                    width:
                        currentPage == index ? 28 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? primaryColor
                          : Colors.grey.shade300,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    currentPage == pages.length - 1
                        ? "ابدأ الآن"
                        : "التالي",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}