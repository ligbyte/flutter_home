import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import 'core.dart';
import 'init.dart';

class App {
  static void run() async {
    await initialize();
    runApp(entry);
    await initializeLate();
  }

  static Widget get entry {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return Core();
      },
    );
  }
}
