import 'package:dio/dio.dart';
import 'package:flutter_application_todolistl/models/autho.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Servesautho {
  static Dio dio =Dio();

  static Future<Autho> login ({ required String password ,required String email}) async{
    try{
      Response response =await dio.post("https://e-shoppingapi.runasp.net/api/auth/login", data: {
        "Email":email,
        "Password":password,

      });
      Autho autho = Autho.fromjosin(response.data);

      SharedPreferences preferences =await SharedPreferences.getInstance();

      await preferences.setString("token", autho.data!["token"]);

      return autho;

    } on DioException catch(dioerror){
      throw Exception(dioerror.message);
    } catch(other){
      throw Exception("other error ${other.toString()}");
    }
  }
  static Future< Autho> signup({ required String phone ,required String name,required String password ,required String email}) async{
    try{
      Response response =await dio.post("https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
         "Email":email,
        "Password":password,
        "Phone":phone,
        "UserName":name,
      });
      return Autho.fromjosin(response.data);
      

      
      
    }on DioException catch(dioerror){
      throw Exception(dioerror.message);
    } catch(other){
      throw Exception("other error ${other.toString()}");
    }

  }
}