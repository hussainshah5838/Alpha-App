import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/controller/auth_controller.dart';
import 'package:alpha_complete/view/widget/headings_widget.dart';
import 'package:alpha_complete/view/widget/my_button_widget.dart';
import 'package:alpha_complete/view/widget/my_text_field_widget.dart';
import 'package:alpha_complete/view/widget/snakbar.dart';
import 'package:flutter/material.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          AuthHeading(
            title: 'Forgot your ',
            targetText: 'password?',
            subTitle:
                'Forgot your password? No worries! Enter your email below to receive a reset link.',
          ),
          MyTextField(
            controller: emailController,
            marginBottom: 30,
            labelText: 'Email Address',
            hintText: 'example@domain.com',
            onChanged: (_) {},
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        color: Colors.transparent,
        child: Padding(
          padding: AppSizes.DEFAULT,
          child: MyButton(buttonText: 'Send Reset Link', onTap: () async{
            final _email=emailController.text.trim();
             if(emailController.text.isEmpty){
              showToast("Please enter your email");
              return;
             }
            final result = await  AuthController.find.forgetPassword(email:_email);
            if(result!=false){
            }
          }),
        ),
      ),
    );
  }
}
