import 'dart:async';
import 'dart:convert';
import 'package:nfc_manager/nfc_manager.dart';

class NfcService {
  static const String nfcTypeIdentifier = 'tapit_profile';

  // Check if NFC is available on device
  Future<bool> isNfcAvailable() async {
    return await NfcManager.instance.isAvailable();
  }

  // Write profile data to NFC badge
  Future<void> writeProfileToNFC({
    required String eventId,
    required String profileId,
  }) async {
    try {
      bool isAvailable = await isNfcAvailable();
      if (!isAvailable) {
        throw 'NFC is not available on this device';
      }

      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          try {
            final ndef = Ndef.from(tag);
            
            if (ndef == null) {
              throw 'This badge is not NDEF compatible';
            }

            

            if (!ndef.isWritable) {
              throw 'This badge is not writable';
            }

            // Create JSON payload
            final payload = {
              'type': nfcTypeIdentifier,
              'event_id': eventId,
              'profile_id': profileId,
              'timestamp': DateTime.now().millisecondsSinceEpoch,
            };

            // Create NDEF message with URL and text records
            final message = NdefMessage([
              // URL record (for web preview fallback)
              NdefRecord.createUri(
                Uri.parse('https://tapit.app/p/$eventId/$profileId'),
              ),
              // Text record (for app to read)
              NdefRecord.createText(jsonEncode(payload)),
            ]);

            // Write to NFC
            await ndef.write(message);
            await NfcManager.instance.stopSession();
          } catch (e) {
            await NfcManager.instance.stopSession(errorMessage: e.toString());
            rethrow;
          }
        },
      );
    } catch (e) {
      throw 'Failed to write to NFC: $e';
    }
  }

  // Read profile data from NFC badge
  Future<Map<String, String>> readFromNFC() async {
    try {
      bool isAvailable = await isNfcAvailable();
      if (!isAvailable) {
        throw 'NFC is not available on this device';
      }

      final completer = Completer<Map<String, String>>();

      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          try {
            final ndef = Ndef.from(tag);
            
            if (ndef == null || ndef.cachedMessage == null) {
              throw 'No NDEF message found on badge';
            }

            final records = ndef.cachedMessage!.records;
            
            // Look for text record with JSON payload
            for (var record in records) {
              if (record.typeNameFormat == NdefTypeNameFormat.nfcWellknown) {
                try {
                  // Skip language code byte(s) in text record
                  final languageCodeLength = record.payload[0];
                  final textBytes = record.payload.sublist(languageCodeLength + 1);
                  final text = String.fromCharCodes(textBytes);
                  
                  // Try to parse as JSON
                  final data = jsonDecode(text) as Map<String, dynamic>;
                  
                  if (data['type'] == nfcTypeIdentifier) {
                    completer.complete({
                      'event_id': data['event_id'].toString(),
                      'profile_id': data['profile_id'].toString(),
                    });
                    break;
                  }
                } catch (e) {
                  // Not JSON or wrong format, continue to next record
                  continue;
                }
              }
            }

            await NfcManager.instance.stopSession();
            
            if (!completer.isCompleted) {
              throw 'No valid Tapit profile found on badge';
            }
          } catch (e) {
            await NfcManager.instance.stopSession(errorMessage: e.toString());
            if (!completer.isCompleted) {
              completer.completeError(e);
            }
          }
        },
      );

      return completer.future.timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          NfcManager.instance.stopSession(errorMessage: 'Scan timeout');
          throw 'Scan timeout - please try again';
        },
      );
    } catch (e) {
      throw 'Failed to read NFC: $e';
    }
  }

  // Start continuous NFC scanning
  void startScanning({
    required Function(String eventId, String profileId) onProfileScanned,
    required Function(String error) onError,
  }) {
    NfcManager.instance.startSession(
      onDiscovered: (NfcTag tag) async {
        try {
          final ndef = Ndef.from(tag);
          
          if (ndef == null || ndef.cachedMessage == null) {
            onError('No data found on badge');
            return;
          }

          final records = ndef.cachedMessage!.records;
          
          for (var record in records) {
            if (record.typeNameFormat == NdefTypeNameFormat.nfcWellknown) {
              try {
                final languageCodeLength = record.payload[0];
                final textBytes = record.payload.sublist(languageCodeLength + 1);
                final text = String.fromCharCodes(textBytes);
                final data = jsonDecode(text) as Map<String, dynamic>;
                
                if (data['type'] == nfcTypeIdentifier) {
                  onProfileScanned(
                    data['event_id'].toString(),
                    data['profile_id'].toString(),
                  );
                  return;
                }
              } catch (e) {
                continue;
              }
            }
          }
          
          onError('Invalid badge format');
        } catch (e) {
          onError('Error reading badge: $e');
        }
      },
    );
  }

  // Stop NFC scanning
  Future<void> stopScanning() async {
    await NfcManager.instance.stopSession();
  }

  // Check NFC writing capability
  Future<bool> canWrite() async {
    try {
      final isAvailable = await isNfcAvailable();
      return isAvailable;
    } catch (e) {
      return false;
    }
  }
}
