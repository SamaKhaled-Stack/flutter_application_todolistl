import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
 final  TextEditingController controller;
  final String label;
  final Icon prefiex;
  final Widget? sufiex;
  final bool ob;
   Customtextfield({super.key, required this.label, required this.prefiex, this.sufiex,  this.ob =false, required this.controller});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      
      controller: controller,
      obscureText: ob,

      validator: (value) {
        if (value==null || value.isEmpty){
          return "Plese enter deta";
        }
        else if (label =="UserName" && value.length< 3){
          return "Pleses must be 3 charachter";
        }
         else if (label =="Password" && value.length< 8){
          return "Pleses must be 8 charachter";
        }
         else if (label =="Phone" && value.length != 11){
          return "Pleses must be 11 charachter";
        }
         else if (label =="Email" && ! value.contains("@gmail.com")){
          return "Pleses must be @gmial.com";
        }

      },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefiex,
        suffixIcon: sufiex,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),

      ),

    );
  }
}