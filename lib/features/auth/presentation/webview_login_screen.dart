import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/auth/auth_controller.dart';
import '../../../core/auth/auth_providers.dart';
import '../../../l10n/app_localizations.dart';

/// Embeds the real hosted login page (auth.butceyonet.com) so the user sees
/// the same login/forgot-password/register flows as the web app. We
/// intercept the final redirect (which carries the tokens as query params)
/// before the WebView actually navigates to it — that URI never resolves to
/// a real page, it only exists as a signal to hand back to the app.
class WebViewLoginScreen extends ConsumerStatefulWidget {
  const WebViewLoginScreen({super.key});

  @override
  ConsumerState<WebViewLoginScreen> createState() => _WebViewLoginScreenState();
}

class _WebViewLoginScreenState extends ConsumerState<WebViewLoginScreen> {
  late final WebViewController _controller;
  double _progress = 0;
  bool _completing = false;

  @override
  void initState() {
    super.initState();
    final authRepository = ref.read(authRepositoryProvider);
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onProgress: (progress) {
          if (mounted) setState(() => _progress = progress / 100);
        },
        onNavigationRequest: (request) {
          if (authRepository.isLoginRedirect(request.url)) {
            _handleRedirect(Uri.parse(request.url));
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ))
      ..loadRequest(authRepository.buildAuthorizeUrl());
  }

  Future<void> _handleRedirect(Uri redirectUri) async {
    if (_completing) return;
    _completing = true;

    final success = await ref.read(authControllerProvider.notifier).completeLoginFromRedirect(redirectUri);
    if (!mounted) return;

    if (success) {
      // The router's redirect guard takes over from here once auth state
      // updates — nothing else to do.
      return;
    }

    final message = ref.read(authControllerProvider).error?.toString() ?? AppLocalizations.of(context).loginRedirectError;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    _completing = false;
    _controller.loadRequest(ref.read(authRepositoryProvider).buildAuthorizeUrl());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).loginTitle)),
      body: Column(
        children: [
          if (_progress < 1) LinearProgressIndicator(value: _progress == 0 ? null : _progress),
          Expanded(child: WebViewWidget(controller: _controller)),
        ],
      ),
    );
  }
}
