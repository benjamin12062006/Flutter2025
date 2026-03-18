import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:push_app/config/local_notification/local_notification.dart';
import 'package:push_app/domain/entities/push_message.dart';
import 'package:push_app/firebase_options.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';


Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  await Firebase.initializeApp();

  // print("Handling a background message: ${message.messageId}");
}



class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  final Future<void> Function()? requestAndroidPermission;
  final void Function({
    required int id,
    String? title,
    String? body,
    String? data,
  })? showLocalNotificationWithSound;

  NotificationsBloc(this.requestAndroidPermission, this.showLocalNotificationWithSound) : super(const _NotificationsState()) {

    on<NotificationsStatusChanged>(_NotificationStatusChanged);
    on<NotificationReceived>(_NotificationReceived); // nuevo evento
    // todo 3: crear el lisener # _onPushMessageReceived
    // Inicializar Firebase
    _initialStatusCheck();
    // Handle background messages
    _onBackgroundMessage();


  }


  static Future<void> initializeFirebaseNotifications() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

  }
  void _NotificationReceived(NotificationReceived event, Emitter<NotificationsState> emit) {
    emit( // emitimos un nuevo estado
      state.copyWith( // crear una nueva instancia del estado
        notfications: [event.pushMessage, ...state.notfications] // agregar la nueva notificación al inicio de la lista
      )
    );
  }

  void _NotificationStatusChanged(NotificationsStatusChanged event, Emitter<NotificationsState> emit) { // handler del evento
    emit(
      state.copyWith( // crear una nueva instancia del estado
        status: event.status, // actualizar el status con el nuevo valor
      )
    );
    _getFCMToken();
  }

  void _getFCMToken() async {
    final settings = await messaging.getNotificationSettings();
    if (settings.authorizationStatus != AuthorizationStatus.authorized) return; // si no está autorizado, salir
    final fcmToken = await messaging.getToken(); // obtener el token FCM
    print('FCM Token: $fcmToken');
  }

  void _initialStatusCheck() async {
    final settings = await messaging.getNotificationSettings(); // obtener los ajustes de notificaciones
    add(NotificationsStatusChanged(settings.authorizationStatus)); // disparar el evento con el status actual
  }

  void handleRemoteMessage(RemoteMessage message){
    // print('Got a message whilst in the foreground!');
    // print('Message data: ${message.data}');
    if (message.notification == null) return;
    // print('Message also contained a notification: ${message.notification}');

    final messageId = message.messageId?.replaceAll(':', '').replaceAll('%', '') ?? '';

    final pushMessage = PushMessage(
      messageId: messageId,
      title: message.notification?.title,
      body: message.notification?.body,
      data: message.data.isNotEmpty ? message.data.toString() : null,
      sentDate: message.sentTime,
      imageUrl: message.notification?.android?.imageUrl ?? message.notification?.apple?.imageUrl,
    );
    // print('New Push Message: $pushMessage');
    // todo 1: add new event
    if(showLocalNotificationWithSound != null){
      showLocalNotificationWithSound!(
        id: pushMessage.messageId.hashCode,
        title: pushMessage.title,
        body: pushMessage.body,
        data: pushMessage.messageId,
      );
    }
    print('New Push Message: $pushMessage');
    add(NotificationReceived(pushMessage));

  }

  void _onBackgroundMessage(){
    FirebaseMessaging.onMessage.listen(handleRemoteMessage);
  }

  void requestPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: true,
      provisional: false,
      sound: true,
    );
    // solicitar permisos en android para local notifications
    if(requestAndroidPermission != null){
      await requestAndroidPermission!();
    }
    // await LocalNotificationPermissions().requestAndroidPermission();

    add(NotificationsStatusChanged(settings.authorizationStatus));
  }
  PushMessage? getMessageId(String pushMessageId){
    final exist = state.notfications.any((elment)=> elment.messageId == pushMessageId); // verificar si existe el mensaje con el ID dado
    if(!exist) return null;
    return state.notfications.firstWhere((elemtn)=> elemtn.messageId == pushMessageId); // buscar y retornar el mensaje con el ID dado
  }
}

