import '../models/usuario.dart';

class UsuarioService {
  static List<Usuario> _usuarios = [];

  static void agregarUsuario(Usuario usuario) {
    _usuarios.add(usuario);
  }

  static Usuario? validarLogin(String login, String password) {
    try {
      return _usuarios.firstWhere(
        (u) => u.login == login && u.password == password,
      );
    } catch (e) {
      return null;
    }
  }
}
