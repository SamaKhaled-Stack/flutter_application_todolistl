
import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/models/tolist.dart';

class Customtodo extends StatelessWidget {
  final Tolist tolist;
  final String textTiltle;
  final VoidCallback onDelet;
  final VoidCallback onedit;

  Customtodo({
    required this.tolist,
    required this.textTiltle,
    required this.onDelet,
    required this.onedit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      
      child: ListTile(
        title: Text(textTiltle),

        trailing: SizedBox(
          width: 110,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onedit,
                icon: Icon(
                  Icons.edit,
                  color: Colors.blue,
                ),
              ),

              IconButton(
                onPressed: onDelet,
                icon: Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
