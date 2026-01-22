import '../models/user_model.dart';
import '../services/firestore_service.dart';

class UserRepository {
  final FirestoreService _firestoreService;

  UserRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  Future<UserModel?> getUserById(String userId) async {
    final path = 'users/$userId';
    try {
      return await _firestoreService.documentStream<UserModel>(
        path: path,
        builder: (data, documentID) {
          if (data != null) {
            return UserModel.fromJson(data);
          }
          throw Exception('User not found');
        },
      ).first;
    } catch (e) {
      return null;
    }
  }

  Future<void> createUser(UserModel user) async {
    final path = 'users/${user.id}';
    await _firestoreService.setData(path: path, data: user.toJson());
  }

  Future<void> updateUser(UserModel user) async {
    final path = 'users/${user.id}';
    await _firestoreService.updateData(path: path, data: user.toJson());
  }

  Future<void> deleteUser(String userId) async {
    final path = 'users/$userId';
    await _firestoreService.deleteData(path: path);
  }

  Stream<UserModel?> getUserStream(String userId) {
    final path = 'users/$userId';
    return _firestoreService.documentStream<UserModel>(
      path: path,
      builder: (data, documentID) {
        if (data != null) {
          return UserModel.fromJson(data);
        }
        return null;
      },
    );
  }
}
