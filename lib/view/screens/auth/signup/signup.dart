import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_images.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/controller/auth_controller.dart';
import 'package:alpha_complete/view/screens/auth/login.dart';
import 'package:alpha_complete/view/screens/auth/signup/otp_verification.dart';
import 'package:alpha_complete/view/widget/headings_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:alpha_complete/view/widget/snakbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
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
                  subTitle: 'Create your account to get started!',
                ),
                MyTextField(labelText: 'Full Name',controller: _nameController),
                MyTextField(labelText: 'Email',controller: _emailController),
                MyTextField(labelText: 'Phone Number',controller: _phoneController),
                MyTextField(
                  marginBottom: 30,
                  isObSecure: _obscureText,
                  labelText: 'Password',
                  hintText: '*************',controller: _passwordController,
                  suffix: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                   InkWell(onTap: () => setState(() {_obscureText = !_obscureText;}),
                        child: Icon(_obscureText?Iconsax.eye_slash_copy:Iconsax.eye_copy, size: 20,color: kHintColor,)),
                    ],
                  ),
                ),
               GetBuilder<AuthController>(
                  builder: (controller) {
                    return MyButton(
                      buttonText: 'Create Account',
                      onTap: () async{
                        final username = _nameController.text.trim();
                        final email = _emailController.text.trim();
                        final password = _passwordController.text.trim();
                        if (username.isEmpty || email.isEmpty || password.isEmpty) {
                          showToast('Please fill in all fields');
                          return;
                        }
                        final result = await controller.register(username: username, email: email, password: password);
                        if (result == false) {
                          return;
                        } 
                        Get.to(() => OtpVerification(email: email, password:password, name:username, otp: controller.accountActionResponse?.otp??0));
                      },
                    );
                  }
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
                MyText(text: 'Already have an account? '),
                MyText(
                  text: 'Login',
                  weight: FontWeight.w600,
                  color: kPinkColor,
                  onTap: () {
                    Get.offAll(() => Login());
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
