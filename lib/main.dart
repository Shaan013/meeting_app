import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_quotes/core/constant/appDbBox.dart';
import 'package:my_quotes/core/route/app_routes.dart';
import 'package:my_quotes/core/theme/app_light_theme.dart';
import 'package:my_quotes/data/model/meeting_model.dart';

Future<void> main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(MeetingModelAdapter());
  await Hive.openBox<MeetingModel>(AppDbBox.meeting);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 844),
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'my quotes',
          theme: lightTheme,
          initialRoute: AppRoutes.homeScreen,
          routes: AppRoutes.appRountMap(),
        );
      },
    );
  }
}
