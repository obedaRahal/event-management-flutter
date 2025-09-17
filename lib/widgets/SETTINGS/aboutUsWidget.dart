// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class AboutUsWidget extends StatelessWidget {
  const AboutUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Back Arrow and Title
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.grey.shade500,
                    size: 20,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const Spacer(),
                 Text(
                  '      About Us'.tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff4a4b5e),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
            //const SizedBox(height: 16),

            Divider(),
            const SizedBox(height: 10),
            // App Icon and Info Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                //padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Color(0xFFEFEFEF),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Row(
                  children: [
                    // App Icon
                    ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          'assets/icon/enjoy.png',
                          height: 120,
                        )),
                    const SizedBox(width: 16),
              
                    // App Info
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Enjoy',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFA56B47),
                          ),
                        ),
                        Text(
                          'for Android & IOS',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          'V 1.0.0',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            // Contact Info Container
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Color(0xFFEFEFEF),
                  borderRadius: BorderRadius.circular(16.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Email
                    Row(
                      children: const [
                        Icon(Icons.mark_email_unread, color: Color(0xFF4a4b5e),size: 25,),
                        SizedBox(width: 8),
                        Text(
                          'Enjoy@gmail.com',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 22,
                            color: Color(0xFF4a4b5e),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
              
                    // Phone Number
                    Row(
                      children: const [
                        Icon(Icons.phone, color: Color(0xFF4a4b5e),size: 25,),
                        SizedBox(width: 8),
                        Text(
                          '+963 997 561 410',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 22,
                            color: Color(0xFF4a4b5e),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
              
                    // Landline Number
                    Row(
                      children: const [
                        FaIcon(FontAwesomeIcons.tty,color: Color(0xFF4a4b5e),size: 25,) ,
                        //Icon(Icons.phone_in_talk, color: Color(0xFF4a4b5e)),
                        SizedBox(width: 8),
                        Text(
                          '011-9924',
                          style: TextStyle(
                            fontFamily: 'OleoScript',
                            fontSize: 22,
                            color: Color(0xFF4a4b5e),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
              
                    // Address
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: Color(0xFF4a4b5e),size: 25,),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Head office: Damascus-Mazzeh',
                            style: TextStyle(
                              fontFamily: 'OleoScript',
                              fontSize: 22,
                              color: Color(0xFF4a4b5e),
                            ),
                          ),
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
    );
  }
}
