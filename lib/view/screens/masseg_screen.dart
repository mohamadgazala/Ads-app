import 'package:flutter/material.dart';
import 'package:Ads_app/core/colors/app_colors.dart';
import 'package:Ads_app/shared/widget/message_conversation_card.dart';
import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

class MassegScreen extends StatelessWidget {
  MassegScreen({super.key});

  final List<Map<String, dynamic>> _conversations = [
    {
      'name': 'Khaled',
      'message': 'What is the backyard area of the house?',
      'time': '3 minutes ago',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': true,
    },
    {
      'name': 'Rabee',
      'message': 'What is the backyard area of the house?',
      'time': '27 minutes ago',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': false,
    },
    {
      'name': 'Diaa',
      'message': 'What is the backyard area of the house?',
      'time': '10 minutes ago',
      'avatar': 'assets/images/mainImages/avatar1.png',
      'isUnread': true,
    },
    {
      'name': 'Bassam',
      'message': 'What is the backyard area of the house?',
      'time': '36 minutes ago',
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
                  translation('messages_title'),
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
                      hintText: translation('search_conversation_hint'),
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
                    separatorBuilder: (_, _) =>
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
