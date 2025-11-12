import 'package:final_flutter/Homepage.dart';
import 'package:final_flutter/home.dart';
import 'package:final_flutter/user_auth/firebase.dart';
import 'package:final_flutter/widgets/BoldText.dart';
import 'package:final_flutter/widgets/LightText.dart';
import 'package:final_flutter/widgets/formwidget.dart';
//import 'package:final_flutter/widgets/formwidget.dart';
import 'package:final_flutter/widgets/mycontainer.dart';
import 'package:final_flutter/widgets/myform.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

//import 'package:final_flutter/widgets/formwidget';
//import 'package:final_flutter/home.dart';
//import 'package:firebase_core/firebase_core.dart';
class signup extends StatefulWidget {
   signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  final Firebaseauthservice _auth = Firebaseauthservice();
 TextEditingController _emailcontroller = TextEditingController();
 TextEditingController _password = TextEditingController();
 TextEditingController _username = TextEditingController();
 TextEditingController _phone = TextEditingController();
   @override
  void dispose() {
     _emailcontroller.dispose();
     _password.dispose();
     _phone.dispose();
     _username.dispose();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // child: Scaffold(
      appBar: AppBar(
        title: Text("signup"),
      ),
        body: SingleChildScrollView(

          child: Column(
            children: [
              Image.asset("assets/img.png"),

              BoldText(text: "welcome"),
              SizedBox(
                height: 10,
              ),
              myform(controller: _username,
                  title: "username", icon: Icons.person),
              SizedBox(
                height: 10,
              ),
              myform( controller: _password, title: "password", icon: Icons.lock_outline_rounded),
              SizedBox(
                height: 10,
              ),

              myform ( controller:_emailcontroller,title:"Email" , icon:Icons.email  ),
              SizedBox(
                height: 10,
              ),
              myform(  title: "Phone", icon: Icons.phone, controller: _phone,),
              SizedBox(
                height: 15,
              ),

              Mycontainer(
                child: BoldText(text: "Create"), // use your custom widget's tap support
                onTap: _signup,
                height: 70,
                color: Colors.orangeAccent,
                radius: 80,
                width: 400,
              ),
              SizedBox(
                height: 10,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LightText(text: "Already have an account?",size: 18,),
                  SizedBox(
                    width: 8,
                  ),
                  GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage() ));
                      },
                      child: BoldText(text: "Login")),
                ],
              )



            ],
          ),
        ),

     // ),
    );

  }
  void _signup() async {
    //String username = _username.text.trim();
    String email = _emailcontroller.text.trim();
    String password = _password.text.trim();
    //String phone = _phone.text.trim();

    try {
      User? user = await _auth.signUpWithEmailAndPassword(
          email, password,  );

      if (user != null) {
        print("Signup successful:");
        Navigator.pushNamed(context, "/home");
      } else {
        print("Signup failed: user is null  ..");
      }
    } catch (e) {
      print("Signup exception: $e");
    }
  }}