import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_theme.dart';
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
      backgroundColor: AppTheme.primaryColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Spacer(),
                  const Text(
                    'Write to Badge',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 48),
                ],
              ),
              const Spacer(),
              
              // NFC Icon with Animation
              Stack(
                alignment: Alignment.center,
                children: [
                  if (_isWriting) ..[
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.accentColor.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                    ),
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.accentColor.withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                    ),
                  ],
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isSuccess 
                          ? AppTheme.successColor 
                          : _errorMessage != null
                              ? AppTheme.errorColor
                              : AppTheme.accentColor,
                      boxShadow: [
                        BoxShadow(
                          color: (_isSuccess 
                              ? AppTheme.successColor 
                              : _errorMessage != null
                                  ? AppTheme.errorColor
                                  : AppTheme.accentColor).withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isSuccess
                          ? Icons.check
                          : _errorMessage != null
                              ? Icons.close
                              : Icons.contactless,
                      size: 60,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              
              const SizedBox(height: 40),
              
              // Status Badge
              if (_isWriting)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.accentColor),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppTheme.accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'READY TO SCAN',
                        style: TextStyle(
                          color: AppTheme.accentColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              
              // Status Text
              Text(
                _isSuccess
                    ? 'Badge Written!'
                    : _isWriting
                        ? 'Tapit Ready'
                        : _errorMessage != null
                            ? 'Write Failed'
                            : 'Ready to Write',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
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
              
              const Spacer(),
              
              // Action Button
              if (!_isSuccess && !_isWriting)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _startWriting,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: AppTheme.textSecondary.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: Text(
                      _errorMessage != null ? 'Try Again' : 'Start Writing',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
