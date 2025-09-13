import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_images.dart';

AppBar simpleAppBar({
  bool haveLeading = true,
  bool centerTitle = false,
  String? title,
  Color? bgColor,
  final Widget? leading,
  List<Widget>? actions,
}) {
  return AppBar(
    elevation: 0,
    backgroundColor: bgColor ?? kGreenColor,
    automaticallyImplyLeading: false,
    centerTitle: centerTitle,
    leading: haveLeading
        ? leading ??
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: Image.asset(
                        Assets.imagesArrowBackRounded,
                        height: 32,
                      ),
                    ),
                  ),
                ],
              )
        : null,
    title: MyText(
      text: title ?? '',
      size: 16,
      color: kWhiteColor,
      weight: FontWeight.w700,
    ),
    actions: actions,
  );
}

AppBar logoAppBar({Color? bgColor}) {
  return AppBar(
    elevation: 0,
    backgroundColor: bgColor ?? kGreenColor,
    automaticallyImplyLeading: false,
    title: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [Image.asset(Assets.imagesLogoWhite, height: 30)],
    ),
  );
}
