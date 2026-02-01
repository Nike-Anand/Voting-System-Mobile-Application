import 'dart:typed_data';
import 'dart:math';
import 'package:camera/camera.dart';

class BiometricService {
  static int _frameCount = 0;
  static bool _faceDetected = false;
  static bool _blinkSequenceStarted = false;
  static bool _smileSequenceStarted = false;
  
  static Future<List<CameraDescription>> getAvailableCameras() async {
    return await availableCameras();
  }

  static Future<Map<String, dynamic>> processFrame(CameraImage cameraImage) async {
    _frameCount++;
    
    // Simulate more realistic face detection and liveness checks
    await Future.delayed(Duration(milliseconds: 50));
    
    // Simulate face detection (becomes true after a few frames)
    if (_frameCount > 10) {
      _faceDetected = true;
    }
    
    // Simulate blink detection (requires face to be detected first)
    bool blinkDetected = false;
    if (_faceDetected && _frameCount > 30) {
      // Only trigger blink once when conditions are met
      if (!_blinkSequenceStarted && (_frameCount == 60 || _frameCount == 120)) {
        _blinkSequenceStarted = true;
        blinkDetected = true;
      }
    }
    
    // Simulate smile detection (requires blink to be completed first)
    bool smileDetected = false;
    if (_blinkSequenceStarted && _frameCount > 90) {
      // Only trigger smile once when conditions are met
      if (!_smileSequenceStarted && (_frameCount == 150 || _frameCount == 200)) {
        _smileSequenceStarted = true;
        smileDetected = true;
      }
    }
    
    return {
      'faces_detected': _faceDetected ? 1 : 0,
      'face_in_frame': _faceDetected,
      'blink_detected': blinkDetected,
      'smile_detected': smileDetected,
      'head_pose_good': _faceDetected,
      'landmarks_consistent': _faceDetected,
      'lighting_adequate': true,
      'face_size_good': _faceDetected,
    };
  }

  static Future<Uint8List> captureImage(CameraController controller) async {
    try {
      final XFile imageFile = await controller.takePicture();
      return await imageFile.readAsBytes();
    } catch (e) {
      throw Exception('Failed to capture image: $e');
    }
  }

  static void dispose() {
    // Reset state for next session
    _frameCount = 0;
    _faceDetected = false;
    _blinkSequenceStarted = false;
    _smileSequenceStarted = false;
  }
}