import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:Ads_app/core/services/camera_service.dart';
import 'package:Ads_app/core/translation/translation_service.dart';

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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(translation('camera_error'))));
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
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Stack(
              children: [
                CameraPreview(_cameraService.controller!),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FloatingActionButton(
                      onPressed: () async {
                        final file = await _cameraService.takePicture();
                        if (file != null) {}
                      },
                      child: const Icon(Icons.camera_alt),
                    ),
                  ),
                ),
              ],
            ),
            // SizedBox(width: 20),
            Stack(
              children: [
                CameraPreview(_cameraService.controller!),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FloatingActionButton(
                      onPressed: () async {
                        _cameraService.switchCamera();
                      },
                      child: const Icon(Icons.cameraswitch),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
