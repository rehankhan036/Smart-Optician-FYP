import 'package:flutter/material.dart';

import 'in_app_browser.dart';

void openDemoBrowser(BuildContext context) {
  InAppBrowser.openWithSystemBrowser(
    url: Uri.parse('https://jeeliz.com/demos/jeelizWidgetGitPublicDemo/'),
  );
}
