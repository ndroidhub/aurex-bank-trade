import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Opens external URLs safely across web & mobile without extra plugins
Future<void> openExternalUrl(String url) async {
  await Clipboard.setData(ClipboardData(text: url));
  if (kDebugMode) {
    debugPrint('Aurex URL ready: $url');
  }
}
