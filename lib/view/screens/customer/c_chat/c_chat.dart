import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class CChat extends StatefulWidget {
  const CChat({super.key});

  @override
  State<CChat> createState() => _CChatState();
}

class _CChatState extends State<CChat> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
              child: Container(
                color: kSecondaryColor,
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
                      Tab(text: 'Orders'),
                      Tab(text: 'Notifications'),
                      Tab(text: 'Others'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [_OrdersTab(), _NotificationsTab(), _OthersTab()],
        ),
      ),
    );
  }
}

// Orders Tab Widget
class _OrdersTab extends StatelessWidget {
  const _OrdersTab();
  @override
  Widget build(BuildContext context) {
    // Example data for demonstration
    final List<Map<String, dynamic>> orders = [
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=60&q=80',
        'title': 'Sony Headphones',
        'subtitle': 'Ordered from Mike',
        'isDispatched': true,
        'isDelivered': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167?auto=format&fit=crop&w=60&q=80',
        'title': 'Apple Watch',
        'subtitle': 'Ordered from John',
        'isDispatched': false,
        'isDelivered': true,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=60&q=80',
        'title': 'Canon Camera',
        'subtitle': 'Ordered from Alice',
        'isDispatched': true,
        'isDelivered': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1465101046530-73398c7f28ca?auto=format&fit=crop&w=60&q=80',
        'title': 'Nike Shoes',
        'subtitle': 'Ordered from Bob',
        'isDispatched': false,
        'isDelivered': true,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=60&q=80',
        'title': 'MacBook Pro',
        'subtitle': 'Ordered from Carol',
        'isDispatched': true,
        'isDelivered': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=60&q=80',
        'title': 'Samsung Galaxy',
        'subtitle': 'Ordered from Dave',
        'isDispatched': false,
        'isDelivered': true,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1503602642458-232111445657?auto=format&fit=crop&w=60&q=80',
        'title': 'Dell Monitor',
        'subtitle': 'Ordered from Eve',
        'isDispatched': true,
        'isDelivered': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1503602642458-232111445657?auto=format&fit=crop&w=60&q=80',
        'title': 'Bluetooth Speaker',
        'subtitle': 'Ordered from Frank',
        'isDispatched': false,
        'isDelivered': true,
      },
    ];
    return ListView.separated(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      padding: AppSizes.DEFAULT,
      itemCount: orders.length,
      separatorBuilder: (_, __) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        final order = orders[index];
        return _ChatHead(
          imageUrl: order['imageUrl'],
          title: order['title'],
          subtitle: order['subtitle'],
          isDispatched: order['isDispatched'],
          isDelivered: order['isDelivered'],
        );
      },
    );
  }
}

class _ChatHead extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isDispatched;
  final bool isDelivered;

  const _ChatHead({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isDispatched = false,
    this.isDelivered = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String statusText = '';
    Color statusColor = Colors.grey;
    if (isDispatched) {
      statusText = 'Dispatched';
      statusColor = kPinkColor;
    } else if (isDelivered) {
      statusText = 'Received';
      statusColor = kSecondaryColor;
    }
    return Row(
      children: [
        CommonImageView(height: 60, width: 60, radius: 4, url: imageUrl),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(text: title, weight: FontWeight.w600, size: 14),
              SizedBox(height: 6),
              MyText(text: subtitle, color: kQuaternaryColor, size: 12),
            ],
          ),
        ),
        if (statusText.isNotEmpty)
          MyText(
            text: statusText,
            color: statusColor,
            weight: FontWeight.w600,
            size: 12,
          ),
      ],
    );
  }
}

// Notifications Tab Widget
class _NotificationsTab extends StatelessWidget {
  const _NotificationsTab();
  @override
  Widget build(BuildContext context) {
    // Example notification data
    final List<Map<String, dynamic>> notifications = [
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=60&q=80',
        'title': 'Order Shipped',
        'subtitle': 'Your Sony Headphones have been shipped.',
        'isRead': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1511367461989-f85a21fda167?auto=format&fit=crop&w=60&q=80',
        'title': 'Order Delivered',
        'subtitle': 'Apple Watch delivered successfully.',
        'isRead': true,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=60&q=80',
        'title': 'New Offer',
        'subtitle': 'Get 10% off on your next purchase!',
        'isRead': false,
      },
      // ...add more notifications as needed
    ];
    return ListView.separated(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      padding: AppSizes.DEFAULT,
      itemCount: notifications.length,
      separatorBuilder: (_, __) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return _NotificationHead(
          imageUrl: notification['imageUrl'],
          title: notification['title'],
          subtitle: notification['subtitle'],
          isRead: notification['isRead'],
        );
      },
    );
  }
}

class _NotificationHead extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isRead;

  const _NotificationHead({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isRead = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonImageView(height: 48, width: 48, radius: 4, url: imageUrl),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: title,
                weight: isRead ? FontWeight.w400 : FontWeight.w600,
                size: 13,
                color: isRead ? Colors.grey[700] : Colors.black,
              ),
              SizedBox(height: 6),
              MyText(
                text: subtitle,
                color: isRead ? Colors.grey[500] : kQuaternaryColor,
                size: 12,
              ),
            ],
          ),
        ),
        if (!isRead)
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: kPinkColor,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}

// Others Tab Widget
class _OthersTab extends StatelessWidget {
  const _OthersTab();
  @override
  Widget build(BuildContext context) {
    // Example data for demonstration
    final List<Map<String, dynamic>> others = [
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=60&q=80',
        'title': 'Support Message',
        'subtitle': 'Your ticket #1234 has been resolved.',
        'isImportant': true,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?auto=format&fit=crop&w=60&q=80',
        'title': 'System Update',
        'subtitle': 'App version 2.0 is now available.',
        'isImportant': false,
      },
      {
        'imageUrl':
            'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?auto=format&fit=crop&w=60&q=80',
        'title': 'Survey',
        'subtitle': 'Please rate your recent experience.',
        'isImportant': false,
      },
    ];
    return ListView.separated(
      shrinkWrap: true,
      physics: BouncingScrollPhysics(),
      padding: AppSizes.DEFAULT,
      itemCount: others.length,
      separatorBuilder: (_, __) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        final other = others[index];
        return _OtherHead(
          imageUrl: other['imageUrl'],
          title: other['title'],
          subtitle: other['subtitle'],
          isImportant: other['isImportant'],
        );
      },
    );
  }
}

class _OtherHead extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isImportant;

  const _OtherHead({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isImportant = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommonImageView(height: 48, width: 48, radius: 4, url: imageUrl),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: title,
                weight: isImportant ? FontWeight.w700 : FontWeight.w500,
                size: 13,
                color: isImportant ? kPinkColor : Colors.black,
              ),
              SizedBox(height: 6),
              MyText(text: subtitle, color: Colors.grey[600], size: 12),
            ],
          ),
        ),
        if (isImportant) Icon(Icons.star, color: kPinkColor, size: 18),
      ],
    );
  }
}
