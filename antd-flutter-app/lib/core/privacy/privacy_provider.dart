import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 隐私政策同意状态（持久化，默认未同意）。
class AntdPrivacyNotifier extends Notifier<bool> {
  static const String prefsKey = 'privacy_agreed';

  @override
  bool build() => false;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(prefsKey) ?? false;
  }

  Future<void> agree() async {
    state = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(prefsKey, true);
  }
}

final antdPrivacyAgreedProvider = NotifierProvider<AntdPrivacyNotifier, bool>(
  AntdPrivacyNotifier.new,
);
