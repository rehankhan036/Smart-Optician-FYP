import 'package:flutter/material.dart';

import 'startup_services_native.dart'
    if (dart.library.html) 'startup_services_web.dart' as platform;

Future<void> initializeStartupServices() =>
    platform.initializeStartupServices();

void listenForStartupMessages(BuildContext context) =>
    platform.listenForStartupMessages(context);
