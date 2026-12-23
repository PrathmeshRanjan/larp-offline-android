import 'package:flutter/widgets.dart';
import 'package:larp_offline_android/l10n/app_localizations.dart';

extension LabLocalizations on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
