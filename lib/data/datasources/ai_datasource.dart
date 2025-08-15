import 'package:dio/dio.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class AiDataSource {
  Future<AlertAnalysisModel> analyzeAlert(String alertId);
  Future<UserBehaviorAnalysisModel> analyzeUserBehavior(String userId);
  Future<UserBehaviorAnalysisModel> getMyBehaviorAnalysis();
  Future<TranslationModel> translate(String text, String targetLanguage);
  Future<LanguageDetectionModel> detectLanguage(String text);
  Future<List<String>> getSupportedLanguages();
  Future<List<CoordinatedAttackModel>> detectCoordinatedAttacks();
  Future<List<HotspotModel>> getPredictedHotspots();
}

class AiDataSourceImpl implements AiDataSource {
  final ApiClient _apiClient;

  AiDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<AlertAnalysisModel> analyzeAlert(String alertId) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.aiAnalyzeAlert,
        data: {'alertId': alertId},
      );
      return AlertAnalysisModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<UserBehaviorAnalysisModel> analyzeUserBehavior(String userId) async {
    try {
      final response = await _apiClient.get('/ai/analyze-user-behavior/$userId');
      return UserBehaviorAnalysisModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<UserBehaviorAnalysisModel> getMyBehaviorAnalysis() async {
    try {
      final response = await _apiClient.get('/ai/my-behavior-analysis');
      return UserBehaviorAnalysisModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<TranslationModel> translate(String text, String targetLanguage) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.aiTranslate,
        data: {
          'text': text,
          'targetLanguage': targetLanguage,
        },
      );
      return TranslationModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<LanguageDetectionModel> detectLanguage(String text) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.aiDetectLanguage,
        data: {'text': text},
      );
      return LanguageDetectionModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<String>> getSupportedLanguages() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.aiSupportedLanguages);
      return List<String>.from(response.data['languages']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<CoordinatedAttackModel>> detectCoordinatedAttacks() async {
    try {
      final response = await _apiClient.get('/ai/detect-coordinated-attacks');
      final List<dynamic> data = response.data;
      return data.map((json) => CoordinatedAttackModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<HotspotModel>> getPredictedHotspots() async {
    try {
      final response = await _apiClient.get('/ai/predicted-hotspots');
      final List<dynamic> data = response.data;
      return data.map((json) => HotspotModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    switch (e.response?.statusCode) {
      case 400:
        return Exception('Données invalides');
      case 401:
        return Exception('Non autorisé');
      case 403:
        return Exception('Accès interdit');
      case 404:
        return Exception('Ressource non trouvée');
      case 429:
        return Exception('Trop de requêtes');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}

// Models pour l'IA
class AlertAnalysisModel {
  final String alertId;
  final double riskScore;
  final String category;
  final List<String> tags;
  final String recommendation;
  final bool isLegitimate;

  AlertAnalysisModel({
    required this.alertId,
    required this.riskScore,
    required this.category,
    required this.tags,
    required this.recommendation,
    required this.isLegitimate,
  });

  factory AlertAnalysisModel.fromJson(Map<String, dynamic> json) => AlertAnalysisModel(
    alertId: json['alertId'],
    riskScore: json['riskScore'].toDouble(),
    category: json['category'],
    tags: List<String>.from(json['tags']),
    recommendation: json['recommendation'],
    isLegitimate: json['isLegitimate'],
  );
}

class UserBehaviorAnalysisModel {
  final String userId;
  final double trustScore;
  final int alertsCreated;
  final int falseAlerts;
  final String behaviorPattern;
  final List<String> warnings;

  UserBehaviorAnalysisModel({
    required this.userId,
    required this.trustScore,
    required this.alertsCreated,
    required this.falseAlerts,
    required this.behaviorPattern,
    required this.warnings,
  });

  factory UserBehaviorAnalysisModel.fromJson(Map<String, dynamic> json) => UserBehaviorAnalysisModel(
    userId: json['userId'],
    trustScore: json['trustScore'].toDouble(),
    alertsCreated: json['alertsCreated'],
    falseAlerts: json['falseAlerts'],
    behaviorPattern: json['behaviorPattern'],
    warnings: List<String>.from(json['warnings']),
  );
}

class TranslationModel {
  final String originalText;
  final String translatedText;
  final String sourceLanguage;
  final String targetLanguage;
  final double confidence;

  TranslationModel({
    required this.originalText,
    required this.translatedText,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.confidence,
  });

  factory TranslationModel.fromJson(Map<String, dynamic> json) => TranslationModel(
    originalText: json['originalText'],
    translatedText: json['translatedText'],
    sourceLanguage: json['sourceLanguage'],
    targetLanguage: json['targetLanguage'],
    confidence: json['confidence'].toDouble(),
  );
}

class LanguageDetectionModel {
  final String text;
  final String detectedLanguage;
  final double confidence;
  final List<LanguageProbability> alternatives;

  LanguageDetectionModel({
    required this.text,
    required this.detectedLanguage,
    required this.confidence,
    required this.alternatives,
  });

  factory LanguageDetectionModel.fromJson(Map<String, dynamic> json) => LanguageDetectionModel(
    text: json['text'],
    detectedLanguage: json['detectedLanguage'],
    confidence: json['confidence'].toDouble(),
    alternatives: (json['alternatives'] as List)
        .map((e) => LanguageProbability.fromJson(e))
        .toList(),
  );
}

class LanguageProbability {
  final String language;
  final double probability;

  LanguageProbability({
    required this.language,
    required this.probability,
  });

  factory LanguageProbability.fromJson(Map<String, dynamic> json) => LanguageProbability(
    language: json['language'],
    probability: json['probability'].toDouble(),
  );
}

class CoordinatedAttackModel {
  final String id;
  final List<String> alertIds;
  final double similarity;
  final DateTime detectedAt;
  final String pattern;
  final int riskLevel;

  CoordinatedAttackModel({
    required this.id,
    required this.alertIds,
    required this.similarity,
    required this.detectedAt,
    required this.pattern,
    required this.riskLevel,
  });

  factory CoordinatedAttackModel.fromJson(Map<String, dynamic> json) => CoordinatedAttackModel(
    id: json['id'],
    alertIds: List<String>.from(json['alertIds']),
    similarity: json['similarity'].toDouble(),
    detectedAt: DateTime.parse(json['detectedAt']),
    pattern: json['pattern'],
    riskLevel: json['riskLevel'],
  );
}

class HotspotModel {
  final String id;
  final double latitude;
  final double longitude;
  final String area;
  final double riskScore;
  final int predictedIncidents;
  final DateTime predictedDate;
  final List<String> factors;

  HotspotModel({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.area,
    required this.riskScore,
    required this.predictedIncidents,
    required this.predictedDate,
    required this.factors,
  });

  factory HotspotModel.fromJson(Map<String, dynamic> json) => HotspotModel(
    id: json['id'],
    latitude: json['latitude'].toDouble(),
    longitude: json['longitude'].toDouble(),
    area: json['area'],
    riskScore: json['riskScore'].toDouble(),
    predictedIncidents: json['predictedIncidents'],
    predictedDate: DateTime.parse(json['predictedDate']),
    factors: List<String>.from(json['factors']),
  );
}