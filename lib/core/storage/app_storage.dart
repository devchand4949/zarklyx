import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';

/// Non-secure storage keys
enum StorageFlag {
  isLogin,
}

/// Secure storage keys
enum SecureStorageKey {
  fcmToken,
  userId,
  companyId
}

class AppStorage {
  AppStorage._();


  static final AppStorage instance = AppStorage._(); // Bar-bar instance na banana (Singleton)
  final GetStorage box = GetStorage();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // write
  void write(String key, dynamic value) {
    box.write(key, value);
  }

  // read
  T? read<T>(String key) {
    return box.read<T>(key);
  }

  // delete
  void remove(String key) {
    box.remove(key);
  }

  // clear all
  void clear() {
    box.erase();
  }

  //====================== Secure storage ==================================
  // write
  Future<void> secureStorageWrite(String key, dynamic value) async {
    await _storage.write(key: key, value: value);
  }

  // read
  Future<String?> secureStorageRead(String key) async {
    return await _storage.read(key: key);
  }

  // delete
  Future<void> secureStorageRemove(String key) async {
    await _storage.delete(key: key);
  }

  // clear all
  Future<void> secureStorageClear() async {
    await _storage.deleteAll();
  }
}

