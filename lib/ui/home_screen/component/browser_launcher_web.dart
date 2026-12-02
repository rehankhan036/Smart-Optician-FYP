import 'package:flutter/material.dart';

void openDemoBrowser(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('The in-app browser is not available on web.')),
  );
}
