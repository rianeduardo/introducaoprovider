import 'package:flutter/material.dart';
import 'package:introducaoprovider/controllers/TaskController.dart';
import 'views/TaskHome.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Taskcontroller(),
      child: MaterialApp(home: HomePage(), debugShowCheckedModeBanner: false),
    ),
  );
}
