import 'package:flutter/material.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String _status = 'Comprobando backend...';

  @override
  void initState() {
    super.initState();
    checkBackend();
  }

  Future<void> checkBackend() async {
    final url = Uri.parse('https://tu-backend.com/api/status'); // Cambia la URL a la real

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        setState(() {
          _status = 'Backend activo, cargando...';
        });
        // Esperar un poco para que el usuario vea el mensaje y luego navegar
        Timer(Duration(seconds: 2), () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => LoginScreen()),
          );
        });
      } else {
        setState(() {
          _status = 'Error del backend: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _status = 'No se pudo conectar al backend.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF164C9A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1a/SENATI_logo.svg/1200px-SENATI_logo.svg.png',
              height: 100,
              width: 100,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error, color: Colors.white, size: 100);
              },
            ),
            SizedBox(height: 20),
            Text(
              'SENATI',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 10),
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 20),
            Text(
              _status,
              style: TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
