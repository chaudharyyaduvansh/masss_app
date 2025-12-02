
/*import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

class LiveAudioStream extends StatefulWidget {
  const LiveAudioStream({super.key});

  @override
  LiveAudioStreamState createState() => LiveAudioStreamState();
}

class LiveAudioStreamState extends State<LiveAudioStream> {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }

  Future<void> _initRecorder() async {
    await Permission.microphone.request();
    await _recorder.openRecorder();
  }

  void _startStreaming() async
  {
    /*if (!_isRecording)
    {
      await _recorder.startRecorder(
        codec: Codec.pcm16,
          sampleRate:16000,
          numChannels:1,
          bitRate:16000,
          bufferSize:8192,
          enableVoiceProcessing:false,
          toStream:(response){

          });

      setState(() => _isRecording = true);
    }*/
  }



  void _stopStreaming() async {
    await _recorder.stopRecorder();
    setState(() => _isRecording = false);
  }

  @override
  void dispose() {
    _recorder.closeRecorder();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live Audio Streaming")),
      body: Center(
        child: ElevatedButton(
          onPressed: _isRecording ? _stopStreaming : _startStreaming,
          child: Text(_isRecording ? "Stop Streaming" : "Start Streaming"),
        ),
      ),
    );
  }
}*/
