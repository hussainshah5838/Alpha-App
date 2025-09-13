import 'package:alpha_complete/constants/app_colors.dart';
// ...existing code...
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
// ...existing code...
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/custom_drop_down_widget.dart';
import 'package:flutter/material.dart';
// ...existing code...
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';

class SEditProduct extends StatefulWidget {
  const SEditProduct({super.key});

  @override
  State<SEditProduct> createState() => _SEditProductState();
}

class _SEditProductState extends State<SEditProduct> {
  final List<String> storeImages = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(bgColor: kSecondaryColor, title: 'Edit Product'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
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
          MyTextField(
            outerLabel: 'Product Name',
            hintText: 'Women Luxury Shoes',
          ),
          MyTextField(outerLabel: 'Category', hintText: 'Women’s Fashion'),
          MyTextField(
            outerLabel: 'Description',
            hintText:
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
            maxLines: 3,
          ),
          MyTextField(outerLabel: 'Price', hintText: '\$42.00'),
          CustomDropDown(
            labelText: 'Size',
            hint: 'Select Size',
            items: ['Select Size', 'Small', 'Medium', 'Large', 'Extra Large'],
            selectedValue: 'Select Size',
            onChanged: (v) {},
          ),
          MyTextField(outerLabel: 'Quantity', hintText: '1'),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: 'Save Changes',
          onTap: () {
          },
        ),
      ),
    );
  }
}

