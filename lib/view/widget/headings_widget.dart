import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import 'my_text_widget.dart';

class AuthHeading extends StatelessWidget {
  const AuthHeading({
    super.key,
    required this.title,
    required this.subTitle,
    this.marginTop,
    this.targetText = '',
  });
  final String? title;
  final String? subTitle;
  final double? marginTop;
  final String targetText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 50),
        Image.asset(Assets.imagesLogo, height: 50),
        Padding(
          padding: EdgeInsets.only(
            top: marginTop ?? 40,
            bottom: subTitle!.isEmpty ? 24 : 6,
          ),
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                color: kTertiaryColor,
              ),
              children: [
                TextSpan(text: title ?? ''),
                if (targetText.isNotEmpty)
                  TextSpan(
                    text: targetText,
                    style: TextStyle(color: kSecondaryColor),
                  ),
              ],
            ),
          ),
        ),
        if (subTitle!.isNotEmpty)
          MyText(
            text: subTitle ?? '',
            size: 14,
            lineHeight: 1.5,
            paddingBottom: 24,
            color: kTertiaryColor.withValues(alpha: 0.8),
          ),
      ],
    );
  }
}
