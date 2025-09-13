import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/controller/auth_controller.dart';
import 'package:alpha_complete/controller/user_controller.dart';
import 'package:alpha_complete/view/screens/auth/forgot_password/forgot_password.dart';
import 'package:alpha_complete/view/screens/auth/signup/signup.dart';
import 'package:alpha_complete/view/screens/bottom_nav_bar/customer_nav_bar.dart';
import 'package:alpha_complete/view/screens/seller/create_store/create_store.dart';
import 'package:alpha_complete/view/widget/headings_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/snakbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
   bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: AppSizes.DEFAULT,
              physics: BouncingScrollPhysics(),
              children: [
                AuthHeading(
                  title: 'Login to your ',
                  targetText: 'account!',
                  subTitle: 'Enter your credentials to continue!',
                ),

                MyTextField(labelText: 'Email',controller: _emailController),
                MyTextField(
                  controller: _passwordController,
                  marginBottom: 10,
                  isObSecure: _obscureText,
                  labelText: 'Password',
                  hintText: '*************',
                  suffix: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(onTap: () => setState(() {_obscureText = !_obscureText;}),
                        child: Icon(_obscureText?Iconsax.eye_slash_copy:Iconsax.eye_copy, size: 20,color: kHintColor,)),
                    ],
                  ),
                ),
                MyText(
                  onTap: () {
                    Get.to(() => ForgotPassword());
                  },
                  paddingBottom: 30,
                  text: 'Forgot Password?',
                  size: 12,
                  color: kPinkColor,
                  weight: FontWeight.w600,
                  textAlign: TextAlign.end,
                ),
                MyButton(
                  buttonText: 'Login',
                  onTap: ()async {
                    final email = _emailController.text.trim();
                    final password = _passwordController.text.trim();
                    if (email.isEmpty || password.isEmpty) {
                      showToast('Please fill in all fields');
                      return;
                    }
                 final result = await AuthController.find.loginUser(email: email, password: password);
                    if(result==true){
                    Get.find<UserController>().userType==UserType.customer?  Get.to(() => CustomerNavBar()):  Get.to(() =>CreateStore());;;
                    }
                    // Get.to(() => OtpVerification(email: '', password: '', name: '', otp: 0));
                  },
                ),
                SizedBox(height: 22),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: Divider(
                        color: kTertiaryColor.withValues(alpha: 0.8),
                        height: 1,
                      ),
                    ),
                    MyText(text: 'Or continue with', size: 12),
                    Expanded(
                      child: Divider(
                        color: kTertiaryColor.withValues(alpha: 0.8),
                        height: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 22),
                Row(
                  spacing: 8,
                  children: [
                    ...[
                      Assets.imagesGoogle,
                      Assets.imagesFacebook,
                      Assets.imagesApple,
                    ].map(
                      (image) =>
                          Expanded(child: Image.asset(image, height: 48)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: AppSizes.DEFAULT,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyText(text: 'Don\'t have an account? '),
                MyText(
                  text: 'Sign up',
                  weight: FontWeight.w600,
                  color: kPinkColor,
                  onTap: () {
                    Get.offAll(() => Signup());
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
