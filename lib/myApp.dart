import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'assignment_mod_14.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

   return ScreenUtilInit(
     designSize: Size(360, 690),
     minTextAdapt: true,
     splitScreenMode: true,
     builder: (_,child){
       return MaterialApp(
         title: 'Flutter 16',
         home: Module_Assign_14(),

       );
     },
   );
  }
}