import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:async';
import 'feedback_page.dart';

class RecordingPage extends StatefulWidget {
  final String interviewType;
  const RecordingPage({super.key, required this.interviewType});

  @override
  State<RecordingPage> createState() => _RecordingPageState();
}

class _RecordingPageState extends State<RecordingPage> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  int _seconds = 0;
  Timer? _timer;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;
    _controller = CameraController(cameras.first, ResolutionPreset.medium);
    _initializeControllerFuture = _controller!.initialize();
    if (mounted) setState(() {});
  }

  void _toggleTimer() {
    if (_isRecording) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() => _seconds++);
      });
    }
    setState(() => _isRecording = !_isRecording);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.interviewType)),
      body: Column(
        children: [
          // Camera Preview
          Container(
            height: 300,
            width: double.infinity,
            color: Colors.black,
            child: FutureBuilder<void>(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  return CameraPreview(_controller!);
                } return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text("Time: $_seconds s", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.red)),
                const SizedBox(height: 20),
                const TextField(
                  maxLines: 3,
                  decoration: InputDecoration(hintText: "Type or speak your answer...", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: _toggleTimer,
                      style: ElevatedButton.styleFrom(backgroundColor: _isRecording ? Colors.red : Colors.green),
                      child: Text(_isRecording ? "Stop" : "Start"),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FeedbackPage())),
                      child: const Text("Get AI Analysis"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}