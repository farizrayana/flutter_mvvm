import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'data/repositories/post_repository.dart';
import 'data/services/post_service.dart';
import 'ui/viewmodels/post_viewmodel.dart';
import 'ui/views/post_view.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Service -> Repository -> ViewModel, dirakit di sini (root aplikasi).
    final service = PostService(baseUrl: dotenv.env['API_SERVER_URL']!);
    final repository = PostRepository(service);

    return ChangeNotifierProvider(
      create: (_) => PostViewModel(repository)..loadPosts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter MVVM',
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const PostView(),
      ),
    );
  }
}
