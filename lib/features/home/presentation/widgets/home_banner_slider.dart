import 'package:flutter/material.dart';

class HomeBannerSlider extends StatefulWidget {
  const HomeBannerSlider({super.key});

  @override
  State<HomeBannerSlider> createState() => _HomeBannerSliderState();
}

class _HomeBannerSliderState extends State<HomeBannerSlider> {
  
  final PageController _pageController = PageController();
  int _currentPage = 0;

  
  final List<Map<String, String>> bannerData = [
    {
      "title": "Looking for\nSpecialist Doctors?",
      "subtitle": "Schedule an appointment with\nour top doctors.",
    },
    {
      "title": "بحاجة دكتور ؟\nعناية طبيب?",
      "subtitle": "الآن اتصل علينا\nأينما كنت.",
    },
    {
      "title": "لو حاسس حالك مرضان\nوبدك نصائح",
      "subtitle": "هنا الحل يا مريض\nمتوفرون دائما.",
    },
    {
      "title": "لو حاسس حالك مرضان\nوبدك نصائح",
      "subtitle": "هنا الحل يا مريض\nمتوفرون دائما.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        
        SizedBox(
          height: 165,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemCount: bannerData.length,
            itemBuilder: (context, index) => _buildBannerItem(index),
          ),
        ),

        
      ],
    );
  }

  
  Widget _buildBannerItem(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 4,
      ), 
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF4FA99F),
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/images/Image2111.png"),
          alignment: Alignment.centerRight,
        ),
      ),
      padding: const EdgeInsets.only(top: 11, left: 11, bottom: 5, right: 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            bannerData[index]["title"]!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            bannerData[index]["subtitle"]!,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(
              bannerData.length,
              (index) => _buildDot(index: index),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildDot({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 8),
      height: 7,
      width: _currentPage == index ? 30 : 8, 
      decoration: BoxDecoration(
        color: _currentPage == index
            ? const Color.fromARGB(255, 255, 255, 255)
            : const Color(0xFFD8D8D8),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
