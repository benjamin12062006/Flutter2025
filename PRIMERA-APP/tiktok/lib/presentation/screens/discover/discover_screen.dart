import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tiktok/presentation/provider/discover_provider.dart';
import 'package:tiktok/widgets/shared/video_scrolbar.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final discoverProvaider = context.watch<DiscoverProvider>();

    return Scaffold(
      body: discoverProvaider.initialLoading
        ? const Center(
            child: CircularProgressIndicator(),
          )
        : VideoScrollbar(
            videoPosts: discoverProvaider.videoPosts, // Pasar la lista completa
        )

    );
  }
}
