import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/seller/create_store/upload_id.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';

class CreateStore extends StatefulWidget {
  const CreateStore({super.key});

  @override
  State<CreateStore> createState() => _CreateStoreState();
}

class _CreateStoreState extends State<CreateStore> {
  final List<String> storeImages = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ownerController = TextEditingController();
  final TextEditingController countryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: logoAppBar(bgColor: kSecondaryColor),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 28,
                color: kTertiaryColor,
                fontWeight: FontWeight.bold,
                fontFamily: AppFonts.PLUS_JAKARTA_SANS,
              ),
              children: [
                TextSpan(text: 'Create '),
                TextSpan(
                  text: 'Store!',
                  style: TextStyle(color: kSecondaryColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          Center(
            child: Stack(
              children: [
                Image.asset(Assets.imagesAddImage, height: 85),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset(Assets.imagesCam, height: 24),
                ),
              ],
            ),
          ),
          MyText(
            paddingTop: 14,
            textAlign: TextAlign.center,
            text: 'You can add Multiple pictures',
            size: 12,
            weight: FontWeight.w500,
            color: kQuaternaryColor,
            paddingBottom: 25,
          ),
          MyTextField(hintText: 'Store Name', controller: nameController),
          MyTextField(hintText: 'Store Website', controller: websiteController),
          MyTextField(hintText: 'Store Address', controller: addressController),
          MyTextField(hintText: 'Phone Number', controller: phoneController),
          MyTextField(
            hintText: 'Store Owner Name',
            controller: ownerController,
          ),
          MyTextField(hintText: 'Country', controller: countryController),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: 'Next',
          onTap: () {
            Get.to(() => UploadID());
          },
        ),
      ),
    );
  }
}
