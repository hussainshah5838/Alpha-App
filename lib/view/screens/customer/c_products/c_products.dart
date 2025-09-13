import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/customer/c_products/c_product_details.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CProducts extends StatefulWidget {
  const CProducts({super.key});

  @override
  State<CProducts> createState() => _CProductsState();
}

class _CProductsState extends State<CProducts> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        physics: BouncingScrollPhysics(),
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 140,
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
                    padding: AppSizes.DEFAULT,
                    child: MyTextField(
                      marginBottom: 0,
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
            // TabBar removed
          ),
        ],
        body: _ProductsTab(),
      ),
    );
  }
}

class _ProductsTab extends StatefulWidget {
  @override
  State<_ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<_ProductsTab> {
  int selectedCategory = 0;
  int selectedToggle = 0;

  static const List<String> categoryLabels = [
    'Electronics',
    'Medical',
    'Food',
    'Clothes',
  ];
  static const List<String> categoryImages = [
    Assets.imagesElectronics,
    Assets.imagesMedical,
    Assets.imagesFood,
    Assets.imagesClothes,
  ];

  static const Map<String, List<String>> categoryToggleLabels = {
    'Electronics': [
      'For you',
      'Phones',
      'Laptops',
      'Tablets',
      'Headphones',
      'Gaming',
      'Smart Home',
      'Wearables',
      'TVs',
    ],
    'Medical': [
      'For you',
      'Devices',
      'Monitors',
      'Masks',
      'Mobility',
      'Diagnostics',
      'Thermometers',
      'Best Sellers',
    ],
    'Food': [
      'For you',
      'Fruits',
      'Bakery',
      'Dairy',
      'Snacks',
      'Beverages',
      'Vegan',
      'New Arrivals',
    ],
    'Clothes': [
      'For you',
      'Jeans',
      'Shirts',
      'Jackets',
      'Shoes',
      'T-shirts',
      'Dresses',
      'Accessories',
    ],
  };

  static const Map<String, Map<String, List<Map<String, String>>>>
  productsByCategoryAndToggle = {
    'Electronics': {
      'For you': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Samsung Galaxy Tab',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Dell XPS 13',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Canon EOS M50',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Bose SoundLink',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'GoPro Hero 10',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Fitbit Versa 3',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Nintendo Switch',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Logitech MX Master 3',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'DJI Mavic Air 2',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple Watch Series 7',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Google Pixel 6',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'HP Spectre x360',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Sony PlayStation 5',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Xbox Series X',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Kindle Paperwhite',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Roku Streaming Stick',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple AirPods Pro',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Samsung QLED TV',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Custom electronics': [
        {
          'name': 'Custom Gaming PC',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Smart Home Hub',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': '3D Printer',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'VR Headset',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Custom Drone',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Featured': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Samsung Galaxy Tab',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'DJI Mavic Air 2',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Deals': [
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Samsung QLED TV',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple AirPods Pro',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Top Rated': [
        {
          'name': 'Sony PlayStation 5',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Xbox Series X',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Best Sellers': [
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'New Arrivals': [
        {
          'name': 'Google Pixel 6',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple Watch Series 7',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Discounts': [
        {
          'name': 'Bose SoundLink',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Roku Streaming Stick',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
    'Medical': {
      'For you': [
        {
          'name': 'Stethoscope',
          'image':
              'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Thermometer',
          'image':
              'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Blood Pressure Monitor',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Surgical Mask',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Glucose Meter',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Pulse Oximeter',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Wheelchair',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Hearing Aid',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Defibrillator',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Sphygmomanometer',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Custom electronics': [
        {
          'name': 'Portable ECG',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Digital Otoscope',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Smart Inhaler',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Featured': [
        {
          'name': 'Stethoscope',
          'image':
              'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Thermometer',
          'image':
              'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Deals': [
        {
          'name': 'Blood Pressure Monitor',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Surgical Mask',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Top Rated': [
        {
          'name': 'Pulse Oximeter',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Defibrillator',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Best Sellers': [
        {
          'name': 'Stethoscope',
          'image':
              'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Thermometer',
          'image':
              'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'New Arrivals': [
        {
          'name': 'Smart Inhaler',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Digital Otoscope',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Discounts': [
        {
          'name': 'Wheelchair',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Hearing Aid',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
    'Food': {
      'For you': [
        {
          'name': 'Organic Apples',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Fresh Bread',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Cheese Platter',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Banana Smoothie',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Greek Yogurt',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Granola Bars',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Avocado Toast',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Salmon Sushi',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Chicken Caesar Salad',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Vegan Burger',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Fruit Bowl',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Egg Sandwich',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Custom electronics': [
        {
          'name': 'Smart Fridge',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Digital Scale',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Featured': [
        {
          'name': 'Organic Apples',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Fresh Bread',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Deals': [
        {
          'name': 'Cheese Platter',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Banana Smoothie',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Top Rated': [
        {
          'name': 'Greek Yogurt',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Granola Bars',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Best Sellers': [
        {
          'name': 'Avocado Toast',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Salmon Sushi',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'New Arrivals': [
        {
          'name': 'Chicken Caesar Salad',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Vegan Burger',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Discounts': [
        {
          'name': 'Fruit Bowl',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Egg Sandwich',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
    'Clothes': {
      'For you': [
        {
          'name': 'Denim Jacket',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Summer Dress',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Running Shoes',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Leather Boots',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Wool Scarf',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Silk Tie',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Cotton T-shirt',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Formal Blazer',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Casual Shorts',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Winter Coat',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Sports Cap',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Rain Jacket',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Custom electronics': [
        {
          'name': 'Smart Jacket',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Heated Gloves',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Featured': [
        {
          'name': 'Denim Jacket',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Summer Dress',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Deals': [
        {
          'name': 'Running Shoes',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Leather Boots',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Top Rated': [
        {
          'name': 'Wool Scarf',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Silk Tie',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Best Sellers': [
        {
          'name': 'Cotton T-shirt',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Formal Blazer',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'New Arrivals': [
        {
          'name': 'Casual Shorts',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Winter Coat',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Discounts': [
        {
          'name': 'Sports Cap',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Rain Jacket',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    final currentCategory = categoryLabels[selectedCategory];
    final toggleLabels = categoryToggleLabels[currentCategory]!;
    final products =
        productsByCategoryAndToggle[currentCategory]?[toggleLabels[selectedToggle]] ??
        [];

    return ListView(
      shrinkWrap: true,
      padding: AppSizes.VERTICAL,
      physics: BouncingScrollPhysics(),
      children: [
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Categories',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              Text.rich(
                TextSpan(
                  text: 'View All',
                  style: TextStyle(
                    color: kYellowColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        GridView.builder(
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          padding: AppSizes.HORIZONTAL,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisExtent: 75,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: 4,
          itemBuilder: (context, index) {
            final isSelected = index == selectedCategory;
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedCategory = isSelected ? 0 : index;
                  selectedToggle = 0;
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isSelected
                            ? kSecondaryColor
                            : Colors.transparent,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: CommonImageView(
                      imagePath: categoryImages[index],
                      width: 50,
                      height: 50,
                      radius: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 4),
                  MyText(
                    text: categoryLabels[index],
                    size: 12,
                    weight: FontWeight.w500,
                    color: isSelected ? kSecondaryColor : kTertiaryColor,
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: 20),

        SizedBox(
          height: 38,
          child: ListView.separated(
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: toggleLabels.length,
            separatorBuilder: (_, __) => SizedBox(width: 10),
            itemBuilder: (context, index) {
              final isSelected = index == selectedToggle;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedToggle = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? kSecondaryColor : kPrimaryColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected ? kSecondaryColor : kBorderColor,
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      toggleLabels[index],
                      style: TextStyle(
                        color: isSelected ? kPrimaryColor : kTertiaryColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 20),
        // Product List for selected category and toggle
        GridView.builder(
          shrinkWrap: true,
          padding: AppSizes.HORIZONTAL,
          physics: BouncingScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 200,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => ProductDetails());
              },
              child: Container(
                width: 140,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: CommonImageView(
                        url: product['image']!,
                        height: 140,
                        width: 140,
                        fit: BoxFit.cover,
                        radius: 16,
                      ),
                    ),
                    MyText(
                      text: product['name']!,
                      weight: FontWeight.w600,
                      paddingTop: 10,
                      paddingBottom: 12,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: '\$245.00',
                                  style: TextStyle(
                                    fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                                    color: Colors.pink,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                WidgetSpan(child: SizedBox(width: 8)),
                                TextSpan(
                                  text: '255.00',
                                  style: TextStyle(
                                    fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                                    decoration: TextDecoration.lineThrough,
                                    fontSize: 11,
                                    color: kQuaternaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Image.asset(Assets.imagesRatingStar, height: 12),
                        SizedBox(width: 4),
                        MyText(text: '4.9', weight: FontWeight.w600, size: 11),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
