import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_project/pages/menu_page.dart';
import 'package:my_project/theme/colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentScreen extends StatefulWidget {
  final String snapToken;

  const PaymentScreen({Key? key, required this.snapToken}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late WebViewController _controller;
  bool _isLoading = true;
  String _statusText = 'Memproses pembayaran...';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      /// CUSTOM HEADER
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),

            /// STATUS INFO
            _buildStatusBar(),

            /// WEBVIEW AREA
            Expanded(
              child: Stack(
                children: [
                  WebView(
                    initialUrl:
                        'https://app.sandbox.midtrans.com/snap/v2/vtweb/${widget.snapToken}',
                    javascriptMode: JavascriptMode.unrestricted,
                    onWebViewCreated: (controller) {
                      _controller = controller;
                    },
                    onPageFinished: (_) {
                      setState(() => _isLoading = false);
                    },
                    navigationDelegate: (request) {
                      if (request.url.contains('finish')) {
                        _goToMenu();
                      } else if (request.url.contains('unfinish')) {
                        _showMessage('Pembayaran dibatalkan');
                      } else if (request.url.contains('error')) {
                        _showMessage('Terjadi kesalahan pembayaran');
                      }
                      return NavigationDecision.navigate;
                    },
                  ),

                  /// LOADING OVERLAY
                  if (_isLoading)
                    Container(
                      color: Colors.white.withOpacity(0.8),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                ],
              ),
            ),

            /// FOOTER INFO
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  /// ================= HEADER =================
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pembayaran',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Midtrans Secure Payment',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ================= STATUS BAR =================
  Widget _buildStatusBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: primaryColor.withOpacity(0.1),
      child: Center(
        child: Text(
          _statusText,
          style: GoogleFonts.outfit(
            color: primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// ================= FOOTER =================
  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock, size: 16, color: Colors.grey),
          const SizedBox(width: 6),
          Text(
            'Transaksi aman diproses oleh Midtrans',
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  /// ================= HELPERS =================
  void _goToMenu() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MenuPage()),
      (_) => false,
    );
  }

  void _showMessage(String message) {
    setState(() {
      _statusText = message;
      _isLoading = false;
    });
  }
}
