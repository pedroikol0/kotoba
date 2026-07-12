import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Stream<User?> get userChanges => _auth.userChanges();
  User? get currentUser => _auth.currentUser;

  AuthService() {
    // Escutamos os eventos de autenticação (necessário para Web)
    _googleSignIn.authenticationEvents.listen((event) async {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        final GoogleSignInAccount account = event.user;
        // No 7.x, .authentication é um getter síncrono
        final GoogleSignInAuthentication googleAuth = account.authentication;
        
        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );
        await _auth.signInWithCredential(credential);
      }
    });
  }

  Future<User?> signInWithGoogle() async {
    try {
      await _googleSignIn.initialize(
        clientId: kIsWeb ? '594921772789-n0h6v8b7a17ca8106a5a2d7bc.apps.googleusercontent.com' : null,
      );

      if (!kIsWeb) {
        // Mobile usa authenticate() diretamente
        final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
        final GoogleSignInAuthentication googleAuth = googleUser.authentication;
        
        final credential = GoogleAuthProvider.credential(
          idToken: googleAuth.idToken,
        );

        final UserCredential userCredential = await _auth.signInWithCredential(credential);
        return userCredential.user;
      }
      
      // Na Web, o clique é no renderButton(), não chamamos método de sign in manual.
      return null;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.disconnect();
      await _auth.signOut();
    } catch (e) {
      rethrow;
    }
  }
}
