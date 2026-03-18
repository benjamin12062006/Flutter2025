import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:tiktok/widgets/video/video_caption.dart';
import 'package:tiktok/widgets/video/gradiente_video.dart';

class FullscreenVideo extends StatefulWidget {
  final String videoUrl;
  final String caption;

  const FullscreenVideo({
    super.key,
    required this.videoUrl,
    required this.caption,
  });

  @override
  State<FullscreenVideo> createState() => _FullscreenVideoState();
}

class _FullscreenVideoState extends State<FullscreenVideo> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  
  @override
  void initState() {
    super.initState();
    _initializeController();  
  }

  void _initializeController() async {
    _controller = VideoPlayerController.asset(widget.videoUrl);
    
    try {
      await _controller.initialize();
      _controller.setLooping(true);
      _controller.setVolume(0.0);
      _controller.play();
      
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Error inicializando video: $e');
    }
  }

  void _togglePlayPause() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video de fondo
        SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _controller.value.size.width,
              height: _controller.value.size.height,
              child: VideoPlayer(_controller),
            ),
          ),
        ),
        // Gradiente
        const GradienteVideo(),
        // GestureDetector para controlar reproducción
        GestureDetector(
          onTap: _togglePlayPause,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.transparent,
          ),
        ),
        // Indicador de play cuando está pausado
        if (!_controller.value.isPlaying)
          const Center(
            child: Icon(
              Icons.play_arrow,
              size: 80,
              color: Colors.white70,
            ),
          ),
        // Caption del video
        Positioned(
          bottom: 50,
          left: 20,
          child: VideoCaption(caption: widget.caption),
        ),
      ],
    );
  }
}
