import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/customer/c_chat/c_chat_screen.dart';
import 'package:alpha_complete/view/screens/customer/c_products/c_all_reviews.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Sony Headphones'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.VERTICAL,
        physics: BouncingScrollPhysics(),
        children: [
          // Product Image
          Padding(
            padding: AppSizes.HORIZONTAL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    CommonImageView(
                      url:
                          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',

                      fit: BoxFit.cover,
                      height: 180,
                      width: 140,
                      radius: 10,
                    ),
                    Expanded(
                      child: GridView.builder(
                        shrinkWrap: true,
                        padding: AppSizes.ZERO,
                        physics: BouncingScrollPhysics(),
                        itemCount: 4,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 1,
                          mainAxisExtent: 85,
                        ),
                        itemBuilder: (context, index) {
                          return CommonImageView(
                            url:
                                'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',

                            fit: BoxFit.cover,
                            height: 85,
                            radius: 10,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Product Name
                Row(
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'Sony Headphones',
                        size: 22,
                        weight: FontWeight.bold,
                      ),
                    ),
                    MyText(
                      text: '\$45.00  ',
                      size: 14,
                      weight: FontWeight.bold,
                      color: kPinkColor,
                    ),
                    MyText(
                      text: '\$55.00',
                      size: 12,
                      color: kGreyColor,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Price Row
                Row(
                  children: [
                    RatingBarIndicator(
                      rating: 4.9,
                      itemBuilder: (context, index) =>
                          Icon(Icons.star, color: Colors.amber),
                      itemCount: 5,
                      itemSize: 20.0,
                      direction: Axis.horizontal,
                    ),
                    const SizedBox(width: 8),
                    MyText(
                      text: '4.9  |  1.2k reviews',
                      color: kTertiaryColor,
                      size: 12,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Add to cart button
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: MyButton(
                        height: 42,
                        textSize: 14,
                        buttonText: 'Add to cart',
                        bgColor: kSecondaryColor,
                        onTap: () {},
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => CChatScreen());
                      },
                      child: Container(
                        height: 42,
                        width: 42,
                        decoration: BoxDecoration(
                          border: Border.all(color: kBorderColor, width: 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Image.asset(
                            Assets.imagesSendMessage,
                            height: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Description
                MyText(
                  text:
                      'Lorem ipsum dolor sit amet consectetur. Aliquam arcu donec eget eget. Egestas fringilla ultricies id ut nulla. Purus libero ultrices id mollis consequat.',
                  size: 14,
                  lineHeight: 1.5,
                ),
                const SizedBox(height: 30),
                // Seller Section
                MyText(text: 'Seller', weight: FontWeight.w600, size: 16),
                const SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Color(0xffFBB516).withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1.0, color: Color(0xffFBB516)),
                  ),
                  child: Row(
                    children: [
                      CommonImageView(
                        url: 'https://randomuser.me/api/portraits/men/1.jpg',
                        height: 32,
                        width: 32,
                        radius: 100,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MyText(
                              text: 'Jhon Doe',
                              weight: FontWeight.w600,
                              color: kYellowColor,
                              paddingBottom: 4,
                            ),
                            MyText(
                              text: 'lorem ipsum',
                              color: kQuaternaryColor,
                              size: 12,
                            ),
                          ],
                        ),
                      ),
                      Image.asset(Assets.imagesLocation, height: 14),
                      MyText(text: 'London, England', size: 12, paddingLeft: 6),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Reviews Section
          Padding(
            padding: AppSizes.HORIZONTAL,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(text: 'Reviews', weight: FontWeight.w600, size: 16),
                MyText(
                  onTap: () {
                    Get.to(() => CAllReviews());
                  },
                  text: 'View All',
                  size: 14,
                  weight: FontWeight.w500,
                  color: kYellowColor,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 110,
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(width: 10);
              },
              padding: AppSizes.HORIZONTAL,
              physics: BouncingScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) => _ReviewCard(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: Get.height,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1.0, color: kBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CommonImageView(
                url: 'https://randomuser.me/api/portraits/men/1.jpg',
                height: 32,
                width: 32,
                radius: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyText(
                      text: 'Jhon Doe',
                      weight: FontWeight.w600,
                      color: kYellowColor,
                      paddingBottom: 4,
                    ),
                    MyText(
                      text: 'lorem ipsum',
                      color: kQuaternaryColor,
                      size: 12,
                    ),
                  ],
                ),
              ),
            ],
          ),
          MyText(
            paddingTop: 8,
            lineHeight: 1.5,
            text: 'Lorem ipsum dolor sit amet consectetur....',
            size: 12,
          ),
        ],
      ),
    );
  }
}
