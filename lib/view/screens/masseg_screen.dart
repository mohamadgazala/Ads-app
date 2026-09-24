import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/shared/widget/message_conversation_card.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';

class MassegScreen extends StatelessWidget {
  MassegScreen({super.key});

  final List<Map<String, dynamic>> _conversations = [
    {
      'name': 'خالد',
      'message': 'ما هي مساحة الحديقة الخلفية للمنزل',
      'time': 'منذ 3 دقائق',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': true,
    },
    {
      'name': 'ربيع',
      'message': 'ما هي مساحة الحديقة الخلفية للمنزل',
      'time': 'منذ 27 دقائق',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': false,
    },
    {
      'name': 'ضياء',
      'message': 'ما هي مساحة الحديقة الخلفية للمنزل',
      'time': 'منذ 10 دقائق',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': true,
    },
    {
      'name': 'بسام',
      'message': 'ما هي مساحة الحديقة الخلفية للمنزل',
      'time': 'منذ 36 دقائق',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ofwhite,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SizedBox(height: 12.h(context)),
                Text(
                  'الرسائل',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 24.sp(context),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20.h(context)),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F1F1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TextField(
                    textAlign: TextAlign.right,
                    style: TextStyle(fontFamily: 'Cairo'),
                    decoration: InputDecoration(
                      hintText: 'إبحث عن محادثة',
                      hintStyle: TextStyle(
                        fontFamily: 'Cairo',
                        color: Colors.grey,
                      ),
                      prefixIcon: Image.asset('assets/images/search-alt 1.png'),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                SizedBox(height: 20.h(context)),
                Expanded(
                  child: ListView.separated(
                    physics: BouncingScrollPhysics(),
                    itemCount: _conversations.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: 15.h(context)),
                    itemBuilder: (context, index) {
                      final item = _conversations[index];
                      return MessageConversationCard(
                        name: item['name'],
                        lastMessage: item['message'],
                        time: item['time'],
                        avatarAsset: item['avatar'],
                        isUnread: item['isUnread'],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
