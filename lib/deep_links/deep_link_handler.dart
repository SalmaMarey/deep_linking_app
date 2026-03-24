import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import '../screens/product_screen.dart';
import '../main.dart';

class DeepLinkHandler {
  final AppLinks _appLinks = AppLinks();

  StreamSubscription? _sub;

  void init() async {
    final uri = await _appLinks.getInitialLink();

    if (uri != null) {
      _openProduct(uri);
    }

    _sub = _appLinks.uriLinkStream.listen((uri) {
      _openProduct(uri);
    });
  }

  void _openProduct(Uri uri) {
    if (uri.host == "product") {
      final id = int.parse(uri.pathSegments[0]);

      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => ProductScreen(id: id)),
      );
    }
  }

  void dispose() {
    _sub?.cancel();
  }
}
