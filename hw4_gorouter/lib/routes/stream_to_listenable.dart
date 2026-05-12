import 'dart:async';

import 'package:flutter/foundation.dart';

class StreamToListenable extends ChangeNotifier {
  StreamToListenable(List<Stream<dynamic>> streams) {
    for (final stream in streams) {
      final subscription = stream.asBroadcastStream().listen(_notify);
      _subscriptions.add(subscription);
    }
  }

  final List<StreamSubscription<dynamic>> _subscriptions =
      <StreamSubscription<dynamic>>[];

  void _notify(dynamic _) {
    notifyListeners();
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }
}
