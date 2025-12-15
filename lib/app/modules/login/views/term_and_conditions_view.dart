import 'package:flutter/material.dart';

import 'package:get/get.dart';

class TermAndConditionsView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TermAndConditionsView'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'TermAndConditionsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
