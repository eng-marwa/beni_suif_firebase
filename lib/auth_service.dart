import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  static final AuthService instance = AuthService._();

  Future<void> login(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      if (userCredential.user != null) {
        //sign in
        print('${userCredential.user?.email}');
      }
    } on FirebaseAuthException catch (e) {
      print('${e.code}- ${e.message}');
    }
  }

  Future<void> register(String email, String password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      if (userCredential.user != null) {
        print('${userCredential.user?.email}');
      }
    } on FirebaseAuthException catch (e) {
      print('${e.code}- ${e.message}');
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  User? currentUser() {
    return _auth.currentUser;
  }
}
