import 'dart:convert';

import 'package:http/http.dart' as http;

import '../env.g.dart';
import '../models/three_d_model.dart';
import '../utils/logger.dart';

/// A service class for interacting with an external 3D model API.
/// This is a placeholder and would need to be implemented for a real API.
class ThreeDModelApiService {
  final String _baseUrl = Env.threeDModelApiBaseUrl;
  final String _apiKey = Env.threeDModelApiKey;

  /// Fetches a list of 3D models from the API.
  Future<List<ThreeDModel>> fetchModels({int limit = 10, int offset = 0, String? category, String? query}) async {
    if (_baseUrl.isEmpty || _apiKey.isEmpty || _apiKey == 'YOUR_3D_MODEL_API_KEY') {
      AppLogger.log('3D Model API Base URL or API Key not set. Using mock data.', level: Level.warning);
      return _getMockModels(limit: limit, offset: offset, category: category, query: query);
    }

    try {
      final Map<String, String> params = {
        'limit': limit.toString(),
        'offset': offset.toString(),
        'apiKey': _apiKey,
      };
      if (category != null) params['category'] = category;
      if (query != null) params['query'] = query;

      final uri = Uri.parse(_baseUrl).replace(queryParameters: params);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => ThreeDModel.fromJson(json)).toList();
      } else {
        AppLogger.log('Failed to fetch 3D models. Status: ${response.statusCode}, Body: ${response.body}', level: Level.error);
        throw Exception('Failed to load 3D models from API.');
      }
    } catch (e, st) {
      AppLogger.log('Error fetching 3D models from API: $e', level: Level.error, error: e, stackTrace: st);
      // Fallback to mock data on API failure
      return _getMockModels(limit: limit, offset: offset, category: category, query: query);
    }
  }

  /// Fetches a single 3D model by its ID.
  Future<ThreeDModel> fetchModelById(String modelId) async {
    if (_baseUrl.isEmpty || _apiKey.isEmpty || _apiKey == 'YOUR_3D_MODEL_API_KEY') {
      AppLogger.log('3D Model API Base URL or API Key not set. Using mock data.', level: Level.warning);
      return _getMockModels().firstWhere(
        (model) => model.id == modelId,
        orElse: () => throw Exception('Mock model with ID $modelId not found.'),
      );
    }

    try {
      final uri = Uri.parse('$_baseUrl/$modelId').replace(queryParameters: {'apiKey': _apiKey});
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> json = json.decode(response.body);
        return ThreeDModel.fromJson(json);
      } else {
        AppLogger.log('Failed to fetch 3D model $modelId. Status: ${response.statusCode}, Body: ${response.body}', level: Level.error);
        throw Exception('Failed to load 3D model from API.');
      }
    } catch (e, st) {
      AppLogger.log('Error fetching 3D model $modelId from API: $e', level: Level.error, error: e, stackTrace: st);
      throw Exception('Failed to load 3D model: $e');
    }
  }

  // --- Mock Data Implementation ---
  List<ThreeDModel> _getMockModels({int limit = 10, int offset = 0, String? category, String? query}) {
    final List<ThreeDModel> allModels = [
      ThreeDModel(
        id: 'model_1',
        title: 'Human Heart',
        description: 'Anatomical model of the human heart, showing chambers and vessels.',
        fileUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', // Placeholder
        thumbnailUrl: 'https://picsum.photos/id/1/200/300',
        tags: ['anatomy', 'biology', 'heart'],
        categories: ['biology'],
        rating: 4.5,
      ),
      ThreeDModel(
        id: 'model_2',
        title: 'Solar System',
        description: 'Interactive model of the solar system with planets and their orbits.',
        fileUrl: 'https://modelviewer.dev/shared-assets/models/Horse.glb', // Placeholder
        thumbnailUrl: 'https://picsum.photos/id/2/200/300',
        tags: ['astronomy', 'space', 'planets'],
        categories: ['physics'],
        rating: 4.8,
        isPremium: true,
      ),
      ThreeDModel(
        id: 'model_3',
        title: 'DNA Double Helix',
        description: 'Molecular structure of DNA, illustrating the double helix.',
        fileUrl: 'https://modelviewer.dev/shared-assets/models/RobotExpressive.glb', // Placeholder
        thumbnailUrl: 'https://picsum.photos/id/3/200/300',
        tags: ['genetics', 'biology', 'chemistry'],
        categories: ['biology', 'chemistry'],
        rating: 4.2,
      ),
      ThreeDModel(
        id: 'model_4',
        title: 'Eiffel Tower',
        description: 'A detailed model of the iconic Eiffel Tower.',
        fileUrl: 'https://modelviewer.dev/shared-assets/models/Stork.glb', // Placeholder
        thumbnailUrl: 'https://picsum.photos/id/4/200/300',
        tags: ['architecture', 'history', 'landmark'],
        categories: ['history'],
        rating: 4.7,
      ),
      ThreeDModel(
        id: 'model_5',
        title: 'Volcano Eruption',
        description: 'A dynamic model illustrating a volcanic eruption.',
        fileUrl: 'https://modelviewer.dev/shared-assets/models/Duck.glb', // Placeholder
        thumbnailUrl: 'https://picsum.photos/id/5/200/300',
        tags: ['geology', 'earth science', 'volcano'],
        categories: ['earth_science'],
        rating: 4.1,
        isPremium: true,
      ),
    ];

    List<ThreeDModel> filteredModels = allModels;

    if (category != null && category.isNotEmpty) {
      filteredModels = filteredModels.where((model) => model.categories.contains(category)).toList();
    }
    if (query != null && query.isNotEmpty) {
      filteredModels = filteredModels.where((model) =>
          model.title.toLowerCase().contains(query.toLowerCase()) ||
          model.description.toLowerCase().contains(query.toLowerCase()) ||
          model.tags.any((tag) => tag.toLowerCase().contains(query.toLowerCase()))
      ).toList();
    }

    final int startIndex = offset;
    final int endIndex = (offset + limit).clamp(0, filteredModels.length);

    if (startIndex >= filteredModels.length) {
      return []; // No more items
    }

    return filteredModels.sublist(startIndex, endIndex);
  }
}
