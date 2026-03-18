import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:push_app/config/router/app_router.dart';

class LocalNotificationPermissions {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> requestAndroidPermission() async {
    // Nota: Esto requiere que el plugin haya sido inicializado previamente.
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> initialLocalNotifications() async {
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin(); // instancia del plugin

    const initializationSettingsAndroid = AndroidInitializationSettings('app_icon');

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      // onDidReceiveBackgroundNotificationResponse:
      onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
    );
  }

  static Future<void> showLocalNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    const androidNotificationDetails = AndroidNotificationDetails(
      'high_importance_channel', // channel id
      'Notificaciones Importantes', // channel name
      channelDescription: 'Canal para notificaciones que aparecen en pantalla',
      importance: Importance.high, // Prioridad ALTA
      priority: Priority.high, // Prioridad ALTA
      playSound: true,
      enableVibration: true,
      showWhen: true,
      // Configuración para heads-up notification
      setAsGroupSummary: false,
      fullScreenIntent: true, // Intento de pantalla completa
      visibility: NotificationVisibility.public,
    );

    const notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      notificationDetails,
    );
  }

  static void showLocalNotificationWithSound({
    required int id,
    String? title,
    String? body,
    String? data,
  }) {
    const androidDetails = AndroidNotificationDetails(
      'channelId',
      'channelName',
      playSound: true,
      sound: RawResourceAndroidNotificationSound('notification'),
      priority: Priority.high,
      importance: Importance.max,
      ticker: 'ticker',
      channelShowBadge: true,
    );
    const notificationDetails = NotificationDetails(android: androidDetails);
    final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    flutterLocalNotificationsPlugin.show(id, title, body, notificationDetails, payload: data);
  }

  static void onDidReceiveNotificationResponse(NotificationResponse response){
    print(response);
    appRouter.push('/details/${response.payload}');
  }

}
