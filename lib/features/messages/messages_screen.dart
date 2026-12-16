import 'package:Ads_app/core/extensions/responsive_extension.dart';
import 'package:Ads_app/core/theme/app_theme_colors.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:Ads_app/shared/widgets/message_conversation_card.dart';
import 'package:flutter/material.dart';

class MessagesScreen extends StatelessWidget {
  MessagesScreen({super.key});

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
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.backgroundSoft,
      body: SafeArea(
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
                  color: colors.textPrimary,
                ),
              ),
              SizedBox(height: 20.h(context)),
              Container(
                decoration: BoxDecoration(
                  color: colors.inputFill,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: colors.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: translation('search_conversation_hint'),
                    hintStyle: TextStyle(
                      fontFamily: 'Cairo',
                      color: colors.textSecondary,
                    ),
                    prefixIcon: Image.asset('assets/images/search-alt 1.png'),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 20.h(context)),
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _conversations.length,
                  separatorBuilder: (_, __) => SizedBox(height: 15.h(context)),
                  itemBuilder: (context, index) {
                    final item = _conversations[index];
                    return MessageConversationCard(
                      name: item['name'] as String,
                      lastMessage: item['message'] as String,
                      time: item['time'] as String,
                      avatarAsset: item['avatar'] as String,
                      isUnread: item['isUnread'] as bool,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
