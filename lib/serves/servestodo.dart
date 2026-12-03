import 'package:dio/dio.dart';
import 'package:flutter_application_todolistl/models/tolist.dart';

class Servestodo {
   static Dio dio = Dio();

  static  Future<ToDolistModel> getdata() async{
    try{
      Response response =await dio.get(" https://mytodoapi.runasp.net/api/TodoItems/");

      return ToDolistModel.fromjosin(response.data);
    } on DioException catch(dioerror){
        throw Exception(dioerror.message);
    }
  }

  static  Future<void> post({required String title}) async{
    try{
      Response response =await dio.post(" https://mytodoapi.runasp.net/api/TodoItems/", 
      data: {
        "Title":title,
      }
      
      );

    } on DioException catch(dioerror){
        throw Exception(dioerror.message);
    } 
     catch (other){
      throw Exception("other erorr ${other.toString()}");
     }


  }
  static  Future<void> update({required String title, required int id}) async{
    try{
      Response response =await dio.put(" https://mytodoapi.runasp.net/api/TodoItems/${id}", 
      data: {
        "Title":title,
      
      }
      
      );

    } on DioException catch(dioerror){
        throw Exception(dioerror.message);
    } 
     catch (other){
      throw Exception("other erorr ${other.toString()}");
     }


  }
  static  Future<void> delet({ required int id}) async{
    try{
      Response response =await dio.put(" https://mytodoapi.runasp.net/api/TodoItems/${id}");
    

    } on DioException catch(dioerror){
        throw Exception(dioerror.message);
    } 
     catch (other){
      throw Exception("other erorr ${other.toString()}");
     }


  }
}
