import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note_app/notaapp_controller.dart';

class NoteappScreen extends StatefulWidget {
  @override
  State<NoteappScreen> createState() => _NoteappScreenState();
}

class _NoteappScreenState extends State<NoteappScreen> {

  TextEditingController titleController=TextEditingController();
  TextEditingController subtitleController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();
  TextEditingController dateController=TextEditingController();

  final NotaappController n=Get.put(NotaappController());
  @override

  Widget build(BuildContext context){
    return Scaffold(appBar: AppBar(title: Text("NoteApp"),
    backgroundColor: Colors.blue,
    ),
    body: Obx(()=>n.noteList.isEmpty
    ? Center(child: Text("No notes added!"))
    :Padding(padding: const EdgeInsets.all(15.0),
    child: GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10),
       itemBuilder: (context, index){
        return Container(
          decoration:BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(25)
          ) ,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      n.noteList[index]['title'],
                      style: TextStyle(
                        fontSize: 20,fontWeight: FontWeight.bold
                      ),
                      
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: (){},
                     icon: Icon(Icons.delete,color: Colors.red))
                  ],
                ),
                Text(
                  n.noteList[index]['subtitle'],
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
                Text(
                  n.noteList[index]['description'],
                  style: TextStyle(
                    fontSize: 15,
                  ),
                ),
                Text(
                  n.noteList[index]['date'],
                  style: TextStyle(
                    fontSize: 20,fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
            ),
        );
       },
       itemCount: n.noteList.length,
    )
    ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: (){
        showModalBottomSheet(context: context, 
        builder: (BuildContext context){
          return Container(
            child: Padding(padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: "Title",border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: subtitleController,
                  decoration: InputDecoration(
                    labelText: "SubTitle",border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: "Description",
                    border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: dateController,
                  decoration: InputDecoration(
                  labelText: "Date",border: OutlineInputBorder()
                ),),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(onPressed: (){
                      if (titleController.text.isNotEmpty &&
                      subtitleController.text.isNotEmpty &&
                      descriptionController.text.isNotEmpty &&
                      dateController.text.isNotEmpty){
                        n.addNote(
                          titleController.text,
                          subtitleController.text,
                          descriptionController.text,
                          dateController.text);
                        
                      }

                    },
                      
                   child: Text("Add")),
                    SizedBox(width: 15),
                    ElevatedButton(onPressed: (){}, child: Text("Cancel"))
                  ],
                )
              ],
            ),
            ),
          );
        });
      },
      child: Text("+"),
    ),
    );
  }
}
