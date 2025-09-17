// // ignore_for_file: prefer_const_constructors, annotate_overrides, use_full_hex_values_for_flutter_colors

// import 'dart:async';
// import 'package:event_management/view/onbarding/onboarding_screen.dart';
// //import 'package:event_management/view/onboardingWelcom.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:get/get.dart';

// class LogoScreen extends StatefulWidget {
//   const LogoScreen({super.key});

//   @override
//   State<LogoScreen> createState() => _LogoScreenState();
// }

// class _LogoScreenState extends State<LogoScreen> {
//   void initState() {
//     Timer(Duration(seconds: 5), () {
//       Get.off(() => OnBoardingScreen());
//       //Get.off(OnBoardingScreen());
//     });
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         backgroundColor: Color(0xffffebd3),
//         body: Stack(
//           alignment: Alignment.bottomCenter,
//           children: [
//             Image.asset(
//               'assets/image/background.png',
//               height: 4000,
//             ),

//             Center(
//               child: Column(
//                 children: [
//                   Image.asset(
//                     'assets/gif/holidays-party-unscreen.gif',
//                     scale: 2,
//                   ),
//                   Container(
//                     height: 20,
//                     child: Divider(
//                       height: 100,
//                       thickness: 3,
//                       color: Color(0xffdc4a87),
//                     ),
//                   )
//                 ],
//               ),
//             ),

//             // Center(
//             //   child: Container(
//             //       height: 600,
//             //       width: 600,
//             //       child: Image.asset('assets/image/Tarbush.png')),
//             // ),
//             // Container(
//             //   padding: EdgeInsets.only(top: 35, left: 20),
//             //   height: 750,
//             //   width: 350,
//             //   child: Animate(
//             //     effects: [FadeEffect(), ScaleEffect()],
//             //     child: Center(
//             //         child: Image.asset('assets/image/zeneh.png')
//             //             .animate()
//             //             .fade(duration: 500.ms)
//             //             .scale(delay: 500.ms)),
//             //   ),
//             // ),
//           ],
//         ));
//   }
// }

// ignore_for_file: prefer_const_constructors, annotate_overrides, use_full_hex_values_for_flutter_colors

import 'dart:async';
import 'package:event_management/view/onbarding/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogoScreen extends StatefulWidget {
  const LogoScreen({super.key});

  @override
  State<LogoScreen> createState() => _LogoScreenState();
}

class _LogoScreenState extends State<LogoScreen> {
  void initState() {
    Timer(Duration(seconds: 5), () {
      Get.off(() => OnBoardingScreen());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffebd3),
      body: Stack(
        alignment: Alignment.center, // Center the children horizontally
        children: [
          Image.asset(
            'assets/image/background.png',
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // Center the children vertically
            children: [
              Image.asset(
                'assets/gif/holidays-party-unscreen.gif',
                scale: 2,
              ),
              // SizedBox(
              //     height: 10), // Add some space between the GIF and the divider
              Divider(
                //height: 100,
                thickness: 4,
                color: Color(0xff052974),
                indent: 120,
                endIndent:120,
              ),
              Text(
                'Enjoy',
                style: TextStyle(
                    fontSize: 35,
                    color: Color(0xff052974),
                    fontFamily: 'OleoScript',
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
