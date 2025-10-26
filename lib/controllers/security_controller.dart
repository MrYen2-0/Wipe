import '../services/storage_service.dart';

class SecurityController {
  static Future<void> wipeSensitiveData() async {
    await StorageService.clearSensitiveData();
    print('✅ Datos sensibles eliminados');
  }
}
