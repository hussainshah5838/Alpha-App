import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/launch/choose_role.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        padding: AppSizes.DEFAULT,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesGetStarted),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 30),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 38,
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                ),
                children: [
                  TextSpan(
                    text: 'Lorem\n',
                    style: TextStyle(color: kTertiaryColor),
                  ),
                  TextSpan(
                    text: 'ipsum dolor\n',
                    style: TextStyle(color: kSecondaryColor),
                  ),
                  TextSpan(
                    text: 'sit amet ',
                    style: TextStyle(color: kPinkColor),
                  ),
                  TextSpan(
                    text: 'consectet\n',
                    style: TextStyle(color: kYellowColor),
                  ),
                  TextSpan(
                    text: 'ur Risus\n',
                    style: TextStyle(color: kGreenColor),
                  ),

                  TextSpan(
                    text: 'elementum.',
                    style: TextStyle(color: kTertiaryColor),
                  ),
                ],
              ),
            ),
            Spacer(),
            MyButton(
              buttonText: 'Get Started',
              onTap: () {
                Get.to(() => ChooseRole());
              },
            ),
          ],
        ),
      ),
    );
  }
}
