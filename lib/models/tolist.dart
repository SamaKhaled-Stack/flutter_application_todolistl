class Tolist {
  final int id;
  final String title;
  final String ?description;
  final bool isCompleted;
  final String createdAt;

  Tolist({required this.id, required this.title, required this.description, required this.isCompleted, required this.createdAt});
}
class ToDolistModel{
  final  bool status;
  final String message;
  final List<Tolist> listTodo;

  ToDolistModel({required this.status, required this.message, required this.listTodo});

  factory ToDolistModel.fromjosin(Map<String,dynamic>josin){
    final temp =josin["todoList"] 
    .map<Tolist>(
      (item)=>Tolist(id: item["id"], title: item["title"], description: item["description"], isCompleted: item["isCompleted"], createdAt: item["createdAt"])
    ).toList();

    return ToDolistModel(status: josin["status"], message: josin["message"], listTodo: temp);
  }
}