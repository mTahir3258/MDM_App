// Import necessary packages for Flutter UI and smooth page indicator
import 'package:caresol_slider_task/core/constants/app_colors.dart';
import 'package:caresol_slider_task/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// Main widget for the page view tasks screen
class PageViewTasks extends StatefulWidget {
  const PageViewTasks({super.key});

  @override
  State<PageViewTasks> createState() => _PageViewTasksState();
}

class _PageViewTasksState extends State<PageViewTasks> {
  // Controller for managing PageView scrolling
  final PageController _pageController = PageController();
  // Current page index
  int currentPage = 0;

  // List of image paths for the carousel
  List<String> appImages = [
    AppImages.shoes1,
    AppImages.shoes3,
    AppImages.shoes4,
    AppImages.shoes5,
  ];

  @override
  Widget build(BuildContext context) {

    final  screenHeight = MediaQuery.of(context).size.height;
    final  screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      // Set background color to black
      backgroundColor: AppColors.blackColor,
      body: Stack(
        children: [
          // PageView.builder to create a horizontal carousel of images
          PageView.builder(
            // Number of items in the carousel
            itemCount: appImages.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(),
                child: Image.asset(appImages[index], fit: BoxFit.contain,));
            },
            // Callback when page changes
            onPageChanged: (index) {
              setState(() {

                currentPage = index;
              });
            },
            // Horizontal scrolling direction
            scrollDirection: Axis.horizontal,
            // Assign the page controller
            controller: _pageController,
          ),

     
  Positioned(
  top: 20,
  left: 0,
  right: 0,
  child: LayoutBuilder(
    builder: (context, constraints) {
      // Total available width
      double totalWidth = constraints.maxWidth;

      // Dot spacing you want between dots
      double dotSpacing = 8.0;

      // Number of dots
      int count = appImages.length;

      // Total spacing between dots
      double totalSpacing = dotSpacing * (count - 1);

      // Dot width so that all dots + spacing fill screen width
      double dotWidth = (totalWidth - totalSpacing) / count;

      return Center(
        child: SmoothPageIndicator(
          controller: _pageController,
          count: count,
          effect: WormEffect(
            activeDotColor: Colors.blueGrey,
            dotColor: Colors.grey,
            dotHeight: 5.0,
            dotWidth: dotWidth,
            spacing: dotSpacing,
          ),
          onDotClicked: (index) {
            _pageController.animateToPage(
              index,
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
        ),
      );
    },
  ),
),

        ],
      ),
    );
  }
}
