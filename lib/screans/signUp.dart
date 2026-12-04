import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/custom/customtextfield.dart';
import 'package:flutter_application_todolistl/provider/provideratho.dart';
import 'package:flutter_application_todolistl/screans/login.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  TextEditingController nameController =TextEditingController();
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController =TextEditingController();
  TextEditingController phoneController =TextEditingController();
  GlobalKey<FormState> keyy=GlobalKey<FormState>();
   Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final objectprovider=context.read<Provideratho>();

    return Scaffold(
      appBar: AppBar(title: Text("SignUp",style: TextStyle(fontSize: 30,color: Colors.black),),centerTitle: true,),

      body:Form(
        key: keyy,
        child: Column(
        
          children: [
            Customtextfield(label: "UserName", prefiex: Icon(Icons.person), controller: nameController ),
            SizedBox(height: 20,),
            Customtextfield(label: "Email", prefiex: Icon(Icons.email), controller: emailController ),
            SizedBox(height: 20,),
        
            Customtextfield(label: "Phone", prefiex: Icon(Icons.phone), controller: phoneController ),
            SizedBox(height: 20,),
        
            Customtextfield(label: "Password", prefiex: Icon(Icons.lock), controller: passwordController,ob: true, sufiex: Icon(Icons.visibility_off), ),
            SizedBox(height: 20,),
        
            ElevatedButton(onPressed: () async {
              if (keyy.currentState !.validate()){
                final sucses=await objectprovider.signup(phone: phoneController.text, name: nameController.text, password: passwordController.text, email: emailController.text);
        
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(objectprovider.autho!.message)));
                   if (sucses ){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                   }
               
        
        
              }
            }, child: Text("SignUp")),
        
            SizedBox(height: 20,),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                
                Text("Already Have acount") ,
        
                SizedBox(height: 5),
        
                TextButton(onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => Login(),));
                }, child: Text("Login"))
              ],
            )
        
        
              
          ],
          
        
        
        
          
          
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        ),
      ),



















    );
  }
}