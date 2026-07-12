import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

class AuthController extends ChangeNotifier {
  final AuthService _authService;
  
  AuthStatus _status = AuthStatus.initial;
  User? _user;
  String? _error;

  AuthController(this._authService) {
    _init();
  }

  AuthStatus get status => _status;
  User? get user => _user;
  String? get error => _error;
  bool get isLoading => _status == AuthStatus.loading;

  void _init() {
    _authService.userChanges.listen((user) {
      _user = user;
      // Atualiza o status global sempre que o Firebase detectar uma mudança
      _status = user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
      notifyListeners();
    });
  }

  Future<void> login() async {
    // Para Mobile, o fluxo é manual. Na Web, o clique ocorre no renderButton
    // mas chamamos o initialize aqui por precaução.
    _status = AuthStatus.loading;
    _error = null;
    notifyListeners();

    try {
      await _authService.signInWithGoogle();
      // O stream userChanges cuidará da mudança de status para Authenticated
    } catch (e) {
      _error = e.toString();
      _status = AuthStatus.unauthenticated;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
  }
}
