import 'dart:async';

import 'package:flutter/material.dart';

/// Satu pintu untuk menampilkan SnackBar MeatWise.
///
/// Selain menyetel `duration: 4s` dan `persist: false`, helper ini juga
/// menjalankan `Timer` manual untuk memanggil `controller.close()` tepat
/// setelah 4 detik sehingga SnackBar tetap hilang otomatis pada iOS/Android
/// bahkan ketika `SnackBarAction` atau mode aksesibilitas aktif.
abstract final class AppSnackBar {
  static const Duration duration = Duration(seconds: 4);

  static Timer? _dismissTimer;
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>? _active;

  /// Terima [ScaffoldMessengerState] (bukan BuildContext) agar aman dipanggil
  /// setelah `await`: ambil `ScaffoldMessenger.of(context)` sebelum await.
  static void show(
    ScaffoldMessengerState messenger, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final hasAction = actionLabel != null && onAction != null;
    dismiss(messenger);

    late final ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
    controller;
    controller = messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        persist: false,
        action: hasAction
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
    _active = controller;

    _dismissTimer = Timer(duration, () {
      if (_active == controller && messenger.mounted) {
        controller.close();
      }
    });

    controller.closed.whenComplete(() {
      if (_active == controller) {
        _dismissTimer?.cancel();
        _dismissTimer = null;
        _active = null;
      }
    });
  }

  /// Menutup SnackBar aktif dan membatalkan timer-nya.
  static void dismiss(ScaffoldMessengerState messenger) {
    _dismissTimer?.cancel();
    _dismissTimer = null;
    _active = null;
    if (messenger.mounted) {
      messenger.clearSnackBars();
    }
  }
}
