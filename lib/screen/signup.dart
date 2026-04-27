import 'package:flutter/material.dart';

import 'login_screen.dart';

class SignUp extends StatefulWidget {
  SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  final signupkey=GlobalKey<FormState>();
  bool isObscure=true;
  bool isObscure1=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold (appBar: AppBar(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.yellowAccent,
      title: Text("BLITZ",style: TextStyle
        (fontWeight: FontWeight.bold,fontSize: 30),),
      centerTitle: true,

    ),

        backgroundColor: Colors.yellowAccent,
        body:Padding(padding: EdgeInsets.all(15),
            child:  SingleChildScrollView(
              child: Column(
                  spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Expanded(
                          child: TextFormField(
                            style: TextStyle(color: Colors.yellowAccent),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(7)),
                              hintText: "First name",hintStyle: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                              style: TextStyle(color: Colors.yellowAccent),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(7)
                                ),
                                hintText: "Last name",
                                hintStyle: TextStyle(color: Colors.yellowAccent),


                              )
                          ),
                        ),
                      ],
                    ),TextFormField(
                      style: TextStyle(color: Colors.yellowAccent),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7)
                        ),
                        hintText: "Email",
                        hintStyle: TextStyle(color: Colors.blue),

                        prefixIcon:Icon(Icons.email,color: Colors.yellowAccent),
                      ),
                    ),
                    TextFormField(
                      style: TextStyle(color: Colors.blue),
                      obscureText: isObscure,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius:BorderRadius.circular(7)
                        ),
                        hintText: "enter password",
                        hintStyle: TextStyle(color: Colors.blue),

                        prefixIcon: Icon(Icons.security,color: Colors.blue),
                        suffixIcon: IconButton(onPressed:(){
                          setState(() {
                            isObscure=!isObscure;
                          });
                        },icon: Icon(isObscure?Icons.visibility:Icons.visibility_off)),
                      ),
                    ),
                    TextFormField(
                      style: TextStyle(color: Colors.blue),
                      obscureText: isObscure1,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius:BorderRadius.circular(7)
                        ),
                        hintText: "confirm password",
                        hintStyle: TextStyle(color: Colors.blue),


                        prefix: Icon(Icons.security,color: Colors.blue),
                        suffixIcon: IconButton(onPressed:(){
                          setState(() {
                            isObscure1=!isObscure1;
                          });
                        },icon: Icon(isObscure1?Icons.visibility:Icons.visibility_off)),
                      ),
                    ),

                    SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.yellowAccent
                        ),
                            onPressed:(){
                            },child:Text("SIgn up"))),

                    Row(
                        children: [
                          Text("Already have Account?",style: TextStyle(color: Colors.blue)),
                          TextButton(onPressed: (){
                            Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));},
                              child: Text("Log In")
                          ),
                        ]
                    ),


                  ]
              ),
            )
        )
    );
  }
}