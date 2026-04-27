import 'package:flutter/material.dart';
import 'package:task/screen/home_screen.dart';
import 'package:task/screen/signup.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginKey=GlobalKey<FormState>();
  bool isObscure= true;
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.yellowAccent,
        title: Text("BLITZ",style: TextStyle
          (fontWeight: FontWeight.bold,fontSize: 30),),
        centerTitle: true,

      ),
      backgroundColor: Colors.yellowAccent,
      body:Padding(padding:EdgeInsets.all(15),
        child:Form(
          key: loginKey,
          child:Column(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextFormField(
                style: TextStyle(color: Colors.blue),
                validator: (String ?value){
                  if(value!.isEmpty){
                    return"Email cant be empty";
                  }
                },
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7)
                    ),
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email)
                ),
              ),
              TextFormField(
                style: TextStyle(color: Colors.blue),
                validator: (String? value){
                  if(value!.isEmpty){
                    return"Password is required";
                  }
                },
                obscureText: isObscure,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(7)

                  ),
                  hintText: "Password",
                  prefixIcon: Icon(Icons.security),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isObscure= !isObscure;
                    });
                  }, icon: Icon(isObscure?Icons.visibility:Icons.visibility_off)),

                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child:TextButton(
                  onPressed: () {},
                  child: Text("Forgot password"),

                ),
              ),
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.yellowAccent,
                      ),
                      onPressed:(){
                        if(loginKey.currentState!.validate()){
Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomeScreen()));
                          // print("user with email ${emailcontroller.text}, and password:-${passController.text} logged in");
                        }
                      },child:Text("Login",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),)))
            ],
          ),
        ),
      ),
    );
  }
}