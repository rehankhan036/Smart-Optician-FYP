import 'package:flutter/material.dart';

class ChatScreenWithUser extends StatelessWidget {
  static const String routeName = 'chat_screen';
  final String? receiverName;
  final dynamic receiverId;

  const ChatScreenWithUser({Key? key, this.receiverId, this.receiverName})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(receiverName ?? 'Chat')),
      body: const Center(
        child: Text('Chat and audio recording are not available on web.'),
      ),
    );
  }
}
