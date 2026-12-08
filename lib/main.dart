import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const HashemSpssApp());
}

class HashemSpssApp extends StatelessWidget {
  const HashemSpssApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'HASHEM SPSS PRO ULTIMATE',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xff42d6d0),
            brightness: Brightness.dark,
            surface: const Color(0xff111d30),
          ),
          scaffoldBackgroundColor: const Color(0xff09111f),
          useMaterial3: true,
        ),
        home: const WorkspaceScreen(),
      );
}

class WorkspaceScreen extends StatefulWidget {
  const WorkspaceScreen({super.key});

  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen> {
  InAppWebViewController? _controller;
  bool _loading = true;
  String? _error;

  Future<bool> _handleBack() async {
    final controller = _controller;
    if (controller != null && await controller.canGoBack()) {
      await controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) async {
          if (!didPop && await _handleBack() && mounted) {
            SystemNavigator.pop();
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                InAppWebView(
                  initialFile: 'assets/web/index.html',
                  initialSettings: InAppWebViewSettings(
                    javaScriptEnabled: true,
                    domStorageEnabled: true,
                    databaseEnabled: true,
                    allowFileAccess: true,
                    allowContentAccess: true,
                    allowFileAccessFromFileURLs: true,
                    allowUniversalAccessFromFileURLs: false,
                    transparentBackground: false,
                    supportZoom: false,
                    disableVerticalScroll: false,
                    disableHorizontalScroll: false,
                    useOnDownloadStart: true,
                    mediaPlaybackRequiresUserGesture: true,
                  ),
                  onWebViewCreated: (controller) {
                    _controller = controller;
                    controller.addJavaScriptHandler(
                      handlerName: 'nativeInfo',
                      callback: (args) => {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(args.isEmpty ? 'HASHEM SPSS PRO' : args.first.toString())),
                          );
                        }
                        return {'ok': true};
                      },
                    );
                  },
                  onLoadStart: (controller, url) {
                    if (mounted) setState(() => _loading = true);
                  },
                  onLoadStop: (controller, url) async {
                    if (mounted) setState(() => _loading = false);
                  },
                  onReceivedError: (controller, request, error) {
                    if (mounted) setState(() {
                      _loading = false;
                      _error = error.description;
                    });
                  },
                  onDownloadStartRequest: (controller, request) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('بدأ تنزيل ملف. إذا لم يظهر في التنزيلات، استخدم أزرار التصدير داخل التطبيق أو شارك الملف من المتصفح.'),
                          duration: Duration(seconds: 4),
                        ),
                      );
                    }
                  },
                ),
                if (_loading)
                  const Align(
                    alignment: Alignment.topCenter,
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                if (_error != null)
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Material(
                      color: const Color(0xff632c3a),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text('تعذر تحميل الواجهة: $_error'),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
}
