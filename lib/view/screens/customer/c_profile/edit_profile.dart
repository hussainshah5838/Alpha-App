import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/widget/custom_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: "Edit Profile"),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: AppSizes.DEFAULT,
              physics: BouncingScrollPhysics(),
              children: [
                _Heading(title: "Avatar", color: kGreenColor),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: kWhiteColor,
                    border: Border.all(width: 1.0, color: kBorderColor),
                  ),
                  child: Row(
                    children: [
                      CommonImageView(
                        height: 54,
                        width: 54,
                        radius: 100.0,
                        url: dummyImg,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                MyText(
                                  text: "Browse",
                                  size: 16,
                                  color: kSecondaryColor,
                                  weight: FontWeight.bold,
                                ),
                                MyText(text: " your profile picture"),
                              ],
                            ),
                            MyText(
                              paddingTop: 8,
                              text: "JPEGs or PNGs only",
                              size: 14,
                              color: kGreyColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                _Heading(title: "Personal Information", color: kPinkColor),
                SizedBox(height: 16),
                MyTextField(labelText: "Name", hintText: 'Kevin Backer'),
                MyTextField(
                  labelText: "Email Address",
                  hintText: 'kevinbacker34@gmail.com',
                ),
                MyTextField(labelText: "Phone", hintText: '+1 234 567 8901'),
                MyTextField(
                  labelText: "Password",
                  hintText: '****************',
                  suffix: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.imagesVisibility, height: 20),
                    ],
                  ),
                ),
                CustomDropDown(
                  hint: 'Select Country',
                  items: ['USA', 'Canada', 'UK'],
                  selectedValue: 'USA',
                  onChanged: (value) {},
                ),
              ],
            ),
          ),
          Padding(
            padding: AppSizes.DEFAULT,
            child: MyButton(buttonText: "Done", onTap: () {}),
          ),
        ],
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.color});
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            height: 24,
            width: 16,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          MyText(
            paddingLeft: 10,
            text: title,
            size: 16,
            weight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
