import 'package:flutter/foundation.dart';

enum ShellTab { home, favorites, shopping }

/// Tab aktif di Main Shell. Dipakai juga oleh tombol "Jelajahi Resep" dan
/// aksi SnackBar "Lihat Belanja" untuk berpindah tab dari layar lain.
class ShellProvider extends ChangeNotifier {
  ShellTab _tab = ShellTab.home;

  ShellTab get tab => _tab;

  void goTo(ShellTab tab) {
    if (_tab == tab) return;
    _tab = tab;
    notifyListeners();
  }
}
