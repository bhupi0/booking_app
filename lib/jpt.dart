//TextFormField(
//controller: _email),{void _signup() async{
//      String username = _username.text;
//      String email = _emailcontroller.text;
//      String password = _password.text;
//      String phone= _phone.text;
//      User? user = await _auth.signUpWithEmailAndPassword(email, password, phone, username);
// if ( user != null){
//   print("successful");
//   Navigator.pushNamed(context, "/RoomRentalHomePage");
// }
// else{
//   print("some error ");
// }
//   }
// }}

//{ import 'package:final_flutter/signup.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// class Firebaseauthservice{
// FirebaseAuth _auth = FirebaseAuth.instance;
// Future<User?> signUpWithEmailAndPassword( String email, String password ,String phone, String username ) async {
// try {
// UserCredential credential = await _auth.createUserWithEmailAndPassword(
// email: email, password: password);
// return credential.user;
//
// }
// catch(e){
// print("some error");
//
// }
// return null;
// }
//
// Future<User?> signInWithEmailAndPassword( String email, String password ) async {
// try {
// UserCredential credential = await _auth.signInWithEmailAndPassword(
// email: email, password: password);
// return credential.user;
//
// }
// catch(e){
// print("some error");
//
// }
// return null;
// }
// }}
import 'package:final_flutter/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
class Firebaseauthservice{
  FirebaseAuth _auth = FirebaseAuth.instance;
  Future<User?> signUpWithEmailAndPassword( String email, String password ,String phone, String username ) async {
    try {
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return credential.user;
    }
    catch(e){
      print("some error");
    }
    return null;
  }

  Future<User?> signInWithEmailAndPassword( String email, String password ) async {
    try {
      UserCredential credential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return credential.user;

    }
    catch(e){
      print("some error11");
//
    }
    return null;
  }
}