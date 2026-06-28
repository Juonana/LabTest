import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 1. REGISTER with Email & Password
  Future<User?> registerWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );
      return result.user; // Returns the newly created user with their unique ID
    } catch (e) {
      print("Registration Error: $e");
      return null;
    }
  }

  // 2. LOGIN with Email & Password
  Future<User?> loginWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
      return result.user;
    } catch (e) {
      print("Login Error: $e");
      return null;
    }
  }

  // 3. LOGOUT
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // 4. GET CURRENT USER ID
  String? getCurrentUserId() {
    return _auth.currentUser?.uid;
  }
}