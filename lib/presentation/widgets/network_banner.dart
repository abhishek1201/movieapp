import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkBanner extends StatefulWidget {
  const NetworkBanner({super.key});

  @override
  State<NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends State<NetworkBanner> {
  bool _offline = false;
  final Connectivity _connectivity = Connectivity();
  late final Stream<List<ConnectivityResult>> _stream;

  @override
  void initState() {
    super.initState();

    _stream = _connectivity.onConnectivityChanged;

    _stream.listen((results) {
      // results is now a list (e.g., [ConnectivityResult.wifi])
      final hasConnection = results.isNotEmpty &&
          results.first != ConnectivityResult.none;

      if (_offline == hasConnection) {
        setState(() => _offline = !hasConnection);
      }
    });

    // Check initial connectivity
    _checkInitialStatus();
  }

  Future<void> _checkInitialStatus() async {
    final results = await _connectivity.checkConnectivity();
    final hasConnection =
        results.isNotEmpty && results.first != ConnectivityResult.none;
    setState(() => _offline = !hasConnection);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: _offline ? 40 : 0,
      color: Colors.redAccent,
      child: _offline
          ? const Center(
        child: Text(
          '⚠️ You are offline',
          style: TextStyle(color: Colors.white),
        ),
      )
          : null,
    );
  }
}
