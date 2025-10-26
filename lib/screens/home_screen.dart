import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? token;

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  Future<void> _loadToken() async {
    final savedToken = await StorageService.getToken();
    setState(() => token = savedToken);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Datos sensibles')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(token == null
                ? 'No hay token guardado'
                : 'Token: $token'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await StorageService.saveToken('12345ABC');
                _loadToken();
              },
              child: const Text('Guardar token de ejemplo'),
            ),
          ],
        ),
      ),
    );
  }
}
