import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/controller/auth_controller.dart';
import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/view/screens/auth/login.dart';
import 'package:alpha_complete/view/widget/headings_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../../../constants/app_fonts.dart';

class OtpVerification extends StatefulWidget {
final String email;
final String password;
final String name;
final int otp;
  const OtpVerification({super.key, required this.email, required this.password, required this.name, required this.otp});

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final TextEditingController _otpController = TextEditingController();
  @override
void initState() {
  super.initState();
  _otpController.text = widget.otp.toString();
}
  @override
  Widget build(BuildContext context) {
    final DEFAULT_THEME = PinTheme(
      width: 47,
      height: 56,
      margin: EdgeInsets.zero,
      textStyle: TextStyle(
        fontSize: 16,
        height: 0.0,
        fontWeight: FontWeight.bold,
        color: kTertiaryColor,
        fontFamily: AppFonts.PLUS_JAKARTA_SANS,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 1.0, color: kBorderColor),
        color: kPrimaryColor,
      ),
    );
    return Scaffold(
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          AuthHeading(
            title: 'OTP ',
            targetText: 'Verification',
            subTitle: 'Enter OTP sent to your number to verify your account.',
          ),
          Pinput(
            controller: _otpController,
            length: 6,
            onChanged: (value) {},
            pinContentAlignment: Alignment.center,
            defaultPinTheme: DEFAULT_THEME,
            focusedPinTheme: DEFAULT_THEME.copyWith(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(width: 1.0, color: kSecondaryColor),
                color: kSecondaryColor.withValues(alpha: 0.1),
              ),
            ),
            submittedPinTheme: DEFAULT_THEME.copyWith(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(width: 1.0, color: kSecondaryColor),
                color: kSecondaryColor.withValues(alpha: 0.1),
              ),
            ),
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            onCompleted: (pin) => print(pin),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyText(text: '00:58 '),
              MyText(
                text: 'Resend',
                color: kPinkColor,
                onTap: () {},
                weight: FontWeight.w600,
              ),
            ],
          ),
          SizedBox(height: 24),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        color: Colors.transparent,
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: MyButton(
            buttonText: 'Confirm',
            onTap: ()async {
              final userController = Get.find<UserController>();

             final result = await AuthController.find.verifyOtp(
                email: widget.email,
                otp: int.parse(_otpController.text.trim()),
                password: widget.password,
                name: widget.name,
                role: userController.userType
              );
              if(result==true){
               Get.offAll(() => Login());
              }
            },
          ),
        ),
      ),
    );
  }
}
