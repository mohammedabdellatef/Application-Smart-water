import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
 import 'package:smart_water_application/screens/Login.dart';
import 'package:smart_water_application/screens/Setting_page.dart';
import 'package:smart_water_application/widgets/categry_card.dart';

void main() {
  runApp(
    DevicePreview(
      defaultDevice: Devices.android.samsungGalaxyS25,
      enabled: true,
      builder: (context) => Start_up_app(),
    ),
  );
}

class Start_up_app extends StatelessWidget {
  const Start_up_app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Smart Water App",
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      home: LoginPage()
    );
  }
}
