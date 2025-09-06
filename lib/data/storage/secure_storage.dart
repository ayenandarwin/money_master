import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MySecureStorage {
  static final MySecureStorage shared = MySecureStorage._internal();

  //

  MySecureStorage._internal();

  final _secure = const FlutterSecureStorage();

  Future<void> addValue(String key, String? value) async {
    await _secure.write(
        key: key, value: value, aOptions: _getAndroidOptions(), iOptions: _getIOSOptions());
  }

  Future<String?> readValue(String key) async {
    final value =
    await _secure.read(key: key, aOptions: _getAndroidOptions(), iOptions: _getIOSOptions());
    return value;
  }

  Future<void> remove() async {
    await _secure.deleteAll(aOptions: _getAndroidOptions(), iOptions: _getIOSOptions());
  }

  IOSOptions _getIOSOptions() => const IOSOptions(synchronizable: true);

  AndroidOptions _getAndroidOptions() => const AndroidOptions(encryptedSharedPreferences: true);
}