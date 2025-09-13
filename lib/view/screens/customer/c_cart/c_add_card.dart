import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/customer/c_cart/order_placed.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/custom_drop_down_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CAddCard extends StatelessWidget {
  const CAddCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Add Card'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          CustomDropDown(
            hint: 'Bank of America',
            items: ['Bank of America', 'Chase Bank', 'Wells Fargo', 'Citibank'],
            selectedValue: 'Bank of America',
            onChanged: (value) {},
          ),
          MyTextField(hintText: 'Name of holder'),
          MyTextField(hintText: 'Card Number'),
          Row(
            children: [
              Expanded(child: MyTextField(hintText: 'Exp. Date')),
              SizedBox(width: 12),
              Expanded(child: MyTextField(hintText: 'CVV')),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: MyButton(
            buttonText: 'Confirm',
            onTap: () {
              Get.to(() => COrderPlaced());
            },
          ),
        ),
      ),
    );
  }
}
