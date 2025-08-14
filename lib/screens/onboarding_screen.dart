// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:food_app/screens/request_screen.dart';
// import 'package:go_router/go_router.dart';

// class OnboardingScreen extends StatefulWidget {
//   static String path = "/onboarding";
//   const OnboardingScreen({super.key});

//   @override
//   State<OnboardingScreen> createState() => _OnboardingScreenState();
// }

// class _OnboardingScreenState extends State<OnboardingScreen> {
//   List<String> images = [
//     "assets/svgs/map.svg",
//     "assets/svgs/tel.svg",
//     "assets/svgs/food.svg",
//   ];
//   List<String> titles = [
//     "Nearby restaurants",
//     "Select the Favorites Menu",
//     "Good food at a cheap price",
//   ];
//   List<String> subtitles = [
//     "You don't have to go far to find a good restaurant, we have provided all the restaurants that is near you",

//     """Now eat well, don't leave the house,You can
// choose your favorite food only with
// one click""",

//     """You can eat at expensive restaurants with
// affordable price""",
//   ];

//   PageController pageController = PageController();
//   int slectedPage = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: PageView.builder(
//                 onPageChanged: (value) {
//                   setState(() {
//                     slectedPage = value;
//                   });
//                 },
//                 controller: pageController,
//                 itemCount: 3,
//                 itemBuilder: (context, index) => Column(
//                   spacing: 15,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     SizedBox(
//                       height: 280,
//                       child: SvgPicture.asset(images[index]),
//                     ),
//                     Text(
//                       titles[index],
//                       style: TextStyle(
//                         fontSize: 25,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),

//                     Text(
//                       textAlign: TextAlign.center,
//                       subtitles[index],
//                       style: TextStyle(
//                         color: Colors.blueGrey,
//                         fontWeight: FontWeight.w300,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TextButton(
//                   onPressed: () {},
//                   child: Text(
//                     "Skip",
//                     style: TextStyle(
//                       color: Colors.blueGrey,
//                       fontSize: 18,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ),

//                 Center(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     spacing: 8,
//                     children: List.generate(
//                       3,
//                       (index) => Container(
//                         width: 12,
//                         height: 12,
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: slectedPage == index
//                               ? Colors.green
//                               : Colors.grey.shade400,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 IconButton(
//                   style: IconButton.styleFrom(minimumSize: Size(62, 30)),
//                   onPressed: () {
//                     pageController.nextPage(
//                       duration: Duration(milliseconds: 350),
//                       curve: Curves.ease,
//                     );

//                     if (slectedPage == 2) {
//                       context.push(RequestScreen.path);
//                     }
//                   },
//                   icon: Icon(
//                     Icons.arrow_forward,
//                     size: 30,
//                     color: Colors.green,
//                   ),
//                 ),
//               ],
//             ),

//             SizedBox(height: 15),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:food_app/screens/request_screen.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatefulWidget {
  static String path = "/onboarding";
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController pageController;
  int selectedPage = 0;

  List<Map<String, dynamic>> onboardingItems = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    initFirebaseAndData();
  }

  Future<void> initFirebaseAndData() async {
    await Firebase.initializeApp();

    onboardingItems = await fetchOnboardingData();

    setState(() {
      isLoading = false;
    });
  }

  Future<List<Map<String, dynamic>>> fetchOnboardingData() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('onboarding')
        .get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: onboardingItems.length,
                onPageChanged: (index) {
                  setState(() {
                    selectedPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = onboardingItems[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 300,
                          width: 300,
                          child: SvgPicture.network(
                            item['imageUrl'],
                            placeholderBuilder: (context) => SizedBox(
                              height: 30,
                              width: 30,
                              child: Container(
                                width: 250,
                                height: 250,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.grey.shade200,
                                ),
                              ),
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          item['title'],
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 15),
                        Text(
                          item['subtitle'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.w300,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      context.push(RequestScreen.path);
                    },
                    child: Text(
                      "Skip",
                      style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      onboardingItems.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(horizontal: 6),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selectedPage == index
                              ? Colors.green
                              : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  ),

                  IconButton(
                    style: IconButton.styleFrom(minimumSize: Size(62, 30)),
                    onPressed: () {
                      if (selectedPage == onboardingItems.length - 1) {
                        context.push(RequestScreen.path);
                      } else {
                        pageController.nextPage(
                          duration: Duration(milliseconds: 350),
                          curve: Curves.ease,
                        );
                      }
                    },
                    icon: Icon(
                      Icons.arrow_forward,
                      size: 30,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
