import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:push_app/presentation/blocs/notifications/bloc/notifications_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      appBar: AppBar(
        title: context.select(
          (NotificationsBloc bloc) => Text('Push App - ${bloc.state.status}', style: TextStyle(fontSize: 15),),
        ),
        actions: [
          IconButton(
            onPressed: () {
              context.read<NotificationsBloc>()
                  .requestPermission(); // solicita el permiso
            },
            icon: const Icon(Icons.settings),
          )

        ],
      ),
      body: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = context.watch<NotificationsBloc>().state.notfications;
    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder: (BuildContext context, int index) {
        final notification = notifications[index];
        return ListTile(
          title: Text(notification.title ?? 'No Title'),
          subtitle: Text(notification.body ?? 'No Body'),
          leading: notification.imageUrl != null
              ? Image.network(notification.imageUrl!)
              : null,
          onTap: () {
            context.push('/details/${notification.messageId}'); // Navegar a la pantalla de detalles con el ID del mensaje
          },
        );
      },
    );
  }
}