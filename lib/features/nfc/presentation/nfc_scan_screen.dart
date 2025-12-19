import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/di/injection.dart';
import '../data/nfc_service.dart';

final nfcServiceProvider = Provider<NfcService>((ref) {
  return getIt<NfcService>();
});

class NfcScanScreen extends ConsumerStatefulWidget {
  const NfcScanScreen({super.key});

  @override
  ConsumerState<NfcScanScreen> createState() => _NfcScanScreenState();
}

class _NfcScanScreenState extends ConsumerState<NfcScanScreen> {
  bool _isScanning = false;
  bool _isSuccess = false;
  String? _errorMessage;
  bool _nfcAvailable = true;

  @override
  void initState() {
    super.initState();
    _checkNfcAvailability();
  }

  Future<void> _checkNfcAvailability() async {
    final nfcService = ref.read(nfcServiceProvider);
    final available = await nfcService.isNfcAvailable();
    setState(() => _nfcAvailable = available);
  }

  Future<void> _startScanning() async {
    setState(() {
      _isScanning = true;
      _errorMessage = null;
      _isSuccess = false;
    });

    try {
      final nfcService = ref.read(nfcServiceProvider);
      final data = await nfcService.readFromNFC();
      
      setState(() {
        _isSuccess = true;
        _isScanning = false;
      });

      // Navigate to profile view
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        context.push(
          '/events/${data['event_id']}/profile/${data['profile_id']}',
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isScanning = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_nfcAvailable) {
      return Scaffold(
        appBar: AppBar(title: const Text('Scan Badge')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.nfc_outlined,
                size: 80,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 24),
              Text(
                'NFC Not Available',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Your device does not support NFC or it is turned off',
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Badge'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Status Icon/Animation
              if (_isSuccess)
                const Icon(
                  Icons.check_circle,
                  size: 100,
                  color: Colors.green,
                )
              else if (_isScanning)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: CircularProgressIndicator(
                        strokeWidth: 6,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    Icon(
                      Icons.nfc,
                      size: 60,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ],
                )
              else if (_errorMessage != null)
                const Icon(
                  Icons.error,
                  size: 100,
                  color: Colors.red,
                )
              else
                Icon(
                  Icons.nfc,
                  size: 100,
                  color: Theme.of(context).colorScheme.primary,
                ),
              
              const SizedBox(height: 32),
              
              // Status Text
              if (_isSuccess)
                Text(
                  'Profile Loaded!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                )
              else if (_isScanning)
                Text(
                  'Hold Badge Near Your Phone',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                )
              else if (_errorMessage != null)
                Column(
                  children: [
                    Text(
                      'Scan Failed',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _errorMessage!,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                )
              else
                Text(
                  'Ready to Scan',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              
              const SizedBox(height: 16),
              
              // Instructions
              if (!_isSuccess && !_isScanning && _errorMessage == null) ..[
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Tap the button below and hold a badge near the back of your phone to view their profile.',
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Make sure NFC is enabled in your phone settings',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              
              const SizedBox(height: 48),
              
              // Action Button
              if (!_isSuccess && !_isScanning)
                ElevatedButton.icon(
                  onPressed: _startScanning,
                  icon: const Icon(Icons.nfc),
                  label: Text(_errorMessage != null ? 'Try Again' : 'Scan Badge'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
