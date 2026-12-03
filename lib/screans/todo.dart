import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/custom/customtodo.dart';
import 'package:flutter_application_todolistl/provider/providertodo.dart';
import 'package:flutter_application_todolistl/screans/updateTask.dart';
import 'package:provider/provider.dart';

class Todo extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<Providertodo>(
        builder: (context, value, child) {
          final task = value.toDolistModel?.listTodo;

          if (task == null) {
            value.get();
            return Center(child: CircularProgressIndicator());
          }
          return Column(
            children: [
              Text("${task.length} Tasks"),

              ListView.builder(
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
            ],
          );
        },
      ),
    );
  }
}
