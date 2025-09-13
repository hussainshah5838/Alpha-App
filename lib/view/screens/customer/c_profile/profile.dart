import 'package:alpha_complete/view/screens/customer/c_profile/c_faq.dart';
import 'package:alpha_complete/view/screens/customer/c_profile/c_payment_methods.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/screens/customer/c_profile/edit_profile.dart';
import 'package:alpha_complete/view/screens/customer/c_profile/privacy_policy.dart';
import 'package:alpha_complete/view/screens/customer/c_profile/terms.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';

class CProfile extends StatelessWidget {
  const CProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kSecondaryColor,
        elevation: 0,
        centerTitle: false,
        title: Image.asset(Assets.imagesLogoWhite, height: 30),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.HORIZONTAL,
        physics: BouncingScrollPhysics(),
        children: [
          Container(
            padding: EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: kWhiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset(Assets.imagesProfileBg, height: 118),
                      CommonImageView(
                        height: 86,
                        width: 86,
                        radius: 100.0,
                        url: dummyImg,
                      ),
                    ],
                  ),
                ),
                MyText(
                  paddingTop: 8,
                  size: 18,
                  textAlign: TextAlign.center,
                  weight: FontWeight.w600,
                  text: 'Amelia Jacob',
                ),
                MyText(
                  paddingTop: 6,
                  size: 14,
                  textAlign: TextAlign.center,
                  weight: FontWeight.w500,
                  color: kGreyColor,
                  text: 'Ameliajacob@gmail.com',
                  paddingBottom: 20,
                ),
                MyButton(
                  buttonText: '',
                  onTap: () {
                    Get.to(() => EditProfile());
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.imagesEdit, height: 18),
                      MyText(
                        paddingLeft: 4,
                        paddingRight: 4,
                        text: "Edit Profile",
                        size: 14,
                        weight: FontWeight.w600,
                        color: kWhiteColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: kWhiteColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ProfileTile(
                  icon: Assets.imagesCd, // Credit & Debit Cards
                  title: "Credit & Debit Cards",
                  onTap: () {
                    Get.to(() => CPaymentMethods());
                  },
                ),
                _Divider(),
                _ProfileTile(
                  icon: Assets.imagesPp, // Privacy Policy
                  title: "Privacy Policy",
                  onTap: () {
                    Get.to(() => PrivacyPolicy());
                  },
                ),
                _Divider(),
                _ProfileTile(
                  icon: Assets.imagesFa, // FAQs
                  title: "FAQs",
                  onTap: () {
                    Get.to(() => CFAQ());
                  },
                ),
                _Divider(),
                _ProfileTile(
                  icon: Assets.imagesTc, // Terms & Conditions
                  title: "Terms & Conditions",
                  onTap: () {
                    Get.to(() => Terms());
                  },
                ),
                _Divider(),
                _ProfileTile(
                  icon: Assets.imagesLo, // Logout
                  title: "Logout",
                  onTap: () {},
                  showArrow: false,
                ),
              ],
            ),
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      color: kBorderColor,
      margin: EdgeInsets.fromLTRB(40, 12, 0, 12),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.showArrow = true,
  });
  final String icon;
  final String title;
  final VoidCallback onTap;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Image.asset(icon, height: 30, width: 30),
          Expanded(child: MyText(paddingLeft: 16, text: title, size: 14)),
          if (showArrow) Image.asset(Assets.imagesArrowNext, height: 12),
        ],
      ),
    );
  }
}
