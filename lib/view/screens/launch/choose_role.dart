import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/view/screens/auth/signup/signup.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChooseRole extends StatelessWidget {
  const ChooseRole({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        padding: AppSizes.DEFAULT,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.imagesChooseRole),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Spacer(),

            RichText(
              text: TextSpan(
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                ),
                children: [
                  TextSpan(
                    text: 'Lorem ipsum dolor sit ',
                    style: TextStyle(color: kWhiteColor),
                  ),
                  TextSpan(
                    text: 'amet consectetur.',
                    style: TextStyle(color: kYellowColor),
                  ),
                ],
              ),
            ),
            MyText(
              paddingTop: 8,
              text:
                  'Lorem ipsum dolor sit amet consectetur. Interdum morbi elit purus mauris ipsum tortor amet quisque.',
              size: 13,
              lineHeight: 1.5,
              color: kWhiteColor,
              paddingBottom: 30,
            ),
            MyButton(
              buttonText: 'Customer',
              onTap: () {
                userController.chooseUserType(UserType.customer);
                Get.to(() => Signup());
              },
            ),
            SizedBox(height: 12),
            MyBorderButton(
              buttonText: 'Seller',
              onTap: () {
                userController.chooseUserType(UserType.seller);
                Get.to(() => Signup());
              },
            ),
          ],
        ),
      ),
    );
  }
}
