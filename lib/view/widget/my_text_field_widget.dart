import 'package:alpha_complete/constants/app_fonts.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import 'my_text_widget.dart';

// ignore: must_be_immutable
class MyTextField extends StatefulWidget {
  MyTextField({
    Key? key,
    this.controller,
    this.hintText,
    this.labelText,
    this.outerLabel,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 16.0,
    this.maxLines = 1,
    this.labelSize,
    this.prefix,
    this.suffix,
    this.isReadOnly,
    this.onTap,
  }) : super(key: key);

  String? labelText, hintText, outerLabel;
  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  bool? isObSecure, isReadOnly;
  double? marginBottom;
  int? maxLines;
  double? labelSize;
  Widget? prefix, suffix;
  final VoidCallback? onTap;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: widget.marginBottom!),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.outerLabel != null)
            MyText(
              paddingBottom: 6,
              text: widget.outerLabel ?? '',
              size: 12,
              weight: FontWeight.bold,
            ),
          Focus(
            onFocusChange: (focus) {
              setState(() {
                isFocused = focus;
              });
            },
            child: TextFormField(
              onTap: widget.onTap,
              textAlignVertical: widget.prefix != null || widget.suffix != null
                  ? TextAlignVertical.center
                  : null,
              cursorColor: kSecondaryColor,
              maxLines: widget.maxLines,
              readOnly: widget.isReadOnly ?? false,
              controller: widget.controller,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.next,
              obscureText: widget.isObSecure!,
              obscuringCharacter: '*',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: kTertiaryColor,
              ),
              decoration: InputDecoration(
                labelText: widget.labelText ?? null,
                labelStyle: TextStyle(
                  fontSize: 12,
                  color: isFocused ? kSecondaryColor : kQuaternaryColor,
                ),
                filled: true,
                fillColor: kFillColor,
                prefixIcon: widget.prefix,
                suffixIcon: widget.suffix,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: widget.maxLines! > 1 ? 15 : 0,
                ),
                hintText: widget.hintText,
                hintStyle: TextStyle(
                  fontSize: 14,
                  color: kHintColor,
                  fontWeight: FontWeight.w500,
                ),
                border: InputBorder.none,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: kBorderColor, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: kSecondaryColor, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class SimpleTextField extends StatelessWidget {
  SimpleTextField({
    Key? key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 12.0,
    this.maxLines = 1,
    this.isReadOnly,
    this.onTap,
  }) : super(key: key);

  String? hintText;
  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  bool? isObSecure, isReadOnly;
  double? marginBottom;
  int? maxLines;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom!),
      child: TextFormField(
        onTap: onTap,
        cursorColor: kTertiaryColor,
        maxLines: maxLines,
        readOnly: isReadOnly ?? false,
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.next,
        obscureText: isObSecure!,
        obscuringCharacter: '*',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: kTertiaryColor,
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: kQuaternaryColor.withOpacity(0.05),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 15,
            vertical: maxLines! > 1 ? 15 : 0,
          ),
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14, color: kHintColor),
          border: InputBorder.none,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kBorderColor, width: 1),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: kGreenColor, width: 1),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: InputBorder.none,
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class PhoneField extends StatefulWidget {
  PhoneField({
    Key? key,
    this.controller,
    this.onChanged,
    this.marginBottom = 16.0,
  }) : super(key: key);

  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  double? marginBottom;

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  String countryFlag = '🇺🇸';
  String countryCode = '1';
  bool isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Focus(
              onFocusChange: (focus) {
                setState(() {
                  isFocused = focus;
                });
              },
              child: TextFormField(
                cursorColor: kGreenColor,
                controller: widget.controller,
                onChanged: widget.onChanged,
                textInputAction: TextInputAction.next,
                style: TextStyle(
                  fontSize: 14,
                  color: kTertiaryColor,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: isFocused
                      ? kQuaternaryColor.withOpacity(0.05)
                      : kWhiteColor,
                  prefixIcon: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        paddingLeft: 15,
                        paddingRight: 10,
                        onTap: () {
                          showCountryPicker(
                            context: context,
                            countryListTheme: CountryListThemeData(
                              flagSize: 25,
                              backgroundColor: kPrimaryColor,
                              textStyle: TextStyle(
                                fontSize: 14,
                                color: kTertiaryColor,
                                fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                              ),
                              bottomSheetHeight: 500,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(25.0),
                                topRight: Radius.circular(25.0),
                              ),
                              searchTextStyle: TextStyle(
                                fontSize: 14,
                                color: kTertiaryColor,
                                fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                              ),
                              inputDecoration: InputDecoration(
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15,
                                ),
                                fillColor: kWhiteColor,
                                filled: true,
                                hintText: 'Search',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: kHintColor,
                                  fontFamily: AppFonts.PLUS_JAKARTA_SANS,
                                ),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                focusedErrorBorder: InputBorder.none,
                              ),
                            ),
                            onSelect: (Country country) {
                              setState(() {
                                countryFlag = country.flagEmoji;
                                countryCode = country.countryCode;
                              });
                            },
                          );
                        },
                        text: '${countryFlag} +${countryCode}',
                        size: 14,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 15),
                  hintText: '000 000 0000',
                  hintStyle: TextStyle(fontSize: 14, color: kHintColor),
                  border: InputBorder.none,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kGreenColor, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: kGreenColor, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  CustomTextField({
    Key? key,
    this.controller,
    this.hintText,
    this.labelText,
    this.onChanged,
    this.isObSecure = false,
    this.marginBottom = 16.0,
    this.maxLines = 1,
    this.labelSize,
    this.prefix,
    this.suffix,
    this.isReadOnly,
    this.onTap,
  }) : super(key: key);

  String? hintText, labelText;
  TextEditingController? controller;
  ValueChanged<String>? onChanged;
  bool? isObSecure, isReadOnly;
  double? marginBottom;
  int? maxLines;
  double? labelSize;
  Widget? prefix, suffix;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom!),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (labelText != null)
            MyText(
              text: labelText ?? '',
              size: labelSize ?? 12,
              paddingBottom: 6,
              weight: FontWeight.bold,
            ),
          TextFormField(
            onTap: onTap,
            textAlignVertical: prefix != null || suffix != null
                ? TextAlignVertical.center
                : null,
            cursorColor: kSecondaryColor,
            maxLines: maxLines,
            readOnly: isReadOnly ?? false,
            controller: controller,
            onChanged: onChanged,
            textInputAction: TextInputAction.next,
            obscureText: isObSecure!,
            obscuringCharacter: '*',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: kTertiaryColor,
            ),
            decoration: InputDecoration(
              fillColor: kWhiteColor,
              filled: true,
              prefixIcon: prefix,
              suffixIcon: suffix,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15,
                vertical: maxLines! > 1 ? 15 : 0,
              ),
              hintText: hintText,
              hintStyle: TextStyle(fontSize: 14, color: kHintColor),
              border: InputBorder.none,
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kBorderColor, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kBorderColor, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              errorBorder: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }
}
