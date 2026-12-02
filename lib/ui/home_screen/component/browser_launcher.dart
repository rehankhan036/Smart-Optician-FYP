import 'package:flutter/material.dart';

import 'browser_launcher_native.dart'
    if (dart.library.html) 'browser_launcher_web.dart' as platform;

void openDemoBrowser(BuildContext context) => platform.openDemoBrowser(context);
