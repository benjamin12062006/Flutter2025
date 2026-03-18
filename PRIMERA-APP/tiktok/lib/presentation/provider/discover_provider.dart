import 'package:flutter/material.dart';
import 'package:tiktok/domain/entities/video_post.dart';
import 'package:tiktok/domain/repositories/video_posts_repository.dart';

class DiscoverProvider with ChangeNotifier {

  final VideoPostsRepository videoPostsRepository;

  bool initialLoading = true;
  List<VideoPost> videoPosts = [];

  DiscoverProvider({
    required this.videoPostsRepository
  });

  Future<void> loadNextPage() async {
    try {
      // Simula una carga de datos desde una fuente externa
      // await Future.delayed(const Duration(seconds: 2));
      final newVideosData = await videoPostsRepository.getTrendingVideosByPage(1);

      videoPosts.addAll(newVideosData); // Agrega los nuevos videos a la lista existente
      initialLoading = false;
      notifyListeners(); // Notifica a los oyentes que el estado ha cambiado
    } catch (e, stackTrace) {
      debugPrint('Error en loadNextPage: $e');
      debugPrint('StackTrace: $stackTrace');
    }
  }
}
