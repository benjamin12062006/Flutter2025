import 'package:tiktok/domain/entities/video_post.dart';

class LocalVideoModel {
  final String name;
  final String videoUrl;
  final int likes;
  final int views;

  const LocalVideoModel({
    required this.name,
    required this.videoUrl,
    this.likes = 0,
    this.views = 0,
  });

  // Constructor para convertir de Map a LocalVideoModel
  factory LocalVideoModel.fromMap(Map<String, dynamic> json) => LocalVideoModel(
        name: json['name'] ?? 'No Name',
        videoUrl: json['videoUrl'],
        likes: json['likes'] ?? 0,
        views: json['views'] ?? 0,
      );

  // Método para convertir LocalVideoModel a VideoPost
  VideoPost toVideoPostEntity() => VideoPost(
        name: name,
        videoUrl: videoUrl,
        likes: likes,
        views: views,
      );

  // Implementación del método fromJson
  factory LocalVideoModel.fromJson(Map<String, dynamic> json) => LocalVideoModel.fromMap(json);
}
