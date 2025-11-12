import 'package:final_flutter/finalhome.dart';
import 'package:final_flutter/signup.dart';
import 'package:final_flutter/widgets/BoldText.dart';
import 'package:final_flutter/widgets/LightText.dart';
import 'package:final_flutter/widgets/mycontainer.dart';
import 'package:final_flutter/widgets/myform.dart';
import 'package:flutter/material.dart';
//import 'package:final_flutter/home.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  bool tracker = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/aa.png"),
            SizedBox(
                height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 20),
              child: Column(
                children: [
                  BoldText(text: "Welcome Back"),
                  SizedBox(
                      height: 15,
                  ),
                  myform(title:"Username", icon: Icons.person),
                  SizedBox(
                    height: 10,
                  ),
                  myform(title: "Password", icon: Icons.lock_outline_rounded),
                  Transform.translate(
                    offset: Offset(10, 0),
                    child: Row(
                      children: [
                        Checkbox(
                          side: BorderSide(
                            color: Colors.blueGrey,
        
                          ),
        
        
                          value: tracker, onChanged:(value){
                          setState(() {
                            tracker= !tracker;
                          });
        
                        },),
                        BoldText(text: "Remember me", size: 15, color: Colors.black,
                        ),
                      ],
                    ),
                  ),

                      Mycontainer(  height: 70, color: Colors.amber.shade600, radius: 70, width: 370 , child: BoldText(text: "Login"
                      )),

                      SizedBox(
                        height: 10,
                      ),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   LightText(text: "     Don't have an account?" ),
                   GestureDetector(
                       onTap: (){
                         //navigate to signup page
                        // Navigator.push(context, MaterialPageRoute(builder: (context)=>   ));
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>signup()));
                       },
                       child: BoldText(text: " Sign up"))
        
                 ],
               ),
        
        
                ],
              ),
            ),
           // Image.asset("assets/rr.png")
          ],
        ),
      ),
    );
  }
}
