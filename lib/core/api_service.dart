import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  ApiService()
      : _dio = Dio(BaseOptions(
          baseUrl: 'https://staging.chamberofsecrets.8club.co/v1/',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ));

  Future<List<Map<String, dynamic>>> fetchExperiences() async {
    try {
      final response = await _dio.get('experiences?active=true');
      final data = response.data;
      final experiences = data?['data']?['experiences'] as List?;
      if (experiences == null) return [];
      return List<Map<String, dynamic>>.from(experiences);
    } catch (e) {
      // For assignment/demo, return mock data if API fails
      return _mockExperiences();
    }
  }

  List<Map<String, dynamic>> _mockExperiences() {
    return [
      {
        "id": 1,
        "name": "Board Games",
        "tagline": "Bring your favorite games",
        "description": "Board games & snacks.",
        "image_url": "https://picsum.photos/seed/board/600/400"
      },
      {
        "id": 2,
        "name": "Brunch",
        "tagline": "Mimosas and chat",
        "description": "Brunch meetups.",
        "image_url": "https://picsum.photos/seed/brunch/600/400"
      },
      {
        "id": 3,
        "name": "Karaoke",
        "tagline": "Sing your heart out",
        "description": "Karaoke nights.",
        "image_url": "https://picsum.photos/seed/karaoke/600/400"
      },
      {
        "id": 4,
        "name": "Workshops",
        "tagline": "Skill share",
        "description": "Hands-on workshops.",
        "image_url": "https://picsum.photos/seed/workshop/600/400"
      },
    ];
  }
}