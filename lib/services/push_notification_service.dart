import 'package:firebase_messaging/firebase_messaging.dart';
import '../controllers/security_controller.dart';

class PushNotificationService {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future<void> initializeApp() async {
    // Solicitar permisos (iOS)
    await messaging.requestPermission();

    // Escuchar notificaciones cuando la app está abierta
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _handleMessage(message);
    });

    // Escuchar notificaciones en segundo plano o cuando se abre desde una notificación
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _handleMessage(message);
    });
  }

  static void _handleMessage(RemoteMessage message) {
    final data = message.data;
    final type = data['type'];

    if (type == 'wipe_data') {
      SecurityController.wipeSensitiveData();
    }
  }
}
