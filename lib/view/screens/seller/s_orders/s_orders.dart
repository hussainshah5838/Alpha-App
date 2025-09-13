import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';

class SOrders extends StatefulWidget {
  const SOrders({super.key});

  @override
  State<SOrders> createState() => _SOrdersState();
}

class _SOrdersState extends State<SOrders> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
                    Tab(text: 'All Order'),
                    Tab(text: 'Shipped'),
                    Tab(text: 'Completed'),
                    Tab(text: 'Cancelled'),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _AllOrder(),
            _ShippedOrder(),
            _CompletedOrder(),
            _CancelledOrder(),
          ],
        ),
      ),
    );
  }
}

class _AllOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _OrderList(status: null);
  }
}

class _ShippedOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _OrderList(status: 'Shipped');
  }
}

class _CompletedOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _OrderList(status: 'Completed');
  }
}

class _CancelledOrder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _OrderList(status: 'Cancelled');
  }
}

class _OrderList extends StatelessWidget {
  final String? status;
  const _OrderList({this.status});

  final List<Map<String, String>> orders = const [
    {
      'title': 'Women Luxury Shoes',
      'price': '\$45.00',
      'orderId': '#GR346454HG',
      'time': '2 min ago',
      'status': 'Shipped',
      'name': 'Pauline Gaysona',
      'address': '60051 - NY',
    },
    {
      'title': 'Women Luxury Shoes',
      'price': '\$45.00',
      'orderId': '#GR346454HG',
      'time': '2 min ago',
      'status': 'Completed',
      'name': 'Pauline Gaysona',
      'address': '60051 - NY',
    },
    {
      'title': 'Women Luxury Shoes',
      'price': '\$45.00',
      'orderId': '#GR346454HG',
      'time': '2 min ago',
      'status': 'Cancelled',
      'name': 'Pauline Gaysona',
      'address': '60051 - NY',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = status == null
        ? orders
        : orders.where((o) => o['status'] == status).toList();
    return ListView.separated(
      physics: BouncingScrollPhysics(),
      padding: AppSizes.DEFAULT,
      shrinkWrap: true,
      itemCount: filtered.length,
      separatorBuilder: (_, __) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        final order = filtered[index];
        return Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: kTertiaryColor.withValues(alpha: 0.16),
                blurRadius: 30,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: MyText(
                      text: order['title']!,
                      size: 14,
                      weight: FontWeight.w600,
                    ),
                  ),
                  MyText(
                    text: order['price']!,
                    size: 16,
                    weight: FontWeight.w700,
                    paddingRight: 12,
                  ),
                  Icon(Icons.more_vert, size: 20, color: kGreyColor),
                ],
              ),
              SizedBox(height: 8),
              MyText(
                text: order['orderId']! + '  •  ' + order['time']!,
                size: 12,
                color: kQuaternaryColor,
                weight: FontWeight.w500,
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: _statusColor(
                        order['status']!,
                      ).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: MyText(
                      text: order['status']!,
                      size: 10,
                      color: _statusColor(order['status']!),
                      weight: FontWeight.w600,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF856BAC).withOpacity(0.01),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: order['name']!,
                      size: 10,
                      weight: FontWeight.w600,
                      color: const Color(0xFF856BAC),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: kGreenColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: order['address']!,
                      size: 10,
                      color: kGreenColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Shipped':
        return kYellowColor;
      case 'Completed':
        return kGreenColor;
      case 'Cancelled':
        return kRedColor;
      default:
        return kGreyColor;
    }
  }
}
