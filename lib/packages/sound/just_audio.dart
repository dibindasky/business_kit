import 'dart:developer';

import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:just_audio/just_audio.dart';
import 'dart:async';
import 'dart:typed_data';
import 'dart:convert';

import 'package:permission_handler/permission_handler.dart';

class AudioPlayerHandler {
  AudioPlayerHandler({String? base64Audio}) {
    if (base64Audio != null && base64Audio.isNotEmpty) {
      Uint8List audioBytes = base64.decode(base64Audio);
      audioPlayer?.setAudioSource(
        AudioSource.uri(
          Uri.dataFromBytes(audioBytes, mimeType: 'audio/aac'),
        ),
      );
    }
  }

  AudioPlayer? audioPlayer = AudioPlayer();
  static String currentlyPlayingId = '';
  StreamSubscription<Duration>? _positionSubscription;
  StreamSubscription<Duration?>? _durationSubscription;
  Duration? totalDuration;
  Duration? currentPosition;

  Future<bool> requestPermissions() async {
    var status = await Permission.storage.request();
    if (status.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  // Play audio from base64
  Future<bool> playAudioFromBase64(
    String base64Audio, {
    required Function(Duration currentPosition) onCurrentPositionChanged,
    required VoidCallback whenFinished,
    VoidCallback? onResumed,
    required String audioId,
  }) async {
    // Dispose existing player if playing a different audio
    if (audioPlayer != null && currentlyPlayingId != audioId) {
      await audioPlayer?.dispose();
      audioPlayer = null;
    }

    // Create new player if not exists
    audioPlayer ??= AudioPlayer();

    try {
      if (audioPlayer?.audioSource == null) {
        Uint8List audioBytes = base64.decode(base64Audio);
        await audioPlayer?.setAudioSource(
          AudioSource.uri(
            Uri.dataFromBytes(audioBytes, mimeType: 'audio/aac'),
          ),
        );
      }

      currentlyPlayingId = audioId;

      // Setup position and duration listeners
      audioPlayer?.positionStream.listen((position) {
        onCurrentPositionChanged(position);

        // Stop if another audio starts playing
        if (currentlyPlayingId != audioId) {
          audioPlayer?.stop();
          if (onResumed == null) {
            whenFinished();
          } else {
            onResumed();
          }
        }
        // when audio play fineshed
        if (audioPlayer?.position == audioPlayer?.duration) {
          whenFinished();
          currentlyPlayingId = '';
          currentPosition = Duration.zero;
        }
      });

      await audioPlayer?.play();
      return true;
    } catch (e) {
      log("Audio play error: $e");
      return false;
    }
  }

  // Pause the audio
  void pauseAudio() {
    try {
      currentlyPlayingId = '';
      audioPlayer?.pause();
    } catch (e) {
      log('Error while pausing audio: $e');
    }
  }

  // Stop the audio
  void stopAudio() {
    try {
      audioPlayer?.stop();
      currentlyPlayingId = '';
    } catch (e) {
      log('Error while stopping audio: $e');
    }
  }

  // Resume the audio
  void resumeAudio({required String id}) {
    try {
      currentlyPlayingId = id;
      audioPlayer?.play();
    } catch (e) {
      log('Error while resuming audio: $e');
    }
  }

  // Get the total duration of the audio
  Duration? getTotalDuration() {
    return totalDuration;
  }

  // Get the current position of the audio
  Duration? getCurrentPosition() {
    return currentPosition;
  }

  // Add this method to your existing class or create a separate method
  void showNotificationWithSound(String message) async {
    // Play notification sound
    // await audioPlayer.setAsset('asset/audio/notification.mp3');
    // audioPlayer.play();

    // Show Flutter toast
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.TOP_RIGHT,
      timeInSecForIosWeb: 3,
      fontSize: 13,
      backgroundColor: kblack,
      textColor: kwhite,
    );
  }

  // Dispose resources when no longer needed
  void dispose() {
    currentlyPlayingId = '';
    _positionSubscription?.cancel();
    _durationSubscription?.cancel();
    audioPlayer?.dispose();
  }
}
