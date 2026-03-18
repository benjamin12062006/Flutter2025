import 'package:flutter/material.dart';

class VideoCaption extends StatelessWidget {
  final String caption;

  const VideoCaption({
    super.key, 
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textTitle = Theme.of(context).textTheme.titleLarge;

    return SizedBox(
      width: size.width * 0.6,
      child: Text(
        caption, 
        maxLines: 2,
        style: textTitle?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          shadows: [
            const Shadow(
              offset: Offset(1.0, 1.0),
              blurRadius: 3.0,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}
