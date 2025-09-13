import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/screens/customer/c_cart/c_add_card.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/custom_check_box_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CCheckout extends StatelessWidget {
  const CCheckout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Checkout'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: AppSizes.DEFAULT,
              physics: BouncingScrollPhysics(),
              children: [
                ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(height: 12);
                  },
                  shrinkWrap: true,
                  padding: AppSizes.ZERO,
                  physics: BouncingScrollPhysics(),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        CommonImageView(
                          height: 60,
                          width: 60,
                          radius: 4,
                          url: dummyImg,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              MyText(
                                text: 'Sony Headphones',
                                size: 14,
                                paddingBottom: 6,
                                weight: FontWeight.w600,
                              ),
                              MyText(
                                text: 'Ordered by Mike',
                                size: 12,
                                color: kQuaternaryColor,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            MyText(
                              text: '\$45.00',
                              size: 14,
                              color: kPinkColor,
                              weight: FontWeight.w700,
                            ),
                            SizedBox(height: 8),
                            Container(
                              width: 70,
                              height: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                  color: kBorderColor,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // handle minus tap
                                    },
                                    child: Container(
                                      height: 18,
                                      width: 18,
                                      decoration: BoxDecoration(
                                        color: Color(0xffF5F5F5),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(4),
                                          bottomLeft: Radius.circular(4),
                                        ),
                                      ),
                                      child: Image.asset(
                                        Assets.imagesMinus,
                                        height: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: MyText(
                                      text: '1',
                                      size: 12,
                                      textAlign: TextAlign.center,
                                      weight: FontWeight.w700,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // handle minus tap
                                    },
                                    child: Container(
                                      height: 18,
                                      width: 18,
                                      decoration: BoxDecoration(
                                        color: Color(0xffF5F5F5),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(4),
                                          bottomLeft: Radius.circular(4),
                                        ),
                                      ),
                                      child: Image.asset(
                                        Assets.imagesPlus,
                                        height: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 24),
                MyText(
                  paddingBottom: 10,
                  text: 'Payment Method',
                  size: 14,
                  weight: FontWeight.w600,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  padding: AppSizes.ZERO,
                  physics: BouncingScrollPhysics(),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final List<Map<String, dynamic>> _items = [
                      {
                        'icon': Assets.imagesMaster,
                        'title': 'Mastercard xxx 3301',
                      },

                      {'icon': Assets.imagesPaypal, 'title': 'PayPal'},
                      {'icon': Assets.imagesStripe, 'title': 'Stripe'},
                    ];
                    return Container(
                      height: 52,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                        color: kWhiteColor,
                      ),
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        children: [
                          CustomCheckBox(
                            isRadio: true,
                            isActive: index == 1,
                            onTap: () {},
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Image.asset(_items[index]['icon'], height: 24),
                                Expanded(
                                  child: MyText(
                                    paddingLeft: 10,
                                    text: _items[index]['title'],
                                    size: 14,
                                    weight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Container(
            color: kOffWhiteColor,
            padding: AppSizes.DEFAULT,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MyText(
                            text: 'Total Amount',
                            size: 12,
                            paddingBottom: 8,
                            color: kQuaternaryColor,
                          ),
                          MyText(
                            text: '\$100.00',
                            size: 22,
                            color: kSecondaryColor,
                            weight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 100,
                      child: MyButton(
                        buttonText: 'Pay out',
                        onTap: () {
                          Get.to(() => CAddCard());
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
