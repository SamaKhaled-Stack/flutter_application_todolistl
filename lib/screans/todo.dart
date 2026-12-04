import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/custom/customtodo.dart';
import 'package:flutter_application_todolistl/provider/providertodo.dart';
import 'package:flutter_application_todolistl/screans/addTask.dart';
import 'package:flutter_application_todolistl/screans/updateTask.dart';
import 'package:provider/provider.dart';

class Todo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.teal,
      child: Scaffold(
        backgroundColor: Colors.teal,
        body: Consumer<Providertodo>(
          builder: (context, value, child) {
            final task = value.toDolistModel?.listTodo;
      
            if (task == null) {
              
              return Center(child: CircularProgressIndicator());
            }
            Row(
              children: [
                  Icon(Icons.featured_play_list,size: 40,color: Colors.white,),
                  SizedBox(height: 20,),
      
                  Text("ToDoList",style: TextStyle(color: Colors.teal,fontSize: 50),),
              ],
            );
            return Column(
              children: [
              
          SizedBox(height: 20,),
                
                
                Text("${task.length} Tasks") ,
      
                Expanded(
                  child: ListView.builder(
                    itemCount: task.length,
                    itemBuilder: (context, index) {
                      final temp = task[index];
                      return Customtodo(
                        textTiltle: temp.title,
                        tolist: temp,
                        onDelet: () async {
                          await value.delet(id: temp.id);
                        },
                  
                        onedit: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Updatetask(id: temp.id),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
             FloatingActionButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Addtask(), ),);
             },
             child: Icon(Icons.add),
             ) ,
             
              ],
            );
          },
        ),
      ),
    );
  }
}
//ll