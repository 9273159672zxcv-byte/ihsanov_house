import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  VideoPlayerController? _controller;
  String _serverIp = '192.168.1.50'; // IP по умолчанию

  @override
  void initState() {
    super.initState();
    _loadIpAndInit();
  }

  Future<void> _loadIpAndInit() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _serverIp = prefs.getString('server_ip') ?? '192.168.1.50';
    });
    _initVideo();
  }

  void _initVideo() {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse('http://$_serverIp:8000/video'),
    )..initialize().then((_) {
        setState(() {});
        _controller!.play();
      }).catchError((error) {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('📹 Камера'), backgroundColor: const Color(0xFFF7F3E8), foregroundColor: const Color(0xFF5D4037)),
      body: Center(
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
      ),
    );
  }
}
