import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
  home:Scaffold(
    appBar:AppBar(
      title:Text('My first app',style:TextStyle(color: Colors.white)),
      backgroundColor: Colors.blue,
    ),
    body:Center(
      child: Text(      
        'Hello world',
      style: TextStyle(fontSize: 22,color:Colors.pink[700])),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: null,
      child: Icon(Icons.add,color: Colors.white),
    ),
    ),
   ),
  );
}