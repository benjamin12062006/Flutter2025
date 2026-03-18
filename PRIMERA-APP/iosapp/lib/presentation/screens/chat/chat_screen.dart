import 'package:flutter/material.dart';
import 'package:iosapp/domain/entities/message.dart';
import 'package:iosapp/presentation/providers/chat_provider.dart';
import 'package:iosapp/presentation/widgets/chat/his_message_bubble.dart';
import 'package:iosapp/presentation/widgets/chat/my_message_bubble.dart';
import 'package:iosapp/presentation/widgets/shared/message_field_box.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Screen'),
        centerTitle:  false,
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
          ),
          
        ),
      
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Expanded(child: ListView.builder(
              controller: chatProvider.chatScrollController,
              itemCount: chatProvider.messages.length,
              itemBuilder: (context, index){
                final message = chatProvider.messages[index];
                return (message.fromWho == FromWho.other)
                    ?  HisMessageBubble(message: message, )
                    :  MyMessageBubble( message: message,);
              },
            )),
            //caja de texto para enviar mensajes
            MessageFieldBox(
              // onValue: (value)=> chatProvider.sendMessage(value), // Metodo original
              onValue: chatProvider.sendMessage, // Metodo simplificado
            )
          ],
        ),
      ),
    );
  }
}