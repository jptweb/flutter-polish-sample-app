import 'package:flutter/material.dart';

import 'pages/animate_page.dart';
import 'pages/confetti_page.dart';
import 'pages/home_page.dart';
import 'pages/lottie_page.dart';
import 'pages/share_page.dart';
import 'pages/skeletonizer_page.dart';

void main() => runApp(const ShowcaseApp());

class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IGME-340 polish packages',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/animate': (_) => const AnimatePage(),
        '/skeletonizer': (_) => const SkeletonizerPage(),
        '/lottie': (_) => const LottiePage(),
        '/confetti': (_) => const ConfettiPage(),
        '/share': (_) => const SharePage(),
      },
    );
  }
}
