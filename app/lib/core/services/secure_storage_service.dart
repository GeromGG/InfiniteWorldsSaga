import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    mOptions: MacOsOptions(),
    wOptions: WindowsOptions(),
    lOptions: LinuxOptions(),
    webOptions: WebOptions(),
  );

  static const String keyOpenAI = 'api_openai_key';
  static const String keyOpenRouter = 'api_openrouter_key';

  Future<void> saveKey(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> readKey(String key) async {
    return _storage.read(key: key);
  }

  Future<void> deleteKey(String key) async {
    await _storage.delete(key: key);
  }
}


