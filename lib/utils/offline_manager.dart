import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:path_provider/path_provider.dart';

import '../constants.dart';
import '../models/offline_data_model.dart';
import '../services/local_storage_service.dart';
import 'logger.dart';

/// Manages the caching and retrieval of offline data.
/// This includes tracking downloaded content and managing disk space.
class OfflineManager {
  OfflineManager._internal(); // Private constructor for singleton

  static final OfflineManager _instance = OfflineManager._internal();

  factory OfflineManager() => _instance;

  final LocalStorageService _localStorageService = LocalStorageService();
  final String _offlineDataKey = 'offline_data_entries';
  final String _offlineDirectoryName = 'prismio_offline_content';

  List<OfflineDataEntry> _cachedEntries = [];
  bool _isInitialized = false;

  /// Initializes the OfflineManager by loading existing entries from local storage.
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      final List<Map<String, dynamic>>? rawEntries =
          await _localStorageService.getList<Map<String, dynamic>>(_offlineDataKey);
      _cachedEntries = rawEntries
              ?.map((entry) => OfflineDataEntry.fromJson(entry))
              .toList() ??
          [];
      _isInitialized = true;
      AppLogger.log('OfflineManager initialized with ${_cachedEntries.length} entries.', level: Level.info);
    } catch (e, st) {
      AppLogger.log('Error initializing OfflineManager: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Persists the current list of offline data entries to local storage.
  Future<void> _saveEntries() async {
    try {
      final List<Map<String, dynamic>> rawEntries =
          _cachedEntries.map((entry) => entry.toJson()).toList();
      await _localStorageService.saveList<Map<String, dynamic>>(_offlineDataKey, rawEntries);
      AppLogger.log('Offline data entries saved.', level: Level.debug);
    } catch (e, st) {
      AppLogger.log('Error saving offline data entries: $e', level: Level.error, error: e, stackTrace: st);
    }
  }

  /// Gets the base directory for offline content.
  Future<Directory> _getOfflineDirectory() async {
    final Directory appDocDir = await getApplicationDocumentsDirectory();
    final Directory offlineDir = Directory('${appDocDir.path}/$_offlineDirectoryName');
    if (!await offlineDir.exists()) {
      await offlineDir.create(recursive: true);
    }
    return offlineDir;
  }

  /// Adds a new entry to the offline data list and saves it.
  Future<void> addEntry(OfflineDataEntry entry) async {
    await initialize(); // Ensure initialized
    final existingIndex = _cachedEntries.indexWhere((e) => e.contentId == entry.contentId && e.contentType == entry.contentType);
    if (existingIndex != -1) {
      _cachedEntries[existingIndex] = entry; // Update existing entry
      AppLogger.log('Updated offline entry for ${entry.contentType} ${entry.contentId}.', level: Level.info);
    } else {
      _cachedEntries.add(entry);
      AppLogger.log('Added new offline entry for ${entry.contentType} ${entry.contentId}.', level: Level.info);
    }
    await _saveEntries();
  }

  /// Retrieves an offline data entry by its content ID and type.
  Future<OfflineDataEntry?> getEntry(String contentId, OfflineContentType contentType) async {
    await initialize();
    return _cachedEntries.firstWhereOrNull(
      (entry) => entry.contentId == contentId && entry.contentType == contentType,
    );
  }

  /// Retrieves all offline data entries.
  Future<List<OfflineDataEntry>> getAllEntries() async {
    await initialize();
    return List.unmodifiable(_cachedEntries);
  }

  /// Removes an entry from the offline data list and deletes its associated files.
  Future<void> removeEntry(String contentId, OfflineContentType contentType) async {
    await initialize();
    final entryIndex = _cachedEntries.indexWhere(
      (entry) => entry.contentId == contentId && entry.contentType == contentType,
    );

    if (entryIndex != -1) {
      final entryToRemove = _cachedEntries[entryIndex];
      _cachedEntries.removeAt(entryIndex);
      await _deleteContentFiles(entryToRemove);
      await _saveEntries();
      AppLogger.log('Removed offline entry for ${contentType.name} $contentId.', level: Level.info);
    } else {
      AppLogger.log('Attempted to remove non-existent offline entry: ${contentType.name} $contentId.', level: Level.warning);
    }
  }

  /// Deletes all files associated with an offline data entry.
  Future<void> _deleteContentFiles(OfflineDataEntry entry) async {
    final Directory offlineDir = await _getOfflineDirectory();
    for (final fileRef in entry.localFileRefs) {
      final file = File('${offlineDir.path}/${fileRef.localPath}');
      if (await file.exists()) {
        try {
          await file.delete();
          AppLogger.log('Deleted offline file: ${file.path}', level: Level.debug);
        } catch (e, st) {
          AppLogger.log('Error deleting offline file ${file.path}: $e', level: Level.error, error: e, stackTrace: st);
        }
      }
    }
  }

  /// Clears all offline data (entries and files).
  Future<void> clearAllOfflineData() async {
    await initialize();
    _cachedEntries.clear();
    await _saveEntries();

    final Directory offlineDir = await _getOfflineDirectory();
    if (await offlineDir.exists()) {
      try {
        await offlineDir.delete(recursive: true);
        AppLogger.log('All offline content directory deleted.', level: Level.info);
      } catch (e, st) {
        AppLogger.log('Error deleting offline content directory: $e', level: Level.error, error: e, stackTrace: st);
      }
    }
    AppLogger.log('All offline data cleared.', level: Level.info);
  }

  /// Checks if a specific content item is available offline.
  Future<bool> isContentAvailableOffline(String contentId, OfflineContentType contentType) async {
    await initialize();
    return _cachedEntries.any(
      (entry) => entry.contentId == contentId && entry.contentType == contentType,
    );
  }

  /// Downloads a file from a URL and stores it locally.
  /// Returns the local path relative to the offline directory.
  Future<String?> downloadFile(String url, String contentId, String filename) async {
    try {
      final Directory offlineDir = await _getOfflineDirectory();
      final String localFilename = '${contentId}_$filename';
      final File localFile = File('${offlineDir.path}/$localFilename');

      if (await localFile.exists()) {
        AppLogger.log('File already exists locally: ${localFile.path}', level: Level.info);
        return localFilename;
      }

      final client = HttpClient();
      final request = await client.getUrl(Uri.parse(url));
      final response = await request.close().timeout(AppConstants.defaultApiTimeout);

      if (response.statusCode == HttpStatus.ok) {
        await response.pipe(localFile.openWrite());
        AppLogger.log('Downloaded file to: ${localFile.path}', level: Level.info);
        return localFilename;
      } else {
        AppLogger.log('Failed to download file from $url. Status: ${response.statusCode}', level: Level.error);
        return null;
      }
    } catch (e, st) {
      AppLogger.log('Error downloading file from $url: $e', level: Level.error, error: e, stackTrace: st);
      return null;
    }
  }

  /// Gets the local file path for a given offline file reference.
  Future<String?> getLocalFilePath(OfflineFileRef fileRef) async {
    final Directory offlineDir = await _getOfflineDirectory();
    final String fullPath = '${offlineDir.path}/${fileRef.localPath}';
    if (await File(fullPath).exists()) {
      return fullPath;
    }
    return null;
  }
}
