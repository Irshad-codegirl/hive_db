import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hivelocalstorage/home.dart';
import 'package:hivelocalstorage/model/notes_model.dart';
import 'package:path_provider/path_provider.dart';
 
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  var directry = await getApplicationDocumentsDirectory();
  Hive.init(directry.path);
  Hive.registerAdapter(NotesModelAdapter());
  await Hive.openBox<NotesModel>('notes');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

