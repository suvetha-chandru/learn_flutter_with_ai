import 'package:flutter/material.dart';
import 'package:learn_flutter_with_ai/models/module_modle.dart';
import 'package:lottie/lottie.dart'; // for animations
import 'package:video_player/video_player.dart'; // for videos
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class LessonScreen extends StatelessWidget {
  final Lesson lesson;

  const LessonScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final bool isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final List<Color> appBarGradientColors = isDarkTheme
        ? [const Color(0xFF7B61AF), const Color(0xFF4B2C6B)]
        : [const Color(0xFFAD8FE8), const Color(0xFFD6B4FE)];
    final List<Color> backgroundGradientColors = isDarkTheme
        ? [const Color(0xFF231B2D), const Color(0xFF3B2C4A)]
        : [const Color(0xFFDCC0F9), const Color(0xFFF3E6FF)];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: backgroundGradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Gradient AppBar
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: appBarGradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        lesson.title,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              // Lesson content (dynamic blocks)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: lesson.blocks.map((block) {
                        switch (block.type) {
                          case "text":
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                block.content,
                                style: const TextStyle(fontSize: 16),
                              ),
                            );
                          case "image":
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(child: Image.asset(block.content)),
                            );
                          case "video":
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: AspectRatio(
                                  aspectRatio: 16 / 9,
                                  child: VideoPlayerWidget(url: block.content),
                                ),
                              ),
                            );
                          case "animation":
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: Lottie.asset(block.content, height: 200),
                              ),
                            );
                          case "code":
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.black87,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    block.content,
                                    style: const TextStyle(
                                      fontFamily: "monospace",
                                      fontSize: 14,
                                      color: Colors.greenAccent,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          default:
                            return const SizedBox.shrink();
                        }
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String url;
  const VideoPlayerWidget({super.key, required this.url});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  YoutubePlayerController? _ytController;
  VideoPlayerController? _videoController;

  bool get isYoutube =>
      widget.url.contains("youtube.com") || widget.url.contains("youtu.be");

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    // Initialize YouTube or video player
    if (isYoutube) {
      final videoId = YoutubePlayerController.convertUrlToId(widget.url);
      if (videoId != null) {
        setState(() {
          _ytController = YoutubePlayerController.fromVideoId(
            videoId: videoId,
            autoPlay: true,
            params: const YoutubePlayerParams(
              showControls: true,
              showFullscreenButton: true,
            ),
          );
        });
      }
    } else {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.url))
        ..initialize().then((_) {
          if (mounted) setState(() {});
          _videoController?.play();
        });
    }
  }

  @override
  void dispose() {
    _ytController?.close();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isYoutube) {
      if (_ytController != null) {
        return YoutubePlayer(controller: _ytController!, aspectRatio: 16 / 9);
      } else {
        // Show loading indicator while initializing YouTube player
        return const Center(child: CircularProgressIndicator());
      }
    } else if (_videoController != null &&
        _videoController!.value.isInitialized) {
      return AspectRatio(
        aspectRatio: _videoController!.value.aspectRatio,
        child: Center(child: VideoPlayer(_videoController!)),
      );
    } else {
      // Show loading indicator while initializing video player
      return const Center(child: CircularProgressIndicator());
    }
  }
}
