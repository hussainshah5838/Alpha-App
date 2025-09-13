import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class COrderTracking extends StatefulWidget {
  const COrderTracking({super.key});

  @override
  State<COrderTracking> createState() => _COrderTrackingState();
}

class _COrderTrackingState extends State<COrderTracking> {
  @override
  Widget build(BuildContext context) {
    // Pass completion status for each timeline step
    final List<Map<String, dynamic>> timeline = [
      {
        'title': 'Order Placed',
        'desc': 'Order has been placed. Wait for confirmation',
        'completed': true,
      },
      {
        'title': 'Order Confirmed',
        'desc': 'Order was confirmed over a call',
        'completed': true,
      },
      {
        'title': 'Payment Successful',
        'desc': 'Online payment successful',
        'completed': true,
      },
      {
        'title': 'Order Dispatched',
        'desc': 'Your order is ready to move',
        'completed': true,
      },
      {
        'title': 'Order Shipped',
        'desc': 'Your order was picked up by the delivery partner',
        'completed': true,
      },
      {
        'title': 'In Transit',
        'desc': 'Your order is on its way',
        'completed': false,
      },
      {
        'title': 'Out for Delivery',
        'desc': 'Your order was picked by a delivery partner',
        'completed': false,
      },
      {
        'title': 'Delivered',
        'desc': 'Your order has been delivered to you',
        'completed': false,
      },
      {
        'title': 'Order Complete',
        'desc': 'Thank you for shopping from Alpha',
        'completed': false,
      },
    ];
    return Scaffold(
      body: NestedScrollView(
        physics: BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 140,
            automaticallyImplyLeading: false,
            backgroundColor: kGreenColor,
            elevation: 0,
            titleSpacing: 20.0,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: AppSizes.HORIZONTAL,
                    child: MyTextField(
                      marginBottom: 20,
                      hintText: 'Search',
                      suffix: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(Assets.imagesSearch, height: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesLogoWhite, height: 30)],
            ),
          ),
        ],
        body: ListView(
          shrinkWrap: true,
          padding: AppSizes.DEFAULT,
          physics: BouncingScrollPhysics(),
          children: [
            OrderTile(
              title: 'Sony Headphones',
              qty: 1,
              status: 'In Transit',
              price: '\$45.00',
              eta: 'ETA 06/08/2025 - 12:00 PM',
            ),
            MyText(
              text: 'Supplier',
              size: 14,
              weight: FontWeight.w600,
              paddingBottom: 10,
            ),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color(0xffF0EBF8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: MyText(text: 'Company Name', size: 12)),
                      MyText(
                        text: 'Timberland',
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: MyText(text: 'Email Address', size: 12)),
                      MyText(
                        text: 'info@timberland.com',
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(child: MyText(text: 'Phone Number', size: 12)),
                      MyText(
                        text: '+1 (000) 000 0000',
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  MyButton(
                    buttonText: 'Send Message',
                    onTap: () {},
                    textSize: 14,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              padding: AppSizes.ZERO,
              itemCount: timeline.length,
              itemBuilder: (context, index) {
                final step = timeline[index];
                final isLast = index == timeline.length - 1;
                return _TimelineTile(
                  title: step['title']!,
                  desc: step['desc']!,
                  isFirst: index == 0,
                  isLast: isLast,
                  isCompleted: step['completed']!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class OrderTile extends StatelessWidget {
  final String title;
  final int qty;
  final String status;
  final String price;
  final String eta;

  const OrderTile({
    required this.title,
    required this.qty,
    required this.status,
    required this.price,
    required this.eta,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kOffWhiteColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonImageView(height: 52, width: 52, radius: 4, url: dummyImg),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MyText(
                  text: title,
                  size: 14,
                  weight: FontWeight.w600,
                  paddingBottom: 6,
                ),
                Row(
                  children: [
                    MyText(
                      text: price,
                      size: 10,
                      color: kPinkColor,
                      weight: FontWeight.w600,
                      paddingRight: 6,
                    ),
                    MyText(text: eta, size: 10, color: kQuaternaryColor),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: kPinkColor, width: 1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: MyText(
                        text: status,
                        size: 10,
                        color: kPinkColor,
                        weight: FontWeight.w600,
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

class _TimelineTile extends StatelessWidget {
  final String title;
  final String desc;
  final bool isFirst;
  final bool isLast;
  final bool isCompleted;

  const _TimelineTile({
    required this.title,
    required this.desc,
    required this.isFirst,
    required this.isLast,
    required this.isCompleted,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color dotColor = isCompleted ? kPinkColor : kQuaternaryColor;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              if (!isFirst)
                Image.asset(
                  Assets.imagesVerticalBorder,
                  height: 20,
                  color: dotColor,
                )
              else
                SizedBox(height: 22),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: dotColor, width: 1),
                ),
                child: Center(
                  child: Container(
                    margin: EdgeInsets.all(3),
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Image.asset(
                  Assets.imagesVerticalBorder,
                  height: 20,
                  color: dotColor,
                ),
            ],
          ),
          SizedBox(width: 10),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: kWhiteColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: kTertiaryColor.withOpacity(0.16),
                    blurRadius: 20,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              padding: EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MyText(text: title, size: 12, weight: FontWeight.w600),
                  SizedBox(height: 6),
                  MyText(text: desc, size: 10, color: kQuaternaryColor),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
