import 'package:flutter/material.dart';
import 'package:tiktok/domain/entities/video_post.dart';
import 'package:tiktok/widgets/video/video_btn.dart';
import 'package:tiktok/widgets/video/fullscreen_video.dart'; // Actualizar importación

class VideoScrollbar extends StatelessWidget {
  final List<VideoPost> videoPosts;

  const VideoScrollbar({super.key, required this.videoPosts});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.vertical,
      physics: const BouncingScrollPhysics(),
      itemCount: videoPosts.length,
      itemBuilder: (context, index) {
        final videoPost = videoPosts[index];
        return Stack(
          children: [
            // Video de pantalla completa
            SizedBox.expand(
              child: FullscreenVideo(
                videoUrl: videoPost.videoUrl,
                caption: videoPost.name,
              ),
            ),
            // Botones de interacción
            Positioned(
              bottom: 40,
              right: 20,
              child: VideoButton(videoButtons: videoPost),
            ),
          ],
        );
      },
    );
  }
}
