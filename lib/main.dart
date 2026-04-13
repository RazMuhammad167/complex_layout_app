import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/core/app_theme.dart';
import 'src/view_models/feed_view_model.dart';
import 'src/views/screens/splash_screen.dart';

void main() {
  runApp(const ComplexLayoutApp());
}

class ComplexLayoutApp extends StatelessWidget {
  const ComplexLayoutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FeedViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Complex Layout App',
        theme: AppTheme.light(),
        home: const SplashScreen(),
      ),
    );
  }
}
