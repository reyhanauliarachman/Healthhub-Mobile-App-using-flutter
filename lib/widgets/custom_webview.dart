import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomWebView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AndroidView(
      viewType: 'plugins.flutter.io/webview',
      creationParams: <String, dynamic>{},
      creationParamsCodec: const StandardMessageCodec(),
    );
  }
}
