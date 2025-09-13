import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/screens/customer/c_search/c_search.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class CustomerHome extends StatefulWidget {
  const CustomerHome({super.key});

  @override
  State<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends State<CustomerHome>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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

  Color get _appBarColor {
    switch (_tabIndex) {
      case 0:
        return kSecondaryColor;
      case 1:
        return kPinkColor;
      case 2:
        return kYellowColor;
      default:
        return Colors.white;
    }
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
            backgroundColor: _appBarColor,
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
                      isReadOnly: true,
                      onTap: () {
                        Get.to(() => CSearch());
                      },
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
              child: Container(
                color: _appBarColor,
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
                      Tab(text: 'Products'),
                      Tab(text: 'Manufacturers'),
                      Tab(text: 'Regional Supplies'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _ProductsTab(),
            _ManufacturersTab(),
            _RegionalSuppliesTab(),
          ],
        ),
      ),
    );
  }
}

Widget _ProductCard() {
  return Container(
    width: 140,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: CommonImageView(
            url:
                'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
            height: Get.height,
            width: Get.width,
            fit: BoxFit.cover,
            radius: 16,
          ),
        ),
        MyText(
          text: 'Sony Headphones',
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
  );
}

class _ProductsTab extends StatefulWidget {
  @override
  State<_ProductsTab> createState() => _ProductsTabState();
}

class _ProductsTabState extends State<_ProductsTab> {
  int selectedCategory = -1; // -1 means no category selected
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
      ],
      'Phones': [
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Google Pixel 6',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Laptops': [
        {
          'name': 'Dell XPS 13',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'HP Spectre x360',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Tablets': [
        {
          'name': 'Samsung Galaxy Tab',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Headphones': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Gaming': [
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
      'Smart Home': [
        {
          'name': 'Smart Home Hub',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Wearables': [
        {
          'name': 'Apple Watch Series 7',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Fitbit Versa 3',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'TVs': [
        {
          'name': 'Samsung QLED TV',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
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
      ],
      'Devices': [
        {
          'name': 'Blood Pressure Monitor',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Monitors': [
        {
          'name': 'Pulse Oximeter',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Masks': [
        {
          'name': 'Surgical Mask',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Mobility': [
        {
          'name': 'Wheelchair',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Diagnostics': [
        {
          'name': 'Glucose Meter',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Thermometers': [
        {
          'name': 'Thermometer',
          'image':
              'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Best Sellers': [
        {
          'name': 'Stethoscope',
          'image':
              'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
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
      ],
      'Fruits': [
        {
          'name': 'Organic Apples',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Bakery': [
        {
          'name': 'Fresh Bread',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Dairy': [
        {
          'name': 'Greek Yogurt',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Snacks': [
        {
          'name': 'Granola Bars',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Beverages': [
        {
          'name': 'Banana Smoothie',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Vegan': [
        {
          'name': 'Vegan Burger',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'New Arrivals': [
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
      ],
      'Jeans': [
        {
          'name': 'Denim Jeans',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Shirts': [
        {
          'name': 'Cotton Shirt',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Jackets': [
        {
          'name': 'Leather Jacket',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Shoes': [
        {
          'name': 'Running Shoes',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'T-shirts': [
        {
          'name': 'Graphic T-shirt',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Dresses': [
        {
          'name': 'Summer Dress',
          'image':
              'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Accessories': [
        {
          'name': 'Sports Cap',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    // Categories
    children.add(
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
    );
    children.add(SizedBox(height: 20));
    // Category grid
    children.add(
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
                selectedCategory = isSelected ? -1 : index;
                selectedToggle = 0;
              });
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? kSecondaryColor : Colors.transparent,
                      width: 2,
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
    );
    children.add(SizedBox(height: 20));

    if (selectedCategory == -1) {
      // Show Recently viewed and Similar products
      children.addAll([
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recently viewed',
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
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            shrinkWrap: true,
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            separatorBuilder: (_, __) => SizedBox(width: 20),
            itemBuilder: (context, index) => _ProductCard(),
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Similar products',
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
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            shrinkWrap: true,
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            separatorBuilder: (_, __) => SizedBox(width: 20),
            itemBuilder: (context, index) => _ProductCard(),
          ),
        ),
      ]);
    } else {
      // Show toggles and product grid for selected category
      final currentCategory = categoryLabels[selectedCategory];
      final toggleLabels = categoryToggleLabels[currentCategory]!;
      final products =
          productsByCategoryAndToggle[currentCategory]?[toggleLabels[selectedToggle]] ??
          [];
      children.addAll([
        // Horizontal toggle list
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
            return Container(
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
            );
          },
        ),
      ]);
    }
    return ListView(
      shrinkWrap: true,
      padding: AppSizes.VERTICAL,
      physics: BouncingScrollPhysics(),
      children: children,
    );
  }
}

class _ManufacturersTab extends StatefulWidget {
  @override
  State<_ManufacturersTab> createState() => _ManufacturersTabState();
}

class _ManufacturersTabState extends State<_ManufacturersTab> {
  int selectedBrand = -1;
  int selectedToggle = 0;

  static const List<Map<String, String>> brands = [
    {
      'name': 'Sony',
      'image':
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Apple',
      'image':
          'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Samsung',
      'image':
          'https://images.unsplash.com/photo-1519389950473-47ba0277781c?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Dell',
      'image':
          'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Canon',
      'image':
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Bose',
      'image':
          'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'GoPro',
      'image':
          'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Fitbit',
      'image':
          'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Nintendo',
      'image':
          'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
    },
    {
      'name': 'Logitech',
      'image':
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
    },
  ];

  static const Map<String, List<String>> brandToggleLabels = {
    'Sony': ['For you', 'Headphones', 'Gaming', 'TVs'],
    'Apple': ['For you', 'Phones', 'Laptops', 'Wearables'],
    'Samsung': ['For you', 'Phones', 'Tablets', 'TVs'],
    'Dell': ['For you', 'Laptops', 'Monitors'],
    'Canon': ['For you', 'Cameras', 'Printers'],
    'Bose': ['For you', 'Headphones', 'Speakers'],
    'GoPro': ['For you', 'Cameras', 'Accessories'],
    'Fitbit': ['For you', 'Wearables'],
    'Nintendo': ['For you', 'Gaming'],
    'Logitech': ['For you', 'Accessories', 'Keyboards', 'Mice'],
  };

  static const Map<String, Map<String, List<Map<String, String>>>>
  productsByBrandAndToggle = {
    'Sony': {
      'For you': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Sony PlayStation 5',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Headphones': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Gaming': [
        {
          'name': 'Sony PlayStation 5',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'TVs': [
        {
          'name': 'Sony Bravia TV',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
    'Apple': {
      'For you': [
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
        {
          'name': 'Apple Watch Series 7',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Phones': [
        {
          'name': 'Apple iPhone 14',
          'image':
              'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Laptops': [
        {
          'name': 'MacBook Pro',
          'image':
              'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Wearables': [
        {
          'name': 'Apple Watch Series 7',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    children.add(
      Padding(
        padding: AppSizes.HORIZONTAL,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Top Brands',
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
    );
    children.add(SizedBox(height: 12));
    children.add(
      SizedBox(
        height: 130,
        child: ListView.separated(
          shrinkWrap: true,
          padding: AppSizes.HORIZONTAL,
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: brands.length,
          separatorBuilder: (_, __) => SizedBox(width: 20),
          itemBuilder: (context, index) {
            final brand = brands[index];
            final isSelected = index == selectedBrand;
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedBrand = -1;
                    selectedToggle = 0;
                  } else {
                    selectedBrand = index;
                    selectedToggle = 0;
                  }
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
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: CommonImageView(
                      url: brand['image']!,
                      width: 100,
                      height: 100,
                      radius: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  MyText(
                    text: brand['name']!,
                    size: 12,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
    children.add(SizedBox(height: 20));

    if (selectedBrand != -1) {
      final currentBrand = brands[selectedBrand]['name']!;
      final toggleLabels = brandToggleLabels[currentBrand]!;
      final products =
          productsByBrandAndToggle[currentBrand]?[toggleLabels[selectedToggle]] ??
          [];
      children.addAll([
        // Horizontal toggle list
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
        // Product List for selected brand and toggle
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
            return Container(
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
            );
          },
        ),
      ]);
    } else {
      // Show Similar products if no brand is selected
      children.addAll([
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Similar products',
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
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            shrinkWrap: true,
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            separatorBuilder: (_, __) => SizedBox(width: 20),
            itemBuilder: (context, index) => _ProductCard(),
          ),
        ),
      ]);
    }
    return ListView(
      shrinkWrap: true,
      padding: AppSizes.VERTICAL,
      physics: BouncingScrollPhysics(),
      children: children,
    );
  }
}

class _RegionalSuppliesTab extends StatefulWidget {
  @override
  State<_RegionalSuppliesTab> createState() => _RegionalSuppliesTabState();
}

class _RegionalSuppliesTabState extends State<_RegionalSuppliesTab> {
  int selectedRegion = -1;
  int selectedToggle = 0;

  static const List<Map<String, String>> regions = [
    {'name': 'USA', 'image': Assets.imagesUsa},
    {'name': 'UK', 'image': Assets.imagesUk},
    {'name': 'Spain', 'image': Assets.imagesSp},
    {'name': 'Brazil', 'image': Assets.imagesBz},
    {'name': 'China', 'image': Assets.imagesCn},
  ];

  static const Map<String, List<String>> regionToggleLabels = {
    'USA': ['For you', 'Electronics', 'Medical', 'Food'],
    'UK': ['For you', 'Electronics', 'Medical', 'Food'],
    'Spain': ['For you', 'Electronics', 'Medical', 'Food'],
    'Brazil': ['For you', 'Electronics', 'Medical', 'Food'],
    'China': ['For you', 'Electronics', 'Medical', 'Food'],
  };

  static const Map<String, Map<String, List<Map<String, String>>>>
  productsByRegionAndToggle = {
    'USA': {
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
      ],
      'Electronics': [
        {
          'name': 'Sony Headphones',
          'image':
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Medical': [
        {
          'name': 'Stethoscope',
          'image':
              'https://images.unsplash.com/photo-1509395176047-4a66953fd231?auto=format&fit=crop&w=400&q=80',
        },
      ],
      'Food': [
        {
          'name': 'Organic Apples',
          'image':
              'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=400&q=80',
        },
      ],
    },
    // ...add demo data for other regions as needed...
  };

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    // Regions grid
    children.add(
      Padding(
        padding: AppSizes.HORIZONTAL,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Supply chain partners',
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
    );
    children.add(SizedBox(height: 20));
    children.add(
      GridView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        padding: AppSizes.HORIZONTAL,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisExtent: 75,
          crossAxisSpacing: 0,
          mainAxisSpacing: 0,
        ),
        itemCount: regions.length,
        itemBuilder: (context, index) {
          final isSelected = index == selectedRegion;
          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  selectedRegion = -1;
                  selectedToggle = 0;
                } else {
                  selectedRegion = index;
                  selectedToggle = 0;
                }
              });
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected ? kSecondaryColor : Colors.transparent,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: CommonImageView(
                    imagePath: regions[index]['image']!,
                    width: 45,
                    height: 45,
                    radius: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                MyText(
                  text: regions[index]['name']!,
                  size: 12,
                  weight: FontWeight.w500,
                  color: isSelected ? kSecondaryColor : kTertiaryColor,
                ),
              ],
            ),
          );
        },
      ),
    );
    children.add(SizedBox(height: 20));

    // Show toggles and product grid only if a region is selected (not -1)
    if (selectedRegion != -1) {
      final currentRegion = regions[selectedRegion]['name']!;
      final toggleLabels = regionToggleLabels[currentRegion]!;
      final products =
          productsByRegionAndToggle[currentRegion]?[toggleLabels[selectedToggle]] ??
          [];
      children.addAll([
        // Horizontal toggle list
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
        // Product List for selected region and toggle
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
            return Container(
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
            );
          },
        ),
      ]);
    } else {
      // Show Global supply and In-stoke products only if no region is selected
      children.addAll([
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Global supply',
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
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            shrinkWrap: true,
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            separatorBuilder: (_, __) => SizedBox(width: 20),
            itemBuilder: (context, index) => _ProductCard(),
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: AppSizes.HORIZONTAL,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'In-stoke products',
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
        SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.separated(
            shrinkWrap: true,
            padding: AppSizes.HORIZONTAL,
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            separatorBuilder: (_, __) => SizedBox(width: 20),
            itemBuilder: (context, index) => _ProductCard(),
          ),
        ),
      ]);
    }
    return ListView(
      shrinkWrap: true,
      padding: AppSizes.VERTICAL,
      physics: BouncingScrollPhysics(),
      children: children,
    );
  }
}
