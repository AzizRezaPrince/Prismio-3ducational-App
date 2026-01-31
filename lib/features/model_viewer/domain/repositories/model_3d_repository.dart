import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/model_3d_entity.dart';

/// 3D Models repository interface
abstract class Model3DRepository {
  /// Get all 3D models
  Future<Either<Failure, List<Model3DEntity>>> getModels({
    String? category,
    int limit = 20,
    String? lastDocumentId,
  });

  /// Get model by ID
  Future<Either<Failure, Model3DEntity>> getModelById(String id);

  /// Get models for a specific lesson
  Future<Either<Failure, List<Model3DEntity>>> getModelsForLesson(
    String lessonId,
  );

  /// Download model for offline access
  Future<Either<Failure, String>> downloadModel(String modelId);

  /// Get downloaded models
  Future<Either<Failure, List<Model3DEntity>>> getDownloadedModels();

  /// Remove downloaded model
  Future<Either<Failure, void>> removeDownloadedModel(String modelId);

  /// Check if model is downloaded
  Future<Either<Failure, bool>> isModelDownloaded(String modelId);

  /// Get model download progress
  Stream<double> getDownloadProgress(String modelId);

  /// Upload new model (teacher/admin only)
  Future<Either<Failure, Model3DEntity>> uploadModel({
    required String name,
    required String description,
    required String filePath,
    required String category,
    List<String>? tags,
  });

  /// Update model metadata
  Future<Either<Failure, Model3DEntity>> updateModel(Model3DEntity model);

  /// Delete model (admin only)
  Future<Either<Failure, void>> deleteModel(String id);

  /// Get model annotations
  Future<Either<Failure, List<ModelAnnotation>>> getModelAnnotations(
    String modelId,
  );

  /// Update model annotations
  Future<Either<Failure, void>> updateModelAnnotations({
    required String modelId,
    required List<ModelAnnotation> annotations,
  });

  /// Generate thumbnail for model
  Future<Either<Failure, String>> generateThumbnail(String modelId);
}
