import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/custom/customtextfield.dart';
import 'package:flutter_application_todolistl/provider/provideratho.dart';
import 'package:flutter_application_todolistl/screans/signUp.dart';

import 'package:flutter_application_todolistl/screans/todo.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {

  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();

  GlobalKey<FormState> keyy=GlobalKey<FormState>();
   Login({super.key});

  @override
  Widget build(BuildContext context) {
    final objectprovider=context.read<Provideratho>();

    return Scaffold(
      appBar: AppBar(title: Text("SignUp",style: TextStyle(fontSize: 30,color: Colors.black),),centerTitle: true,),

      body: Form(
        key: keyy,
        child: Column(
        
          children: [
            SizedBox(height: 20,),
            Customtextfield(label: "Email", prefiex: Icon(Icons.email), controller: emailController ),
        
            Customtextfield(label: "Password", prefiex: Icon(Icons.lock), controller: passwordController,ob: true, sufiex: Icon(Icons.visibility_off), ),
            SizedBox(height: 20,),
        
            ElevatedButton(onPressed: () async {
              if (keyy.currentState !.validate()){
                final sucses=await objectprovider.login( password: passwordController.text, email: emailController.text);
        
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(objectprovider.autho!.message)));
                   if (sucses ){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>Todo (),));
                   }
        
              }
            }, child: Text("Login")),
        
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Dont any Have acount"),
                
                SizedBox(height: 5),
        
                TextButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Signup(),));
                }, child: Text("SignUp"))
              ],
            )

              
          ],
        
        
        
        
        
        ),
      ),



















    );
  }
}