import 'package:deep_linking_app/deep_links/deep_link_handler.dart';
import 'package:deep_linking_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final DeepLinkHandler deepLinkHandler = DeepLinkHandler();

  @override
  void initState() {
    super.initState();

    deepLinkHandler.init();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(navigatorKey: navigatorKey, home: HomeScreen());
  }
}
