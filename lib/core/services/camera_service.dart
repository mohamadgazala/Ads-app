// lib/core/services/camera_service.dart

import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraService {
  CameraService._();
  static final CameraService instance = CameraService._();

  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  int _currentCameraIndex = 0;

  CameraController? get controller => _controller;
  bool get isInitialized => _controller?.value.isInitialized ?? false;

 
  Future<void> loadAvailableCameras() async {
    try {
      _cameras = await availableCameras();
    } on CameraException catch (e) {
      debugPrint('CameraService: فشل جلب الكاميرات -> ${e.description}');
      _cameras = [];
    }
  }

 
  Future<bool> initialize({
    ResolutionPreset resolution = ResolutionPreset.high,
    bool enableAudio = false,
  }) async {
    if (_cameras.isEmpty) {
      await loadAvailableCameras();
      if (_cameras.isEmpty) return false;
    }

    _controller = CameraController(
      _cameras[_currentCameraIndex],
      resolution,
      enableAudio: enableAudio,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      await _controller!.initialize();
      return true;
    } on CameraException catch (e) {
      debugPrint('CameraService: فشل التهيئة -> ${e.description}');
      return false;
    }
  }


  Future<File?> takePicture() async {
    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) return null;
    if (controller.value.isTakingPicture) return null;

    try {
      final XFile file = await controller.takePicture();
      return File(file.path);
    } on CameraException catch (e) {
      debugPrint('CameraService: فشل التصوير -> ${e.description}');
      return null;
    }
  }


  Future<bool> switchCamera() async {
    if (_cameras.length < 2) return false;

    _currentCameraIndex = (_currentCameraIndex + 1) % _cameras.length;
    await _controller?.dispose();
    return initialize();
  }

 
  Future<void> setFlashMode(FlashMode mode) async {
    try {
      await _controller?.setFlashMode(mode);
    } on CameraException catch (e) {
      debugPrint('CameraService: فشل تغيير الفلاش -> ${e.description}');
    }
  }


  Future<void> dispose() async {
    await _controller?.dispose();
    _controller = null;
  }
}