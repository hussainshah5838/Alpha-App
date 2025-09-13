import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/seller/s_products/s_add_product.dart';
import 'package:alpha_complete/view/screens/seller/s_products/s_edit_product.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class SProducts extends StatelessWidget {
  const SProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => SAddProduct());
        },
        backgroundColor: kSecondaryColor,
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: NestedScrollView(
        physics: BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 150,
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
          padding: AppSizes.VERTICAL,
          physics: BouncingScrollPhysics(),
          children: [
            SizedBox(
              height: 90,
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(width: 25);
                },
                shrinkWrap: true,
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                padding: AppSizes.HORIZONTAL,
                itemBuilder: (context, index) {
                  final categories = [
                    {
                      'name': 'Men',
                      'img':
                          'https://randomuser.me/api/portraits/men/$index.jpg',
                    },
                    {
                      'name': 'Women',
                      'img':
                          'https://randomuser.me/api/portraits/women/$index.jpg',
                    },
                    {
                      'name': 'Kids',
                      'img':
                          'https://randomuser.me/api/portraits/lego/$index.jpg',
                    },
                    {
                      'name': 'Mobiles',
                      'img':
                          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=80&q=80',
                    },
                    {
                      'name': 'Bags',
                      'img':
                          'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=80&q=80',
                    },
                  ];
                  final category = categories[index];
                  return SizedBox(
                    width: 46,
                    child: Column(
                      children: [
                        CommonImageView(
                          url: category['img']!,
                          height: 46,
                          width: 46,
                          radius: 100,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 6),
                        MyText(
                          text: category['name']!,
                          size: 12,
                          weight: FontWeight.w600,
                          color: kTertiaryColor.withValues(alpha: 0.7),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            MyText(
              paddingLeft: 20,
              text: '152 Results Found',
              size: 12,
              weight: FontWeight.w600,
              color: Color(0xff606060),
              paddingBottom: 18,
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),
              padding: AppSizes.HORIZONTAL,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 18,
                crossAxisSpacing: 14,
                mainAxisExtent: 190,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final products = [
                  {
                    'title': 'Women Hand Bag',
                    'rating': '4.9',
                    'price': '\$24.00',
                    'discount': 'Most Popular',
                  },
                  {
                    'title': 'Ornare Shoes',
                    'rating': '4.9',
                    'price': '\$25.00',
                    'discount': '',
                  },
                  {
                    'title': 'Ornare Shoes',
                    'rating': '4.9',
                    'price': '\$45.00',
                    'discount': '',
                  },
                  {
                    'title': 'Women Hand Bag',
                    'rating': '4.9',
                    'price': '\$45.00',
                    'discount': '50% OFF',
                  },
                ];
                final product = products[index];
                return _ProductCard(product: product);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, String> product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xffD2D2D2).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: CommonImageView(
                    height: 104,
                    width: 104,
                    radius: 0,
                    url:
                        'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=104&q=80',
                  ),
                ),
              ),
              if (product['discount']! != '')
                Positioned(
                  top: -8,
                  left: 5,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: kYellowColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: MyText(
                      text: product['discount']!,
                      size: 8,
                      color: Colors.white,
                      weight: FontWeight.bold,
                    ),
                  ),
                ),
              Positioned(
                top: 0,
                right: -10,
                child: PopupMenuButton<String>(
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      onTap: () {
                        Get.to(() => SEditProduct());
                      },
                      value: 'edit',
                      height: 30,
                      child: Text('Edit', style: TextStyle(fontSize: 12)),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      height: 30,
                      child: Text('Delete', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                  icon: Image.asset(Assets.imagesMore, height: 16),
                  onSelected: (value) {},
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: MyText(
                text: product['title']!,
                size: 12,
                weight: FontWeight.bold,
              ),
            ),
            Icon(Icons.star, color: Colors.amber, size: 14),
            MyText(
              text: product['rating']!,
              weight: FontWeight.w600,
              paddingLeft: 4,
              size: 10,
            ),
          ],
        ),
        SizedBox(height: 6),
        MyText(
          text: product['price']!,
          color: kSecondaryColor,
          weight: FontWeight.w600,
          size: 12,
        ),
      ],
    );
  }
}
