import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/injection.dart';
import '../data/nfc_service.dart';

final nfcServiceProvider = Provider<NfcService>((ref) {
  return getIt<NfcService>();
});

class NfcWriteScreen extends ConsumerStatefulWidget {
  final String eventId;
  final String profileId;
  
  const NfcWriteScreen({
    super.key,
    required this.eventId,
    required this.profileId,
  });

  @override
  ConsumerState<NfcWriteScreen> createState() => _NfcWriteScreenState();
}

class _NfcWriteScreenState extends ConsumerState<NfcWriteScreen> {
  bool _isWriting = false;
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

  Future<void> _startWriting() async {
    setState(() {
      _isWriting = true;
      _errorMessage = null;
      _isSuccess = false;
    });

    try {
      final nfcService = ref.read(nfcServiceProvider);
      await nfcService.writeProfileToNFC(
        eventId: widget.eventId,
        profileId: widget.profileId,
      );
      
      setState(() {
        _isSuccess = true;
        _isWriting = false;
      });

      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isWriting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_nfcAvailable) {
      return Scaffold(
        appBar: AppBar(title: const Text('Write to Badge')),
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
        title: const Text('Write to Badge'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Status Icon
              if (_isSuccess)
                const Icon(
                  Icons.check_circle,
                  size: 100,
                  color: Colors.green,
                )
              else if (_isWriting)
                const SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(strokeWidth: 6),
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
                  'Badge Written Successfully!',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                )
              else if (_isWriting)
                Text(
                  'Hold Your Badge Near Your Phone',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                )
              else if (_errorMessage != null)
                Column(
                  children: [
                    Text(
                      'Write Failed',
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
                  'Ready to Write',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              
              const SizedBox(height: 16),
              
              // Instructions
              if (!_isSuccess && !_isWriting && _errorMessage == null)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    'Tap the button below and hold your badge near the back of your phone until writing is complete.',
                    textAlign: TextAlign.center,
                  ),
                ),
              
              const SizedBox(height: 48),
              
              // Action Button
              if (!_isSuccess && !_isWriting)
                ElevatedButton.icon(
                  onPressed: _startWriting,
                  icon: const Icon(Icons.nfc),
                  label: Text(_errorMessage != null ? 'Try Again' : 'Write to Badge'),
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
