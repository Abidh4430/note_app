import 'package:get/get.dart';

class NotaappController extends GetxController{
  RxList noteList=[].obs;

  void addNote(String title,String subtitle,String description,String date){
    noteList.add({
      'title':title,
      'subtitle':subtitle,
      'description':description,
      'date':date,
    });
    print(noteList);
  }
}