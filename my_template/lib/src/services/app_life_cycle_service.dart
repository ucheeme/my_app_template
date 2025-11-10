import 'package:flutter/material.dart';

class AppLifecycleService with WidgetsBindingObserver {
  ValueChanged<bool>? _onUpdateAppInBackground;

  AppLifecycleService() {
    WidgetsBinding.instance.addObserver(this);
  }

  // ignore: avoid_setters_without_getters
  set onUpdateAppInBackground(ValueChanged<bool> callback) {
    _onUpdateAppInBackground = callback;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      _onUpdateAppInBackground?.call(false);
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _onUpdateAppInBackground?.call(true);
    }
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
  }
}
