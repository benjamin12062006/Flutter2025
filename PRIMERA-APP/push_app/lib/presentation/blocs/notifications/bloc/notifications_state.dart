part of 'notifications_bloc.dart';

sealed class NotificationsState extends Equatable {

  final AuthorizationStatus status;
  final List<dynamic> notfications;
  final String? errorMessage; // Nuevo campo para manejar errores


  const NotificationsState({
    this.status = AuthorizationStatus.notDetermined, // significa que no se ha solicitado el permiso
    this.notfications = const [], // lista vacia de notificaciones
    this.errorMessage, // error opcional
  });

  NotificationsState copyWith({
    AuthorizationStatus? status,
    List<PushMessage>? notfications, // copiamos la lista de notificaciones
    String? errorMessage, // nuevo parámetro para error
  })=>_NotificationsState(
    status: status ?? this.status,
    notfications: notfications ?? this.notfications,
    errorMessage: errorMessage ?? this.errorMessage, // copiar el error
  );

  @override
  List<Object> get props => [status, notfications, errorMessage ?? '']; // Incluir errorMessage en props
}

class _NotificationsState extends NotificationsState {
  const _NotificationsState({
    super.status,
    super.notfications,
    super.errorMessage,
  });
}
