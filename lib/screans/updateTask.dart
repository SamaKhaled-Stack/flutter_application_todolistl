import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/provider/providertodo.dart';
import 'package:provider/provider.dart';

class Updatetask extends StatelessWidget {
  final int id;
   Updatetask({super.key, required this.id});
  TextEditingController titlecontroler=TextEditingController();
  GlobalKey<FormState> keyy=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    
    
    final objectprovider=context.read<Providertodo>();
    return Scaffold(
      body: Container(
           padding: EdgeInsets.all(30),
        child:Form (
          key: keyy,
       
          child: Column(
            children: [
              Text("Update", style: TextStyle(color: Colors.teal,fontSize: 50),),
        
              TextFormField(
                decoration: InputDecoration(),
                controller: titlecontroler,
                validator: (value) {
                  if (value==null || value.isEmpty){
                    return "plese enter data";
                  }
                  return null;
                },
              ),
              ElevatedButton(onPressed: () async {
                if (keyy.currentState!.validate()){
                 await objectprovider.update(title:titlecontroler.text , id: id);
                  Navigator.pop(context);
                  
                }
        
              }, child: Text("Update")),
            ],
        
          ),
        ),
      ),
    );
  }
}