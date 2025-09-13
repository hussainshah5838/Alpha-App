import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/screens/customer/c_cart/c_checkout.dart';
import 'package:alpha_complete/view/screens/customer/c_cart/c_order_tracking.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_check_box_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CCart extends StatefulWidget {
  const CCart({super.key});

  @override
  State<CCart> createState() => _CCartState();
}

class _CCartState extends State<CCart> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging || _tabController.index != _tabIndex) {
        setState(() {
          _tabIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        physics: BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 180,
            automaticallyImplyLeading: false,
            backgroundColor: kSecondaryColor,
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
                      marginBottom: 60,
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
            bottom: PreferredSize(
              preferredSize: Size.fromHeight(48),
              child: SizedBox(
                height: 48,
                child: TabBar(
                  padding: EdgeInsets.zero,
                  controller: _tabController,
                  labelColor: kWhiteColor,
                  indicatorWeight: 3,
                  automaticIndicatorColorAdjustment: false,
                  // isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorColor: kWhiteColor,
                  labelStyle: TextStyle(
                    fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  labelPadding: EdgeInsets.zero,
                  indicatorPadding: EdgeInsets.zero,
                  tabs: const [
                    Tab(text: 'Cart'),
                    Tab(text: 'Orders'),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [_Cart(), _Orders()],
        ),
      ),
    );
  }
}

class _Cart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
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
                      CustomCheckBox(isActive: false, onTap: () {}),
                      SizedBox(width: 8),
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
                              border: Border.all(color: kBorderColor, width: 1),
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

              Container(
                margin: EdgeInsets.symmetric(vertical: 25),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kOffWhiteColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: MyText(
                            text: 'Total Bill',
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                        ),
                        MyText(text: '\$100.00', size: 14, color: kGreyColor),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: MyText(
                            text: 'Tax & Delivery Charges',
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                        ),
                        MyText(text: '\$0.00', size: 14, color: kGreyColor),
                      ],
                    ),
                    Divider(height: 24, thickness: 1, color: kBorderColor),
                    Row(
                      children: [
                        Expanded(
                          child: MyText(
                            text: 'Total Amount',
                            size: 16,
                            weight: FontWeight.bold,
                          ),
                        ),
                        MyText(
                          text: '\$100.00',
                          size: 16,
                          weight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ],
                ),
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
                      buttonText: 'Check out',
                      onTap: () {
                        Get.to(() => CCheckout());
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Orders extends StatelessWidget {
  const _Orders();

  @override
  Widget build(BuildContext context) {
    final orders = [
      {
        'title': 'Sony Headphones',
        'qty': 1,
        'status': 'Track',
        'price': '\$45.00',
        'eta': 'ETA 06/08/2025 - 12:00 PM',
      },
      {
        'title': 'Sony Headphones',
        'qty': 1,
        'status': 'Track',
        'price': '\$45.00',
        'eta': 'ETA 06/08/2025 - 12:00 PM',
      },
      {
        'title': 'Sony Headphones',
        'qty': 1,
        'status': 'Recieved',
        'price': '\$45.00',
        'eta': '06/08/2025 - 12:00 PM',
      },
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      padding: AppSizes.DEFAULT,
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return OrderTile(
          title: order['title'] as String,
          qty: order['qty'] as int,
          status: order['status'] as String,
          price: order['price'] as String,
          eta: order['eta'] as String,
        );
      },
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
    return GestureDetector(
      onTap: () {
        Get.to(() => COrderTracking());
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kOffWhiteColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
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
                ],
              ),
            ),
            MyText(
              text: status,
              size: 12,
              color: kSecondaryColor,
              weight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
