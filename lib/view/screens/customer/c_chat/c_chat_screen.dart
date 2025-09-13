import 'package:alpha_complete/constants/app_colors.dart';
import 'package:alpha_complete/constants/app_sizes.dart';
import 'package:alpha_complete/main.dart';
import 'package:alpha_complete/view/widget/common_image_view_widget.dart';
import 'package:alpha_complete/view/widget/custom_app_bar_widget.dart';
import 'package:alpha_complete/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';

class CChatScreen extends StatelessWidget {
  const CChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              shrinkWrap: true,
              padding: AppSizes.DEFAULT,
              physics: BouncingScrollPhysics(),
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 16),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: kOffWhiteColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: kTertiaryColor.withOpacity(0.08),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CommonImageView(
                        height: 40,
                        width: 40,
                        radius: 4,
                        url: dummyImg,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            MyText(
                              text: 'Sony Headphones',
                              size: 14,
                              weight: FontWeight.w600,
                              paddingBottom: 6,
                            ),
                            MyText(
                              text: '\$45.00',
                              size: 12,
                              color: kQuaternaryColor,
                            ),
                          ],
                        ),
                      ),
                      MyText(
                        text: 'On the way',
                        size: 12,
                        color: kPinkColor,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                ListView.separated(
                  separatorBuilder: (context, index) {
                    // Show a day separator every 3rd message for demo
                    if (index % 3 == 0 && index != 0) {
                      String dayLabel;
                      if (index == 3) {
                        dayLabel = 'Yesterday';
                      } else if (index == 6) {
                        dayLabel = 'Aug 10, 2025';
                      } else {
                        dayLabel = 'Earlier';
                      }
                      // The first separator (before index 0) is always 'Today'
                      if (index == 1) {
                        dayLabel = 'Today';
                      }
                      return Column(
                        children: [
                          SizedBox(height: 16),
                          Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: kSecondaryColor.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: MyText(
                                text: dayLabel,
                                size: 11,
                                color: kSecondaryColor,
                                weight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      );
                    }
                    return SizedBox(height: 16);
                  },
                  itemCount: 10,
                  shrinkWrap: true,
                  padding: AppSizes.ZERO,
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return _ChatBubble(
                      isMe: index == 1
                          ? true
                          : index == 2 || index == 4
                          ? false
                          : index.isEven,
                      isMention: index == 1 || index == 4,
                    );
                  },
                ),
              ],
            ),
          ),
          _SendField(),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return simpleAppBar(title: 'Mike');
  }
}

class _SendField extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSizes.DEFAULT,
      decoration: BoxDecoration(
        color: kWhiteColor,
        border: Border(
          top: BorderSide(color: kTertiaryColor.withOpacity(0.15), width: 1),
        ),
      ),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TextFormField(
                cursorColor: kTertiaryColor,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Color(0xff1E1E1E).withValues(alpha: 0.1),
                  hintText: 'Type your message...',
                  hintStyle: TextStyle(fontSize: 12, color: kHintColor),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                ),
              ),
            ),
          ),
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: kSecondaryColor,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.send, color: kPrimaryColor, size: 24),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.isMe, required this.isMention});

  final bool isMe;
  final bool isMention;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isMe
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [isMention ? _mentionBubble() : _simpleBubble()],
    );
  }

  Widget _simpleBubble() {
    return Container(
      margin: EdgeInsets.only(right: isMe ? 0 : 30, left: isMe ? 30 : 0),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isMe ? kSecondaryColor : kWhiteColor,
        boxShadow: !isMe
            ? [
                BoxShadow(
                  color: kTertiaryColor.withOpacity(0.2),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ]
            : [
                BoxShadow(
                  color: kSecondaryColor.withOpacity(0.2),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
          bottomLeft: Radius.circular(isMe ? 12 : 0),
          bottomRight: Radius.circular(isMe ? 0 : 12),
        ),
      ),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,

        children: [
          MyText(
            text: 'K, I\'m on my way',
            color: isMe ? kPrimaryColor : kTertiaryColor,
          ),
          MyText(
            paddingTop: 8,
            text: '16.50 · Read',
            size: 10,
            color: isMe ? kPrimaryColor : kTertiaryColor.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _mentionBubble() {
    return Container(
      margin: EdgeInsets.only(right: isMe ? 0 : 30, left: isMe ? 30 : 0),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isMe ? kSecondaryColor.withValues(alpha: 0.1) : kWhiteColor,
        boxShadow: !isMe
            ? [
                BoxShadow(
                  color: kTertiaryColor.withOpacity(0.2),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ]
            : [],
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
          bottomLeft: Radius.circular(isMe ? 12 : 0),
          bottomRight: Radius.circular(isMe ? 0 : 12),
        ),
      ),
      child: Column(
        crossAxisAlignment: isMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        spacing: 4,
        children: [
          IntrinsicHeight(
            child: Container(
              decoration: BoxDecoration(
                color: isMe
                    ? kSecondaryColor.withValues(alpha: 0.2)
                    : Color(0xff1E1E1E).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                spacing: 8,
                children: [
                  Container(
                    width: 4,
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(4),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(
                          paddingTop: 8,
                          size: 10,
                          text: isMe ? 'Me' : 'Username',
                          weight: FontWeight.w600,
                          color: kSecondaryColor,
                        ),
                        MyText(
                          paddingTop: 4,
                          paddingBottom: 8,
                          text: 'Can I come over?',
                          size: 10,
                          color: isMe ? kSecondaryColor : kTertiaryColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          MyText(
            paddingTop: 4,
            text: 'Of course, let me know if you\'re on your way',
            size: 13,
            color: isMe ? kSecondaryColor : kTertiaryColor,
          ),
          MyText(
            text: '16.46',
            size: 10,
            color: isMe ? kSecondaryColor : kTertiaryColor,
          ),
        ],
      ),
    );
  }
}
