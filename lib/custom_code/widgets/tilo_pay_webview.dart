// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TiloPayWebview extends StatefulWidget {
  const TiloPayWebview({
    super.key,
    required this.width,
    required this.height,
    required this.url,
    required this.amount,
    required this.userRef,
    required this.successRedirect,
    this.onSuccess,
  });

  final double width;
  final double height;
  final String url;
  final double amount;
  final DocumentReference userRef;
  final String successRedirect;
  final Future Function()? onSuccess;

  @override
  State<TiloPayWebview> createState() => _TiloPayWebviewState();
}

class _TiloPayWebviewState extends State<TiloPayWebview> {
  late final WebViewController _controller;
  bool isLoading = true;
  bool _transactionProcessed = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onUrlChange: (UrlChange change) {
            _checkUrl(change.url ?? '');
          },
          onPageStarted: (url) => setState(() => isLoading = true),
          onPageFinished: (url) => setState(() => isLoading = false),
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  void _checkUrl(String url) {
    if (url == widget.successRedirect && !_transactionProcessed) {
      _transactionProcessed = true;
      _processTransaction();
    }
  }

  Future<void> _processTransaction() async {
    try {
      final batch = FirebaseFirestore.instance.batch();

      batch.update(widget.userRef, {
        'balance': FieldValue.increment(widget.amount),
      });

      batch.set(
        FirebaseFirestore.instance.collection('movimientos').doc(),
        {
          'valor': widget.amount,
          'fecha': FieldValue.serverTimestamp(),
          'idusuario': widget.userRef,
          'tipo': 'Recarga',
        },
      );

      await batch.commit();
      await widget.onSuccess?.call();

      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      _transactionProcessed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (isLoading)
            const Center(
              child: CircularProgressIndicator(
                color: Colors.blue,
                strokeWidth: 3,
              ),
            ),
        ],
      ),
    );
  }
}
