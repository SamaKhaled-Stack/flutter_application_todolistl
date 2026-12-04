class Autho {
  final bool status;
  final String message;
  final Map? data;

  Autho({required this.status, required this.message, required this.data});
  factory Autho.fromjosin(Map<String,dynamic>josin){
    return Autho(status: josin["status"], message: josin["message"], data: josin["data"]);
  }

 
}