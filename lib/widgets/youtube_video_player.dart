import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/video_model.dart';

class YouTubeVideoPlayer extends StatefulWidget {
  final VideoModel video;
  final bool showFullControls;
  final bool autoPlay;
  final VoidCallback? onVideoEnded;

  const YouTubeVideoPlayer({
    super.key,
    required this.video,
    this.showFullControls = true,
    this.autoPlay = false,
    this.onVideoEnded,
  });

  @override
  State<YouTubeVideoPlayer> createState() => _YouTubeVideoPlayerState();
}

class _YouTubeVideoPlayerState extends State<YouTubeVideoPlayer> {
  YoutubePlayerController? _controller;
  bool _showPlayer = false;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _initializePlayer() {
    if (_controller != null) return;

    final videoId = _extractYouTubeVideoId(widget.video.url);
    if (videoId == null) {
      if (kDebugMode) {
        debugPrint('❌ No se pudo extraer el ID del video de: ${widget.video.url}');
      }
      return;
    }

    if (kDebugMode) {
      debugPrint('🎥 Inicializando reproductor para video ID: $videoId');
    }

    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        enableCaption: true,
        captionLanguage: 'es',
        showLiveFullscreenButton: false,
        controlsVisibleAtStart: true,
        loop: false,
        hideControls: !widget.showFullControls,
      ),
    );

    _controller!.addListener(() {
      if (_controller!.value.isReady && !_isPlayerReady) {
        setState(() {
          _isPlayerReady = true;
        });
      }
    });

    setState(() {
      _showPlayer = true;
    });
  }

  String? _extractYouTubeVideoId(String url) {
    // Expresiones regulares para diferentes formatos de URL de YouTube
    final regexes = [
      RegExp(r'(?:youtube\.com/watch\?v=|youtu\.be/|youtube\.com/embed/)([a-zA-Z0-9_-]{11})'),
      RegExp(r'youtube\.com/watch\?.*v=([a-zA-Z0-9_-]{11})'),
      RegExp(r'youtu\.be/([a-zA-Z0-9_-]{11})'),
      RegExp(r'youtube\.com/embed/([a-zA-Z0-9_-]{11})'),
    ];

    for (final regex in regexes) {
      final match = regex.firstMatch(url);
      if (match != null && match.groupCount >= 1) {
        return match.group(1);
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            // Video Player o Thumbnail
            AspectRatio(
              aspectRatio: 16 / 9,
              child: _showPlayer && _controller != null
                  ? YoutubePlayerBuilder(
                      player: YoutubePlayer(
                        controller: _controller!,
                        showVideoProgressIndicator: true,
                        progressIndicatorColor: Colors.red,
                        progressColors: const ProgressBarColors(
                          playedColor: Colors.red,
                          handleColor: Colors.redAccent,
                        ),
                        onReady: () {
                          if (kDebugMode) {
                            debugPrint('✅ Reproductor listo para: ${widget.video.titulo}');
                          }
                        },
                        onEnded: (data) {
                          if (kDebugMode) {
                            debugPrint('🏁 Video terminado: ${widget.video.titulo}');
                          }
                          widget.onVideoEnded?.call();
                        },
                      ),
                      builder: (context, player) {
                        return Column(
                          children: [
                            Expanded(child: player),
                          ],
                        );
                      },
                    )
                  : _buildThumbnail(),
            ),
            
            // Información del video
            if (widget.showFullControls)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.video.titulo,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.video.descripcion,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          widget.video.duracionFormateada,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getCategoryColor(widget.video.categoria).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _getCategoryColor(widget.video.categoria),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            widget.video.categoria.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              color: _getCategoryColor(widget.video.categoria),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildThumbnail() {
    final videoId = _extractYouTubeVideoId(widget.video.url);
    
    return Stack(
      children: [
        // Thumbnail
        Container(
          width: double.infinity,
          color: Colors.black,
          child: widget.video.thumbnail.isNotEmpty
              ? Image.network(
                  widget.video.thumbnail,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback a thumbnail de YouTube
                    if (videoId != null) {
                      return Image.network(
                        'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Center(
                              child: Icon(Icons.video_library, size: 50),
                            ),
                          );
                        },
                      );
                    }
                    return Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.video_library, size: 50),
                      ),
                    );
                  },
                )
              : videoId != null
                  ? Image.network(
                      'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.video_library, size: 50),
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(Icons.video_library, size: 50),
                      ),
                    ),
        ),
        
        // Play button overlay
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.black.withValues(alpha: 0.3),
          child: Center(
            child: InkWell(
              onTap: () {
                if (videoId != null) {
                  _initializePlayer();
                } else {
                  _openYouTubeExternally();
                }
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
        
        // Duration overlay
        Positioned(
          bottom: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              widget.video.duracionFormateada,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _openYouTubeExternally() async {
    try {
      final Uri uri = Uri.parse(widget.video.url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No se pudo abrir el video'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Error al abrir video externamente: $e');
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error al reproducir el video'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'reciclaje':
        return Colors.green;
      case 'conservación':
        return Colors.blue;
      case 'cambio_climatico':
      case 'cambio climático':
        return Colors.orange;
      case 'biodiversidad':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }
}