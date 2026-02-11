import 'package:flutter/material.dart';
import 'overlay_content.dart';

class ScrollyCanvas extends StatefulWidget {
  const ScrollyCanvas({super.key});

  @override
  State<ScrollyCanvas> createState() => _ScrollyCanvasState();
}

class _ScrollyCanvasState extends State<ScrollyCanvas> {
  final ScrollController _scrollController = ScrollController();
  final int totalFrames = 90;

  @override
  void didChangeDependencies() {
    for (int i = 0; i < totalFrames; i++) {
      precacheImage(
        AssetImage(
          'assets/sequence/frame_${i.toString().padLeft(3, '0')}.webp',
        ),
        context,
      );
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedBuilder(
          animation: Scrollable.of(context)?.position ?? _scrollController,
          builder: (context, child) {
            double maxScroll =
                Scrollable.of(context)?.position.maxScrollExtent ?? 1;

            double offset =
                Scrollable.of(context)?.position.pixels ?? 0;

            double scrollPercent = offset / maxScroll;

            int currentFrame =
            (scrollPercent * (totalFrames - 1)).clamp(0, totalFrames - 1).toInt();

            return Positioned.fill(
              child: Image.asset(
                'assets/sequence/frame_${currentFrame.toString().padLeft(3, '0')}.webp',
                fit: BoxFit.cover,
              ),
            );
          },
        ),
        const OverlayContent(),
      ],
    );
  }
}
