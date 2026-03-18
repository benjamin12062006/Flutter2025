class PushMessage {
  final String? messageId;
  final String? title;
  final String? body;
  final String? data;
  final DateTime? sentDate;
  final String? imageUrl;

  PushMessage({
    this.title,
    this.body,
    this.data,
    this.messageId,
    this.sentDate,
    this.imageUrl,
  });

  // Opcional: Añadir un factory constructor fromJson si se planea deserializar desde FCM

  @override
  String toString() {
    return '''
      PushMessage(
        title: $title,
        body: $body,
        data: $data,
        messageId: $messageId,
        sentDate: $sentDate,
        imageUrl: $imageUrl,
      )
    ''';
  }
}