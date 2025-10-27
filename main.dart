import 'package:demo_prj/get.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
void main(){
  runApp(GetMaterialApp(
    home:MyApp()));
}
class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
  final Controller c= Get.put(Controller());
    return MaterialApp(
      title: "GetX ",
      home: Scaffold(
        body:Center(
          child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
          Obx(()=>Text("count${c.counts}"),), 
           ElevatedButton(onPressed: (){
            c.increment();
           }, child: Text("press")),
           ElevatedButton(onPressed: (){Get.to(NewApp());}, child: Icon(Icons.next_plan_rounded)),
            ],
          ),
        ) ,
      ),
    );
  }
}class NewApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final Controller c= Get.find();
    return Scaffold(
      body: Center(child: Text("Total count is: ${c.counts}")),
    );
  }
}