import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CAllReviews extends StatelessWidget {
  const CAllReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Reviews'),
      body: ListView(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: AppSizes.DEFAULT,
        children: [
          MyText(
            text: '4.9',
            size: 38,
            weight: FontWeight.bold,
            textAlign: TextAlign.center,
            paddingBottom: 10,
          ),
          Center(
            child: RatingBarIndicator(
              rating: 4.9,
              itemBuilder: (context, index) =>
                  Icon(Icons.star, color: Colors.amber),
              itemCount: 5,
              itemSize: 24.0,
              itemPadding: EdgeInsets.symmetric(horizontal: 2.0),
              direction: Axis.horizontal,
            ),
          ),
          MyText(
            paddingTop: 10,
            text: '1.2 k Reviews',
            size: 14,
            color: kQuaternaryColor,
            textAlign: TextAlign.center,
          ),
          Container(
            margin: EdgeInsets.symmetric(vertical: 25),
            height: 0.5,
            color: kQuaternaryColor.withValues(alpha: 0.6),
          ),
          ...List.generate(10, (index) => _ReviewCard()),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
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
                height: 38,
                width: 38,
                radius: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyText(
                      text: 'Jhon Doe',
                      size: 16,
                      weight: FontWeight.w600,
                      color: kYellowColor,
                      paddingBottom: 8,
                    ),
                    Row(
                      spacing: 4,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),
                        MyText(text: '4.9', size: 12, weight: FontWeight.w500),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          MyText(
            paddingTop: 8,
            lineHeight: 1.5,
            text:
                'Lorem ipsum dolor sit amet consectetur. This product exceeded my expectations. Highly recommended!',
            size: 12,
          ),
        ],
      ),
    );
  }
}
