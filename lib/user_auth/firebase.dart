import 'package:firebase_auth/firebase_auth.dart';

class Firebaseauthservice {
 final FirebaseAuth _auth = FirebaseAuth.instance;

 // Signup method
 Future<User?> signUpWithEmailAndPassword(
     String email, String password, ) async {
  try {
   UserCredential credential = await _auth.createUserWithEmailAndPassword(
    email: email,
    password: password,
   );

   // Optionally update the user's display name or phone
   //await credential.user?.updateDisplayName(username);
   await credential.user?.reload();

   print("User created: ${credential.user?.uid}");
   return _auth.currentUser;
  } on FirebaseAuthException catch (e) {
   print("FirebaseAuthException: ${e.code} - ${e.message}");
  } catch (e) {
   print("Unexpected signup error: $e");
  }
  return null;
 }

 // Sign-in method
 Future<User?> signInWithEmailAndPassword(
     String email, String password) async {
  try {
   UserCredential credential =
   await _auth.signInWithEmailAndPassword(email: email, password: password);
   print("User signed in: ${credential.user?.uid}");
   return credential.user;
  } on FirebaseAuthException catch (e) {
   print("FirebaseAuthException: ${e.code} - ${e.message}");
  } catch (e) {
   print("Unexpected sign-in error: $e");
  }
  return null;
 }
}
