import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class SHome extends StatelessWidget {
  const SHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            title: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesLogoWhite, height: 30)],
            ),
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
          ),
        ],
        body: ListView(
          shrinkWrap: true,
          padding: AppSizes.DEFAULT,
          physics: BouncingScrollPhysics(),
          children: [
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: kTertiaryColor.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        MyText(
                          text: 'Number of orders',
                          size: 10,
                          color: kQuaternaryColor,
                        ),
                        SizedBox(height: 8),
                        MyText(text: '12', size: 20, weight: FontWeight.w600),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: kTertiaryColor.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          text: 'Revenue this Week',
                          size: 10,
                          color: kQuaternaryColor,
                        ),
                        SizedBox(height: 8),
                        MyText(
                          text: '\$2,344.56',
                          size: 20,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: kTertiaryColor.withValues(alpha: 0.1),
                    blurRadius: 20,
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MyText(
                              text: 'Product Sales',
                              size: 12,
                              color: Color(0xff505050),
                            ),
                            SizedBox(height: 14),
                            MyText(
                              text: '\$2,344.56',
                              size: 18,
                              weight: FontWeight.bold,
                              color: kTertiaryColor,
                            ),
                            SizedBox(height: 6),
                            MyText(
                              text: 'Last Week',
                              size: 12,
                              color: kQuaternaryColor,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: kYellowColor.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              spacing: 2,
                              children: [
                                Image.asset(Assets.imagesDown, height: 10),
                                MyText(
                                  text: '42%',
                                  size: 12,
                                  color: kSecondaryColor,
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            MyText(
                              text: 'Prev Week',
                              size: 8,
                              color: kSecondaryColor,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: kYellowColor.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              spacing: 2,
                              children: [
                                Image.asset(Assets.imagesTop, height: 10),
                                MyText(
                                  text: '12%',
                                  size: 12,
                                  color: kGreenColor,
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            MyText(
                              text: 'Overall',
                              size: 8,
                              color: kGreenColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 1,
                    color: kBorderColor,
                    margin: EdgeInsets.symmetric(vertical: 16),
                  ),
                  // chart
                  SizedBox(height: 12),
                  _ColumnChart(),
                ],
              ),
            ),

            MyText(
              paddingTop: 18,
              text: 'New Orders',
              size: 16,
              weight: FontWeight.w600,
              paddingBottom: 14,
            ),
            ListView.builder(
              shrinkWrap: true,
              padding: AppSizes.ZERO,
              physics: BouncingScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) => _OrderTile(),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: kTertiaryColor.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CommonImageView(url: dummyImg, height: 50, width: 50, radius: 4),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(fontFamily: AppFonts.PLUS_JAKARTA_SANS),
                    children: [
                      TextSpan(
                        text: 'Women Luxury Shoes  ',
                        style: TextStyle(
                          fontSize: 14,
                          color: kTertiaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: '(1)',
                        style: TextStyle(
                          fontSize: 14,
                          color: kQuaternaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                MyText(
                  paddingTop: 8,
                  text: '#GR86489654856HF',
                  size: 12,
                  color: kQuaternaryColor,
                ),
              ],
            ),
          ),
          Image.asset(Assets.imagesReject, height: 24),
          SizedBox(width: 12),
          Image.asset(Assets.imagesAccept, height: 24),
          SizedBox(width: 10),
        ],
      ),
    );
  }
}

class _ColumnChart extends StatelessWidget {
  final List<_ChartData> data = [
    _ChartData('SUN', 15),
    _ChartData('MON', 12),
    _ChartData('TUE', 9),
    _ChartData('WED', 6),
    _ChartData('THU', 3),
    _ChartData('FRI', 0),
    _ChartData('SAT', 0),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: SfCartesianChart(
        margin: EdgeInsets.zero,
        plotAreaBorderWidth: 0,
        borderWidth: 0,
        primaryXAxis: CategoryAxis(
          majorGridLines: const MajorGridLines(width: 0),
          axisLine: const AxisLine(width: 0),
          labelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 10,
            color: kQuaternaryColor,
            fontFamily: AppFonts.PLUS_JAKARTA_SANS,
          ),
        ),
        primaryYAxis: NumericAxis(
          minimum: 0,
          maximum: 15,
          interval: 3,
          axisLine: const AxisLine(width: 0),
          majorGridLines: const MajorGridLines(width: 0.5),
          labelFormat: '{value}k',
          labelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 10,
            color: kQuaternaryColor,
            fontFamily: AppFonts.PLUS_JAKARTA_SANS,
          ),
        ),
        series: <CartesianSeries<_ChartData, String>>[
          ColumnSeries<_ChartData, String>(
            dataSource: data,
            xValueMapper: (_ChartData sales, _) => sales.day,
            yValueMapper: (_ChartData sales, _) => sales.value,
            borderRadius: BorderRadius.circular(6),
            width: 0.6,
            pointColorMapper: (_ChartData sales, int index) {
              if (index == 0) {
                return null;
              } else {
                return Color(0xFFE0E0E0);
              }
            },
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFE84040), // 100% at top
                Color(0xFFFF0000).withOpacity(0.26), // 26% at bottom
              ],
              stops: [0.0, 1.0],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartData {
  _ChartData(this.day, this.value);
  final String day;
  final int value;
}
