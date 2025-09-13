import 'dart:io';
import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/view/screens/customer/c_cart/c_cart.dart';
import 'package:alpha_complete/view/screens/customer/c_chat/c_chat.dart';
import 'package:alpha_complete/view/screens/customer/c_home/c_home.dart';
import 'package:alpha_complete/view/screens/customer/c_products/c_products.dart';
import 'package:alpha_complete/view/screens/customer/c_profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class CustomerNavBar extends StatefulWidget {
  @override
  _CustomerNavBarState createState() => _CustomerNavBarState();
}

class _CustomerNavBarState extends State<CustomerNavBar> {
  int _currentIndex = 0;
  void _getCurrentIndex(int index) => setState(() {
    _currentIndex = index;
  });

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _items = [
      {'icon': Assets.imagesHome, 'label': 'Home'},
      {'icon': Assets.imagesProducts, 'label': 'Products'},
      {'icon': Assets.imagesMessages, 'label': 'Messages'},
      {'icon': Assets.imagesCart, 'label': 'Cart'},
      {'icon': Assets.imagesProfile, 'label': 'Profile'},
    ];

    final List<Widget> _screens = [
      CustomerHome(),
      CProducts(),
      CChat(),
      CCart(),
      CProfile(),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _buildNavBar(_items),
    );
  }

  Container _buildNavBar(List<Map<String, dynamic>> _items) {
    return Container(
      height: Platform.isIOS ? null : 65,
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
        border: Border(top: BorderSide(width: 1.0, color: kBorderColor)),
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -4),
            blurRadius: 30,
            spreadRadius: -2,
            color: kTertiaryColor.withValues(alpha: 0.10),
          ),
        ],
      ),
      child: BottomNavigationBar(
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
        selectedFontSize: 10,
        unselectedFontSize: 10,
        backgroundColor: Colors.transparent,
        selectedItemColor: kSecondaryColor,
        unselectedItemColor: kGreyColor,
        currentIndex: _currentIndex,
        onTap: (index) => _getCurrentIndex(index),
        items: List.generate(_items.length, (index) {
          var data = _items[index];
          return BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: ImageIcon(AssetImage(data['icon']), size: 20),
            ),
            label: data['label'].toString().tr,
          );
        }),
      ),
    );
  }
}
