import 'package:flutter/material.dart';
import '../models/usuario.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final Usuario user;

  const WelcomeScreen({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('¡Bienvenido!')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 80, color: Colors.green),
            SizedBox(height: 20),
            Text('¡Hola, ${user.nombre}!', style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text('Login: ${user.login}'),
                    Text('Nombre: ${user.nombre}'),
                    Text('Correo: ${user.correo}'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              ),
              child: Text('Salir'),
            ),
          ],
        ),
      ),
    );
  }
}
