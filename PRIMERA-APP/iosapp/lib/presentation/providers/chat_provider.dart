import 'package:flutter/material.dart';
import 'package:iosapp/config/helpers/answer_yesNo.dart';
import 'package:iosapp/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {
  final ScrollController chatScrollController = ScrollController();

  List<Message> messages = [
    Message(text: 'Hola, ¿cómo estás?', fromWho: FromWho.other),
    Message(text: 'Bien!!, y tú?', fromWho: FromWho.me),
    Message(
      text: 'Muy bien, gracias. ¿Qué tal tu día?',
      fromWho: FromWho.other,
    ),
    Message(
      text: 'Bastante ocupado, pero productivo. ¿Y el tuyo?',
      fromWho: FromWho.me,
    ),
  ];

  Future<void> sendMessage(String text) async {
    /* 
      Llamadas a APIs HTTP
      Lectura/escritura de ficheros
      Consultas a bases de datos locales
      Cualquier tarea que requiera tiempo y no quieras bloquear la UI en Flutter.
    */
    if (text.trim().isEmpty) return; // Evita mensajes vacíos
    
    final newMessage = Message(text: text, fromWho: FromWho.me);
    messages.add(newMessage);

    if(text.endsWith('?')) {
      await herReply();      
    }

    notifyListeners();
    moveScrollToBottom();
  }


  Future<void> herReply() async{
    final herMessage = await GetYesNoAnswer().getAnswer();

    messages.add(herMessage);
    notifyListeners();
    moveScrollToBottom();


  }


  void moveScrollToBottom() {
    // Cambié de Future<void> a void
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chatScrollController.hasClients) {
        chatScrollController.animateTo(
          chatScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300), // Reducí el tiempo
          curve: Curves.easeOut,
        );
      }
    });
  }
}
