import 'dart:convert';
import 'package:Ads_app/core/enums/requst_type.dart';
import 'package:Ads_app/core/services/api_service.dart';
import 'package:Ads_app/data/network/conf/network_conf.dart';
import 'package:Ads_app/data/network/endpoints/add_ad_endpoints.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AdUploadService {
  AdUploadService({required this.apiService});
  final ApiService apiService;

  Future<dynamic> upload({
    required String adId,
    required List<XFile> files,
    required int primaryIndex,
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.https(apiService.baseUrl, AddAdEndpoints.images(adId)),
    );
    // ما منمرر ترويسة JSON، المكتبة بتحط حد الفصل للصور لحالها.
    request.headers.addAll(
      NetworkConfig.getHeaders(type: RequestType.get, needAuth: true),
    );
    request.fields['primaryIndex'] = primaryIndex.toString();
    for (final file in files) {
      final bytes = await file.readAsBytes();
      final part = http.MultipartFile.fromBytes(
        'files',
        bytes,
        filename: file.name,
      );
      const subtypes = {
        'jpg': 'jpeg',
        'jpeg': 'jpeg',
        'png': 'png',
        'webp': 'webp',
        'gif': 'gif',
        'heic': 'heic',
        'heif': 'heif',
        'bmp': 'bmp',
      };
      final subtype = subtypes[file.name.split('.').last.toLowerCase()];
      // منستخدم نوع الملف من مكتبة الشبكة نفسها، بدون إضافة مكتبة.
      if (subtype == null) {
        request.files.add(part);
      } else {
        request.files.add(
          http.MultipartFile.fromBytes(
            'files',
            bytes,
            filename: file.name,
            contentType: part.contentType.change(
              type: 'image',
              subtype: subtype,
            ),
          ),
        );
      }
    }
    final streamed = await request.send().timeout(const Duration(seconds: 120));
    final response = await http.Response.fromStream(
      streamed,
    ).timeout(const Duration(seconds: 120));
    final decoded =
        response.body.isEmpty
            ? <String, dynamic>{}
            : jsonDecode(response.body) as Map<String, dynamic>;
    return {
      'statusCode': response.statusCode,
      'response': {
        'data': decoded['data'],
        'errors': decoded['errors'],
        'extraCode': decoded['extra_code'] ?? '',
        'requestId': decoded['request_id'] ?? '',
      },
    };
  }
}
