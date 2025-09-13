import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/bottom_nav_bar/customer_nav_bar.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';

class COrderPlaced extends StatelessWidget {
  const COrderPlaced({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: simpleAppBar(title: '', bgColor: kPrimaryColor),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.HORIZONTAL,
        physics: BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 80),
          Image.asset(Assets.imagesSuccess, height: 118),
          const SizedBox(height: 24),
          MyText(
            text: 'Your order is\nsuccessfully placed!',
            size: 20,
            weight: FontWeight.bold,
            textAlign: TextAlign.center,
            paddingBottom: 8,
          ),
          MyText(
            text: 'Your order will be delivered in next 4-5 business days',
            size: 12,
            color: kQuaternaryColor,
            textAlign: TextAlign.center,
            paddingBottom: 35,
          ),
          _orderDetailRow('Order Number', 'H1kb-67543L-YTD'),
          _orderDetailRow('Order Date', '16/07/2025'),
          _orderDetailRow('Expected Delivery Date', '20/07/2025'),
          const Divider(height: 10, color: kBorderColor),
          _orderDetailRow('Billing Amount', '\$100.00'),
          _orderDetailRow('Delivery Charges', '\$0.00'),
          _orderDetailRow('Tax', '\$0.00'),
          const Divider(height: 10, color: kBorderColor),
          _orderDetailRow('Total Amount', '\$100.00', isBold: true),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: MyButton(
            buttonText: 'Done',
            onTap: () {
              Get.offAll(() => CustomerNavBar());
            },
          ),
        ),
      ),
    );
  }

  Widget _orderDetailRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        children: [
          Expanded(
            child: MyText(text: label, size: 14, color: kQuaternaryColor),
          ),
          MyText(
            text: value,
            size: 14,
            weight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
