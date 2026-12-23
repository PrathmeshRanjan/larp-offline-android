import 'package:flutter/services.dart';

class DeviceReminderAdapter {
  const DeviceReminderAdapter();

  static const _channel = MethodChannel('ai.larp/reminders');

  Future<bool> isAvailable() async {
    try {
      return await _channel.invokeMethod<bool>('isAvailable') ?? false;
    } on MissingPluginException {
      return false;
    }
  }

  Future<String?> captureZone() => _channel.invokeMethod<String>('timeZone');

  Future<void> reconcile() => _channel.invokeMethod<void>('reconcile');

  Future<void> openPermissions() => _channel.invokeMethod<void>('openPermissions');
}
