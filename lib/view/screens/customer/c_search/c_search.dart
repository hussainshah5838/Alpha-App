import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_drop_down_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CSearch extends StatefulWidget {
  const CSearch({super.key});

  @override
  State<CSearch> createState() => _CSearchState();
}

class _CSearchState extends State<CSearch> {
  bool showResults = false;
  List<Map<String, dynamic>> filteredProducts = [];
  String selectedBrand = '';
  String selectedType = '';
  RangeValues selectedPriceRange = RangeValues(50, 500);
  int selectedRating = 0;
  String selectedSort = '';

  // Dummy product data
  final List<Map<String, dynamic>> products = [
    {
      'title': 'Sony ANC Headphones',
      'brand': 'Sony',
      'type': 'ANC',
      'price': 350,
      'rating': 5,
      'status': 'Delivered',
      'newPrice': '\$24500.00',
      'oldPrice': '\$24550.00',
    },
    {
      'title': 'Samsung Gaming Headphones',
      'brand': 'Samsung',
      'type': 'Gaming',
      'price': 200,
      'rating': 4,
      'status': 'Delivered',
      'newPrice': '\$24500.00',
      'oldPrice': '\$24550.00',
    },
    {
      'title': 'Bose Wireless Headphones',
      'brand': 'Bose',
      'type': 'Wireless',
      'price': 500,
      'rating': 5,
      'status': 'Delivered',
      'newPrice': '\$24500.00',
      'oldPrice': '\$24550.00',
    },
    {
      'title': 'Recon Wired Headphones',
      'brand': 'Recon',
      'type': 'Wired',
      'price': 100,
      'rating': 3,
      'status': 'Delivered',
      'newPrice': '\$24100.00',
      'oldPrice': '\$24150.00',
    },
    // Add more products as needed
  ];

  void _showFilterSheet() async {
    await Get.bottomSheet(
      _FilterBottomSheet(
        onApply: (brand, type, price, rating, sort) {
          setState(() {
            selectedBrand = brand;
            selectedType = type;
            selectedPriceRange = price;
            selectedRating = rating;
            selectedSort = sort;
            filteredProducts = products.where((product) {
              final matchesBrand = brand.isEmpty || product['brand'] == brand;
              final matchesType = type.isEmpty || product['type'] == type;
              final matchesPrice =
                  product['price'] >= price.start &&
                  product['price'] <= price.end;
              final matchesRating = rating == 0 || product['rating'] == rating;
              return matchesBrand &&
                  matchesType &&
                  matchesPrice &&
                  matchesRating;
            }).toList();
            if (sort == 'Popular') {
              filteredProducts.sort(
                (a, b) => b['rating'].compareTo(a['rating']),
              );
            } else if (sort == 'Most Recent') {
              filteredProducts = filteredProducts.reversed.toList();
            }
            showResults = true;
          });
        },
      ),
      isScrollControlled: true,
    );
  }

  List<String> get activeFilters {
    List<String> filters = [];
    if (selectedBrand.isNotEmpty) filters.add(selectedBrand);
    if (selectedType.isNotEmpty) filters.add(selectedType);
    if (selectedRating != 0) filters.add('Rating: $selectedRating');
    if (selectedPriceRange.start != 50 || selectedPriceRange.end != 500)
      filters.add(
        '\$24${selectedPriceRange.start.toInt()}-\$24${selectedPriceRange.end.toInt()}',
      );
    if (selectedSort.isNotEmpty) filters.add(selectedSort);
    return filters;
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
                    child: Row(
                      spacing: 8,
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Image.asset(
                            Assets.imagesArrowBackRounded,
                            height: 36,
                          ),
                        ),
                        Expanded(
                          child: MyTextField(
                            marginBottom: 0,
                            hintText: 'Search',
                            suffix: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Wrap(
                                  spacing: 10,
                                  children: [
                                    Image.asset(
                                      Assets.imagesCamera,
                                      height: 20,
                                    ),
                                    Image.asset(
                                      Assets.imagesSearch,
                                      height: 20,
                                    ),
                                    SizedBox(width: 4),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesLogoWhite, height: 30)],
            ),
          ),
        ],
        body: showResults
            ? Column(
                children: [
                  SizedBox(height: 12),
                  if (activeFilters.isNotEmpty)
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ListView.separated(
                              separatorBuilder: (context, index) {
                                return SizedBox(width: 8);
                              },
                              padding: AppSizes.HORIZONTAL,
                              scrollDirection: Axis.horizontal,
                              itemCount: activeFilters.length,
                              itemBuilder: (context, index) {
                                return Container(
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  decoration: BoxDecoration(
                                    color: kSecondaryColor,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: Center(
                                    child: MyText(
                                      text: activeFilters[index],
                                      size: 12,
                                      color: kWhiteColor,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _showFilterSheet,
                          child: Image.asset(Assets.imagesFilter, height: 24),
                        ),
                        SizedBox(width: 20),
                      ],
                    ),
                  SizedBox(height: 12),
                  Expanded(
                    child: filteredProducts.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  Assets.imagesSearch,
                                  height: 60,
                                  color: kSecondaryColor,
                                ),
                                SizedBox(height: 16),
                                MyText(
                                  text: 'No results found',
                                  size: 22,
                                  weight: FontWeight.w600,
                                ),
                                SizedBox(height: 8),
                                MyText(
                                  text: 'Try adjusting your filters.',
                                  size: 13,
                                  color: kQuaternaryColor,
                                  paddingBottom: 16,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 40,
                                  ),
                                  child: MyButton(
                                    buttonText: 'Reset Filters',
                                    onTap: () {
                                      setState(() {
                                        selectedBrand = '';
                                        selectedType = '';
                                        selectedPriceRange = RangeValues(
                                          50,
                                          500,
                                        );
                                        selectedRating = 0;
                                        selectedSort = '';
                                        filteredProducts = [];
                                        showResults = false;
                                      });
                                    },
                                  ),
                                ),
                                SizedBox(height: 100),
                              ],
                            ),
                          )
                        : _Results(products: filteredProducts),
                  ),
                ],
              )
            : _searchPage(),
      ),
    );
  }

  ListView _searchPage() {
    return ListView(
      shrinkWrap: true,
      padding: AppSizes.DEFAULT,
      physics: BouncingScrollPhysics(),
      children: [
        Row(
          children: [
            Expanded(
              child: MyText(
                text: 'Set Filters',
                size: 16,
                weight: FontWeight.w600,
              ),
            ),
            GestureDetector(
              onTap: _showFilterSheet,
              child: Image.asset(Assets.imagesFilter, height: 24),
            ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: MyText(
                text: 'Recently viewed',
                size: 16,
                weight: FontWeight.w600,
              ),
            ),
            MyText(text: 'View All', size: 12, color: kYellowColor),
          ],
        ),
        SizedBox(height: 16),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var search in [
              'Headphones',
              'Laptop',
              'Mobile phone',
              'Key Chain',
            ])
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: kOffWhiteColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kQuaternaryColor.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MyText(
                      text: search,
                      size: 13,
                      weight: FontWeight.w500,
                      color: kQuaternaryColor,
                    ),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {},
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: kQuaternaryColor,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: MyText(
                text: 'Popular searches',
                size: 16,
                weight: FontWeight.w600,
              ),
            ),
            MyText(text: 'View All', size: 12, color: kYellowColor),
          ],
        ),
        SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          padding: AppSizes.ZERO,
          physics: BouncingScrollPhysics(),
          itemCount: 10, // Change this to your actual item count
          itemBuilder: (context, index) {
            return _ProductTile(
              title: 'Product Name $index',
              qty: 1,
              status: 'Delivered',
              newPrice: '\$20.00',
              oldPrice: '\$55.00',
            );
          },
        ),
      ],
    );
  }
}

class _ProductTile extends StatelessWidget {
  final String title;
  final int qty;
  final String status;
  final String newPrice;
  final String oldPrice;

  const _ProductTile({
    required this.title,
    required this.qty,
    required this.status,
    required this.newPrice,
    required this.oldPrice,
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
                      text: newPrice,
                      size: 12,
                      color: kPinkColor,
                      weight: FontWeight.w600,
                      paddingRight: 6,
                    ),
                    MyText(
                      text: oldPrice,
                      size: 12,
                      color: kQuaternaryColor,
                      decoration: TextDecoration.lineThrough,
                      paddingRight: 6,
                    ),
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    MyText(text: '4.9', size: 12, weight: FontWeight.w600),
                  ],
                ),
              ],
            ),
          ),
          MyText(
            text: 'View',
            size: 14,
            color: kPinkColor,
            weight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  final Function(String, String, RangeValues, int, String) onApply;

  _FilterBottomSheet({required this.onApply});

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  String selectedBrand = 'Sony';
  String selectedType = 'ANC';
  RangeValues priceRange = RangeValues(50, 500);
  int selectedRating = 0;
  String selectedSort = 'All';

  final brands = ['Sony', 'Samsung', 'Bose', 'Marshalls', 'Recon'];
  final types = ['ANC', 'Wired', 'Gaming', 'Wireless', 'ENC'];
  final sortOptions = ['All', 'Popular', 'Most Recent'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.9,
      margin: EdgeInsets.only(top: 55),
      decoration: BoxDecoration(
        color: kWhiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 62,
              height: 4,
              margin: EdgeInsets.only(top: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: AppSizes.DEFAULT,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyText(
                  onTap: () => Get.back(),
                  text: 'Cancel',
                  size: 12,
                  weight: FontWeight.w500,
                  color: kSecondaryColor,
                ),
                MyText(text: 'Filter', size: 16, weight: FontWeight.w600),
                MyText(
                  text: 'Reset',
                  size: 12,
                  weight: FontWeight.w500,
                  color: kSecondaryColor,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: AppSizes.HORIZONTAL,
              physics: BouncingScrollPhysics(),
              children: [
                SizedBox(height: 30),
                CustomDropDown(
                  labelText: 'Select Category',
                  hint: 'Select Category',
                  items: ['Electronics', 'Headphones'],
                  selectedValue: 'Electronics',
                  onChanged: (value) {},
                ),
                MyText(
                  text: 'Brand',
                  size: 12,
                  weight: FontWeight.w600,
                  paddingBottom: 12,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var brand in brands)
                      GestureDetector(
                        onTap: () => setState(() => selectedBrand = brand),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: selectedBrand == brand
                                ? kSecondaryColor
                                : kFillColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedBrand == brand
                                  ? kSecondaryColor
                                  : kQuaternaryColor.withOpacity(0.2),
                            ),
                          ),
                          child: MyText(
                            text: brand,
                            size: 13,
                            color: selectedBrand == brand
                                ? kWhiteColor
                                : kQuaternaryColor,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 20),
                MyText(
                  text: 'Type',
                  size: 12,
                  weight: FontWeight.w600,
                  paddingBottom: 12,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var type in types)
                      GestureDetector(
                        onTap: () => setState(() => selectedType = type),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: selectedType == type
                                ? kSecondaryColor
                                : kFillColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedType == type
                                  ? kSecondaryColor
                                  : kQuaternaryColor.withOpacity(0.2),
                            ),
                          ),
                          child: MyText(
                            text: type,
                            size: 13,
                            color: selectedType == type
                                ? kWhiteColor
                                : kQuaternaryColor,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 20),
                MyText(text: 'Price Range', size: 12, weight: FontWeight.w600),
                StatefulBuilder(
                  builder: (context, setState) {
                    double _minPrice = 50;
                    double _maxPrice = 500;
                    RangeValues _currentRange = RangeValues(
                      _minPrice,
                      _maxPrice,
                    );

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SliderTheme(
                          data: SliderThemeData(
                            rangeTrackShape: CustomTrackShape(),
                          ),
                          child: RangeSlider(
                            values: _currentRange,
                            min: _minPrice,
                            max: _maxPrice,
                            divisions: 9,
                            labels: RangeLabels(
                              '\$${_currentRange.start.round()}',
                              '\$${_currentRange.end.round()}',
                            ),
                            onChanged: (RangeValues values) {
                              setState(() {
                                _currentRange = values;
                              });
                            },
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            for (var price in [
                              50,
                              100,
                              150,
                              200,
                              300,
                              350,
                              400,
                              500,
                            ])
                              MyText(
                                text: '\$$price',
                                size: 10,
                                weight: FontWeight.w500,
                              ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 20),
                MyText(
                  text: 'Rating',
                  size: 12,
                  weight: FontWeight.w600,
                  paddingBottom: 12,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => selectedRating = 0),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selectedRating == 0
                              ? kSecondaryColor
                              : kFillColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selectedRating == 0
                                ? kSecondaryColor
                                : kQuaternaryColor.withOpacity(0.2),
                          ),
                        ),
                        child: MyText(
                          text: 'NONE',
                          size: 13,
                          color: selectedRating == 0
                              ? kWhiteColor
                              : kQuaternaryColor,
                        ),
                      ),
                    ),
                    for (var r = 1; r <= 5; r++)
                      GestureDetector(
                        onTap: () => setState(() => selectedRating = r),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: selectedRating == r
                                ? kSecondaryColor
                                : kFillColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedRating == r
                                  ? kSecondaryColor
                                  : kQuaternaryColor.withOpacity(0.2),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MyText(
                                text: r.toString(),
                                size: 13,
                                color: selectedRating == r
                                    ? kWhiteColor
                                    : kQuaternaryColor,
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.star,
                                color: selectedRating == r
                                    ? kWhiteColor
                                    : Colors.amber,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 20),
                MyText(
                  text: 'Sort by',
                  size: 12,
                  weight: FontWeight.w600,
                  paddingBottom: 12,
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var sort in sortOptions)
                      GestureDetector(
                        onTap: () => setState(() => selectedSort = sort),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: selectedSort == sort
                                ? kSecondaryColor
                                : kFillColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selectedSort == sort
                                  ? kSecondaryColor
                                  : kBorderColor,
                              width: 1,
                            ),
                          ),
                          child: MyText(
                            text: sort,
                            size: 13,
                            color: selectedSort == sort
                                ? kWhiteColor
                                : kQuaternaryColor,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 100),
              ],
            ),
          ),
          Padding(
            padding: AppSizes.DEFAULT,
            child: MyButton(
              buttonText: 'Apply Filters',
              onTap: () {
                widget.onApply(
                  selectedBrand,
                  selectedType,
                  priceRange,
                  selectedRating,
                  selectedSort,
                );
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CustomTrackShape extends RoundedRectRangeSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}

class _Results extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const _Results({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: AppSizes.DEFAULT,
      physics: BouncingScrollPhysics(),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _ProductTile(
          title: product['title'] ?? 'Product Name',
          qty: product['qty'] ?? 1,
          status: product['status'] ?? 'Delivered',
          newPrice: product['newPrice'] ?? '\$20.00',
          oldPrice: product['oldPrice'] ?? '\$55.00',
        );
      },
    );
  }
}
