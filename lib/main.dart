import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uas_mobile_dev/routers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'UAS Mobile Dev',
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.login,
      getPages: Routes.myPages,
    );
  }
}