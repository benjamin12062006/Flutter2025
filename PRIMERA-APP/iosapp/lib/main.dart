import 'package:flutter/material.dart';
import 'package:iosapp/config/theme/app_theme.dart';
import 'package:iosapp/presentation/providers/chat_provider.dart';
import 'package:iosapp/presentation/screens/chat/chat_screen.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ChatProvider(),)
      ],
      child: MaterialApp(
        title: 'Material App',
        theme: AppTheme(selectedColorIndex: 1).theme(),
        home: const  ChatScreen()
      ),
    );
  }
}

