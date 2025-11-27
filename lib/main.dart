import 'package:flutter/material.dart';
import 'package:responsi/api.dart';
import 'package:responsi/home.dart';
import 'package:responsi/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final username = prefs.getString('username') ?? '';

  // final prefs = await SharedPreferences.getInstance();
  // await prefs.setBool('isLoggedIn', true);
  // await prefs.setString('username', "Sayang");

  runApp(MyApp(username: username));
}

class MyApp extends StatelessWidget {
  final String username;
  const MyApp({super.key, required this.username});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: username.isEmpty ? LoginPage() : Home(),
      // home: Home(),
      debugShowCheckedModeBanner: false,
    );
  }
}
