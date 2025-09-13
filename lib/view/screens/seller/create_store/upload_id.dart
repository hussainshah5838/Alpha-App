import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/bottom_nav_bar/seller_nav_bar.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class UploadID extends StatefulWidget {
  const UploadID({super.key});

  @override
  State<UploadID> createState() => _UploadIDState();
}

class _UploadIDState extends State<UploadID> {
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
          UploadDocumentWidget(
            title: 'Upload Front ID',
            onUpload: () {
              // Handle front ID upload
            },
          ),
          UploadDocumentWidget(
            title: 'Upload Back ID',
            onUpload: () {
              // Handle back ID upload
            },
          ),
          UploadDocumentWidget(
            title: 'Upload Front Legal Doc',
            onUpload: () {
              // Handle front legal document upload
            },
          ),
          UploadDocumentWidget(
            title: 'Upload Back Legal Doc',
            onUpload: () {
              // Handle back legal document upload
            },
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: 'Create Store',
          onTap: () {
            Get.to(() => SellerNavBar());
          },
        ),
      ),
    );
  }
}

class UploadDocumentWidget extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final VoidCallback onUpload;

  const UploadDocumentWidget({
    required this.title,
    required this.onUpload,
    this.imageUrl,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MyText(
          text: title,
          size: 12,
          weight: FontWeight.w600,
          paddingBottom: 6,
        ),
        GestureDetector(
          onTap: onUpload,
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey),
            ),
            child: imageUrl == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.imagesImage,
                        height: 32,
                        color: kSecondaryColor,
                      ),
                      MyText(
                        paddingTop: 12,
                        text: 'Tap to upload JPG or PNG (Max: 5MB)',
                        size: 12,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w500,
                        color: kQuaternaryColor,
                      ),
                    ],
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: 120,
                    ),
                  ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
