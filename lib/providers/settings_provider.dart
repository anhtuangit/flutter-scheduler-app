import 'package:flutter/foundation.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  bool _notificationEnabled = true;

  bool get notificationEnabled => _notificationEnabled;

  Future<void> loadSettings() async {
    _notificationEnabled = await StorageService.isNotificationEnabled();
    notifyListeners();
  }

  Future<void> setNotificationEnabled(bool enabled) async {
    _notificationEnabled = enabled;
    await StorageService.setNotificationEnabled(enabled);
    notifyListeners();
  }

  Future<void> clearAllData() async {
    await StorageService.clearAllData();
    _notificationEnabled = true;
    notifyListeners();
  }
}
