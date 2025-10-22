import 'package:flutter/material.dart';
import '../models/usuario.dart';
import '../services/usuario_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _nombreCtrl = TextEditingController();
  final _correoCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Regístrate')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono cool
            Icon(Icons.person_add, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _loginCtrl,
                    decoration: InputDecoration(
                      labelText: 'Login',
                    ), // El tema global lo hace redondo
                    validator: (v) => v!.isEmpty ? 'No lo dejes vacio' : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: _passCtrl,
                    obscureText: true,
                    decoration: InputDecoration(labelText: 'Password'),
                    validator: (v) => v!.isEmpty ? 'No lo dejes vacio' : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: _nombreCtrl,
                    decoration: InputDecoration(labelText: 'Nombre'),
                    validator: (v) => v!.isEmpty ? 'No lo dejes vacio' : null,
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: _correoCtrl,
                    decoration: InputDecoration(labelText: 'Correo'),
                    validator: (v) => v!.isEmpty ? 'No lo dejes vacio' : null,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancelar'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            UsuarioService.agregarUsuario(
                              Usuario(
                                login: _loginCtrl.text,
                                password: _passCtrl.text,
                                nombre: _nombreCtrl.text,
                                correo: _correoCtrl.text,
                              ),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('¡Registrado!')),
                            );
                            Navigator.pop(context);
                          }
                        },
                        child: Text('Agregar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _loginCtrl.dispose();
    _passCtrl.dispose();
    _nombreCtrl.dispose();
    _correoCtrl.dispose();
    super.dispose();
  }
}
