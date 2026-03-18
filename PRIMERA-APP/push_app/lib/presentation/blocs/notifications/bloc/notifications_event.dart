part of 'notifications_bloc.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();
}

class NotificationsStatusChanged extends NotificationsEvent {
  final AuthorizationStatus status;
  NotificationsStatusChanged(this.status);
  
  @override
  List<Object?> get props => [status];
}

class NotificationTokenError extends NotificationsEvent {
  final String errorMessage;
  NotificationTokenError(this.errorMessage);
  
  @override
  List<Object?> get props => [errorMessage];
}

// todo 2: NotificationReceived # PushMessage

class NotificationReceived extends NotificationsEvent { // nuevo evento
  final PushMessage pushMessage;
  NotificationReceived(this.pushMessage);
  
  @override
  List<Object?> get props => [pushMessage]; // Agregar pushMessage a props para la comparación
}