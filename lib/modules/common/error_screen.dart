import 'package:flutter/material.dart';
import 'package:handy_man/utils/extensions.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.locale.pageNotFound),
      ),
      body: Center(
        child: Text(
          context.locale.pageNotFoundDescription,
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
