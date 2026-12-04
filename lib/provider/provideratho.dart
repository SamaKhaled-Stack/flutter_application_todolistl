import 'package:flutter/material.dart';
import 'package:flutter_application_todolistl/models/autho.dart';
import 'package:flutter_application_todolistl/serves/servesautho.dart';

class Provideratho extends ChangeNotifier {
  Autho ? autho;

  Future<bool> login({required String password ,required String email}) async {
    final response = await Servesautho.login(password: password, email: email);
        autho=response;
        notifyListeners();
        return response.status;

  }
  Future <bool> signup ({ required String phone ,required String name,required String password ,required String email})async{
    final response= await Servesautho.signup(phone: phone, name: name, password: password, email: email);

    autho=response;
    notifyListeners();
    return response.status;
  }
}