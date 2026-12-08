import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  VideoPlayerController? _controller;
  final String _serverIp = '192.168.1.50'; 

  @override
  void initState() {
    super.initState();
    _initVideo();
  }

  void _initVideo() {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse('http://$_serverIp:8000/video'),
    )..initialize().then((_) {
        if (mounted) {
          setState(() {});
          _controller!.play();
        }
      }).catchError((error) {
        if (mounted) {
          setState(() {});
        }
      });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _controller != null && _controller!.value.isInitialized
          ? AspectRatio(
              aspectRatio: _controller!.value.aspectRatio,
              child: VideoPlayer(_controller!),
            )
          : const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.videocam_off, size: 60, color: Colors.grey),
                SizedBox(height: 16),
                Text('Нет связи с камерой.\nПроверьте сервер.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              ],
            ),
    );
  }
}
