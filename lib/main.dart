import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:exercises_app/pages/MainScreen.dart';


void main()=> runApp(ScreenUtilInit(
  designSize: Size(360,690),
  splitScreenMode: true,
  minTextAdapt: true,
  builder: (context, child) => MaterialApp(
    home: MainScreen(),
  ),
));