import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

void main() => runApp(const StudioMobileApp());

class StudioMobileApp extends StatelessWidget {
  const StudioMobileApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'StudioMobile',
    theme: ThemeData.dark(useMaterial3: true).copyWith(
      scaffoldBackgroundColor: const Color(0xFF0C1220),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4B8DFF), brightness: Brightness.dark),
    ),
    home: const EditorScreen(),
  );
}

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});
  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  InAppWebViewController? web;
  int tab = 0;
  final tabs = const ['Escena 3D', 'Explorador', 'Propiedades', 'Código'];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('StudioMobile 0.4', style: TextStyle(fontWeight: FontWeight.bold)),
      actions: [IconButton(tooltip: 'Restablecer escena', onPressed: () => web?.evaluateJavascript(source: "resetScene()"), icon: const Icon(Icons.refresh))],
    ),
    body: Column(children: [
      Expanded(child: InAppWebView(
        initialFile: 'assets/editor.html',
        initialSettings: InAppWebViewSettings(javaScriptEnabled: true, transparentBackground: true, allowsInlineMediaPlayback: true),
        onWebViewCreated: (c) => web = c,
      )),
      SafeArea(top: false, child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
        children: List.generate(tabs.length, (i) => Padding(
          padding: const EdgeInsets.all(5), child: ChoiceChip(label: Text(tabs[i]), selected: tab == i,
            onSelected: (_) { setState(() => tab = i); web?.evaluateJavascript(source: "setPanel('$i')"); }),
        )),
      )))
    ]),
  );
}
