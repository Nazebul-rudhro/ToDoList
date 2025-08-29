import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo/screen/todo.dart';

import 'form_screen.dart';

class HomeScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return HomeScreenState();
  }

}

class HomeScreenState  extends State<HomeScreen>{
  List<ToDo> todoList = [];
  List<bool> isSelectedList = [];
  // bool isSelected = false;
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text("TODO Apps", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),),
       backgroundColor: Colors.teal,
     ),


     body: ListView.builder(
       itemCount: todoList.length,
         itemBuilder: (context, index){
         var item = todoList[index];
       return ListTile(

         title: Text(item.title.toString()),
         subtitle: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text(item.description.toString()),
             Text(DateTime.now().toString()),
           ],
         ),
         trailing: Text(item.status.toString()),
         selected: isSelectedList[index],
         selectedTileColor: Colors.tealAccent,
         selectedColor: Colors.black,
         onTap: (){
           setState(() {
             isSelectedList[index] = !isSelectedList[index];
           });
         },
       );

     }
     
     ),



     floatingActionButton: FloatingActionButton(onPressed: () async {
       ToDo? todo = await Navigator.push(context, MaterialPageRoute(builder: (context)=>FormScreen()));
       setState(() {
         if(todo != null){
           todoList.add(todo);
           isSelectedList.add(false);
         }
       });
     }, child: Icon(Icons.add, color: Colors.teal,),),
   );
  }
}

