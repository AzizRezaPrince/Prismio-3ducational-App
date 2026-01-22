import 'package:cloud_firestore/cloud_firestore.dart';

import '../constants.dart';
import '../utils/logger.dart';

/// A generic service class for interacting with Firestore.
/// Provides basic CRUD operations and stream listeners.
class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Gets a reference to a specific collection.
  CollectionReference<Map<String, dynamic>> _collectionRef(String collectionPath) {
    return _firestore.collection(collectionPath);
  }

  /// Gets a document by its ID from a specified collection.
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument(String collectionPath, String documentId) async {
    try {
      AppLogger.log('Fetching document: $collectionPath/$documentId');
      return await _collectionRef(collectionPath).doc(documentId).get();
    } catch (e, st) {
      AppLogger.log('Error getting document $collectionPath/$documentId: $e');
      rethrow;
    }
  }

  /// Streams a document by its ID from a specified collection.
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument(String collectionPath, String documentId) {
    AppLogger.log('Streaming document: $collectionPath/$documentId');
    return _collectionRef(collectionPath).doc(documentId).snapshots();
  }

  /// Gets all documents from a specified collection.
  Future<QuerySnapshot<Map<String, dynamic>>> getCollection(String collectionPath) async {
    try {
      AppLogger.log('Fetching collection: $collectionPath');
      return await _collectionRef(collectionPath).get();
    } catch (e, st) {
      AppLogger.log('Error getting collection $collectionPath: $e');
      rethrow;
    }
  }

  /// Streams all documents from a specified collection.
  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection(String collectionPath) {
    AppLogger.log('Streaming collection: $collectionPath');
    return _collectionRef(collectionPath).snapshots();
  }

  /// Adds a new document to a collection.
  /// If [documentId] is provided, it sets the document with that ID.
  /// Otherwise, Firestore generates an ID.
  Future<String> addDocument(String collectionPath, Map<String, dynamic> data, {String? documentId}) async {
    try {
      if (documentId != null) {
        await _collectionRef(collectionPath).doc(documentId).set(data, SetOptions(merge: true));
        AppLogger.log('Document $documentId added/merged to $collectionPath.');
        return documentId;
      } else {
        final docRef = await _collectionRef(collectionPath).add(data);
        AppLogger.log('Document ${docRef.id} added to $collectionPath.');
        return docRef.id;
      }
    } catch (e, st) {
      AppLogger.log('Error adding document to $collectionPath: $e');
      rethrow;
    }
  }

  /// Updates an existing document in a collection.
  Future<void> updateDocument(String collectionPath, String documentId, Map<String, dynamic> data) async {
    try {
      await _collectionRef(collectionPath).doc(documentId).update(data);
      AppLogger.log('Document $documentId updated in $collectionPath.');
    } catch (e, st) {
      AppLogger.log('Error updating document $collectionPath/$documentId: $e');
      rethrow;
    }
  }

  /// Deletes a document from a collection.
  Future<void> deleteDocument(String collectionPath, String documentId) async {
    try {
      await _collectionRef(collectionPath).doc(documentId).delete();
      AppLogger.log('Document $documentId deleted from $collectionPath.');
    } catch (e, st) {
      AppLogger.log('Error deleting document $collectionPath/$documentId: $e');
      rethrow;
    }
  }

  /// Performs a query on a collection.
  /// [queryBuilder] is a function that takes a [CollectionReference] and returns a [Query].
  Future<QuerySnapshot> queryCollection(
    String collectionPath,
    Query Function(CollectionReference collectionRef) queryBuilder,
  ) async {
    try {
      AppLogger.log('Querying collection: $collectionPath');
      final Query query = queryBuilder(_collectionRef(collectionPath));
      return await query.get() as QuerySnapshot;
    } catch (e, st) {
      AppLogger.log('Error querying collection $collectionPath: $e');
      rethrow;
    }
  }

  /// Streams query results from a collection.
  /// [queryBuilder] is a function that takes a [CollectionReference] and returns a [Query].
  Stream<QuerySnapshot> streamQueryCollection(
    String collectionPath,
    Query Function(CollectionReference collectionRef) queryBuilder,
  ) {
    AppLogger.log('Streaming query for collection: $collectionPath');
    final Query query = queryBuilder(_collectionRef(collectionPath));
    return query.snapshots() as Stream<QuerySnapshot>;
  }

  /// Runs a batch write operation.
  Future<void> runBatch(void Function(WriteBatch batch) batchOperations) async {
    try {
      final batch = _firestore.batch();
      batchOperations(batch);
      await batch.commit();
      AppLogger.log('Firestore batch operation committed successfully.');
    } catch (e, st) {
      AppLogger.log('Error in Firestore batch operation: $e');
      rethrow;
    }
  }

  /// Creates a new document reference with an auto-generated ID.
  DocumentReference<Map<String, dynamic>> newDocumentRef(String collectionPath) {
    return _collectionRef(collectionPath).doc();
  }

  /// Fetches a single global setting document (e.g., AppSettings).
  Future<DocumentSnapshot<Map<String, dynamic>>> getAppSettings() async {
    return getDocument(AppConstants.appSettingsCollection, AppConstants.appSettingsCollection);
  }

  /// Updates a single global setting document.
  Future<void> updateAppSettings(Map<String, dynamic> data) async {
    return updateDocument(AppConstants.appSettingsCollection, AppConstants.appSettingsCollection, data);
  }
}
