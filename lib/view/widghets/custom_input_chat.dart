import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ween/core/constans/appColors.dart';
import 'dart:async';

class ChatInputField extends StatefulWidget {
  final Function(String) onMessageSent;
  final Function(String) onAudioSent;

  const ChatInputField({
    Key? key,
    required this.onMessageSent,
    required this.onAudioSent,
  }) : super(key: key);

  @override
  _ChatInputFieldState createState() => _ChatInputFieldState();
}

class _ChatInputFieldState extends State<ChatInputField> {
  final TextEditingController _messageController = TextEditingController();
  final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
  bool _isRecording = false;
  bool _isLocked = false;
  Duration _recordingDuration = Duration.zero;
  late Timer _recordingTimer;
  double _recordingAmplitude = 0.0;

  @override
  void initState() {
    super.initState();
    _initRecorder();
  }

  Future<void> _initRecorder() async {
    await _audioRecorder.openRecorder();
  }

  @override
  void dispose() {
    _audioRecorder.closeRecorder();
    _messageController.dispose();
    if (_isRecording) {
      _recordingTimer.cancel();
    }
    super.dispose();
  }

  Future<void> _startRecording() async {
    if (await Permission.microphone.request().isGranted) {
      setState(() {
        _isRecording = true;
        _recordingDuration = Duration.zero;
      });

      // بدء مؤقت لتحديث مدة التسجيل
      _recordingTimer = Timer.periodic(Duration(milliseconds: 100), (timer) {
        setState(() {
          _recordingDuration += Duration(milliseconds: 100);
          // محاكاة تغير سعة الصوت (يمكن استبدالها بالقيمة الحقيقية من الميكروفون)
          _recordingAmplitude = 0.5 + 0.5 * sin(_recordingDuration.inMilliseconds / 300);
        });
      });

      await _audioRecorder.startRecorder(
        toFile: 'audio_recording.aac',
        codec: Codec.aacADTS,
      );
    }
  }

  Future<void> _stopRecording() async {
    if (_isRecording) {
      _recordingTimer.cancel();
      final path = await _audioRecorder.stopRecorder();
      setState(() {
        _isRecording = false;
        _recordingAmplitude = 0.0;
      });
      if (path != null) {
        widget.onAudioSent(path);
      }
    }
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isNotEmpty) {
      widget.onMessageSent(message);
      _messageController.clear();
    }
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${duration.inMinutes}:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.attach_file, color: Colors.grey),
            onPressed: () {},
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    offset: Offset(5, 4),
                    blurRadius: 20,
                    spreadRadius: 0,
                    color: AppColors.blackColor.withOpacity(0.13),)
                ],
              ),
              child: _isRecording
                  ? _buildRecordingUI()
                  : _buildTextInputUI(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextInputUI() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _messageController,
            decoration: const InputDecoration(
              hintText: 'Write your message',
              border: InputBorder.none,
            ),
            maxLines: 5,
            minLines: 1,
          ),
        ),
        _messageController.text.isEmpty
            ? GestureDetector(
                onLongPress: _startRecording,
                onLongPressUp: _stopRecording,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.transparent,
                  ),
                  child: Icon(
                    Icons.mic_none,
                    color: Colors.grey,
                  ),
                ),
              )
            : IconButton(
                icon: const Icon(Icons.send, color: AppColors.primaryColor),
                onPressed: _sendMessage,
              ),
      ],
    );
  }

  Widget _buildRecordingUI() {
    return Row(
      children: [
        Icon(Icons.mic, color: Colors.red, size: 28),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _formatDuration(_recordingDuration),
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Container(
                height: 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: _recordingAmplitude,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        GestureDetector(
          onTap: _stopRecording,
          child: Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red,
            ),
            child: Icon(Icons.send, color: Colors.white, size: 20),
          ),
        ),
      ],
    );
  }
}