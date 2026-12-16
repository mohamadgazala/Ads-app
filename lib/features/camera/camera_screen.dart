import 'package:Ads_app/core/di/service_locator.dart';
import 'package:Ads_app/core/services/camera_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  final _cameraService = CameraService.instance;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _setup();
  }

  Future<void> _setup() async {
    final success = await _cameraService.initialize();
    if (mounted) setState(() => _isLoading = false);
    if (!success && mounted) {
      feedbackService.showError(translation('camera_error'));
    }
  }

  @override
  void dispose() {
    _cameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || !_cameraService.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          CameraPreview(_cameraService.controller!),
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'capture',
                  onPressed: () async {
                    await _cameraService.takePicture();
                  },
                  child: const Icon(Icons.camera_alt),
                ),
                const SizedBox(width: 24),
                FloatingActionButton(
                  heroTag: 'switch',
                  onPressed: () async {
                    await _cameraService.switchCamera();
                    if (mounted) setState(() {});
                  },
                  child: const Icon(Icons.cameraswitch),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
