import 'package:flutter/material.dart';
import 'package:pertemuan8_1/providers/post_provider.dart';
import 'package:pertemuan8_1/providers/photos_provider.dart'; // ✅ tambah import
import 'package:provider/provider.dart';
import 'post.dart';
import 'photos.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),
        ChangeNotifierProvider(create: (_) => PhotosProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 8 - Consume API',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => PostPage(),
        '/photos': (context) => PhotoPage(),
      },
    );
  }
}
