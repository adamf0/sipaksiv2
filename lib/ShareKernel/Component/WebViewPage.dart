import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:sipaksi/ShareKernel/Component/WebBlocked.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;

class WebViewPage extends StatefulWidget {
  final String link;
  final String? title;
  final String? urlConfig;
  final bool acceptRule;
  const WebViewPage({
    this.title,
    required this.link,
    this.urlConfig,
    this.acceptRule = true,
  });

  @override
  State<WebViewPage> createState() => WebViewPageState();
}

class WebViewPageState extends State<WebViewPage> {
  WebViewController? _controller;
  bool _canGoBack = false;
  bool _canGoForward = false;
  bool _blocked = false;
  List<String> allowedHosts = [];

  @override
  void initState() {
    super.initState();
    _loadConfig().then((_) {
      if (!mounted) return;
      _initWebView();
    });
  }

  Future<void> _loadConfig() async {
    try {
      if (widget.urlConfig == null)
        throw Exception("url configurasi tidak ditemukan");

      final response = await http.get(Uri.parse(widget.urlConfig!));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print("configWebView: ${data.toString()}");
        allowedHosts = List<String>.from(data["allowedHosts"]);
      } else {
        print("tidak dapat akses configWebView");
        allowedHosts = ["drive.google.com"];
      }
    } catch (e) {
      print("bermasalah dalam memuat configWebView: $e");
      allowedHosts = ["drive.google.com"];
    }
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            final uri = Uri.parse(request.url);

            if (!widget.acceptRule) {
              return NavigationDecision.navigate;
            } else if (widget.acceptRule &&
                allowedHosts.any((host) => uri.host.contains(host))) {
              return NavigationDecision.navigate;
            } else {
              if (!mounted) return NavigationDecision.prevent;
              setState(() {
                _blocked = true;
              });
              return NavigationDecision.prevent;
            }
          },
          onPageFinished: (_) async {
            if (!mounted || _controller == null) return;
            final back = await _controller!.canGoBack();
            final forward = await _controller!.canGoForward();
            setState(() {
              _canGoBack = back;
              _canGoForward = forward;
            });
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.link));

    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue.shade300,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        title: widget.title == null
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  widget.title!,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
      body: allowedHosts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: _blocked
                      ? WebBlocked()
                      : _controller == null
                          ? const Center(child: CircularProgressIndicator())
                          : WebViewWidget(controller: _controller!),
                ),
                if (!_blocked && _controller != null)
                  WebNavigationBar(
                    controllerGetter: () => _controller!,
                    canGoBack: _canGoBack,
                    canGoForward: _canGoForward,
                    onStateChanged: (back, forward) {
                      if (!mounted) return;
                      setState(() {
                        _canGoBack = back;
                        _canGoForward = forward;
                      });
                    },
                  ),
              ],
            ),
    );
  }
}

class WebNavigationBar extends StatelessWidget {
  final WebViewController Function() controllerGetter;
  final bool canGoBack;
  final bool canGoForward;
  final void Function(bool back, bool forward) onStateChanged;

  const WebNavigationBar({
    Key? key,
    required this.controllerGetter,
    required this.canGoBack,
    required this.canGoForward,
    required this.onStateChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = controllerGetter();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.blue.shade100,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back,
                color: canGoBack ? Colors.black : Colors.grey),
            onPressed: canGoBack
                ? () async {
                    await controller.goBack();
                    final back = await controller.canGoBack();
                    final forward = await controller.canGoForward();
                    onStateChanged(back, forward);
                  }
                : null,
          ),
          IconButton(
            icon: Icon(Icons.arrow_forward,
                color: canGoForward ? Colors.black : Colors.grey),
            onPressed: canGoForward
                ? () async {
                    await controller.goForward();
                    final back = await controller.canGoBack();
                    final forward = await controller.canGoForward();
                    onStateChanged(back, forward);
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.reload(),
          ),
        ],
      ),
    );
  }
}
