import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/models/tolist.dart';
import 'package:flutter_application_todolistl/serves/servestodo.dart';

class Providertodo extends ChangeNotifier {
  ToDolistModel? toDolistModel;

  Future<void> get() async {
    final respons = await Servestodo.getdata();
    toDolistModel = respons;

    notifyListeners();
  }

  Future<void> post({required String title}) async {
    await Servestodo.post(title: title);
    await get();

    notifyListeners();
  }

  Future<void> update({required String title, required int id}) async {
    await Servestodo.update(title: title, id: id);
    await get();

    notifyListeners();
  }

  Future<void> delet({required int id}) async {
    await Servestodo.delet(id: id);
    await get();

    notifyListeners();
  }
}
