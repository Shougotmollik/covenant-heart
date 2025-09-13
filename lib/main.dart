import 'dart:io';
import 'package:christian_dating_app/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:christian_dating_app/routes.dart' as routes;
import 'package:media_store_plus/media_store_plus.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'features/auth/presentation/provider/auth_provider.dart';


// class MyHttpOverrides extends HttpOverrides {
//   @override
//   HttpClient createHttpClient(SecurityContext? context) {
//     return super.createHttpClient(context)
//       ..badCertificateCallback =
//           (X509Certificate cert, String host, int port) => true;
//   }
// }


GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // HttpOverrides.global = MyHttpOverrides();
  MediaStore.ensureInitialized();

  await initServiceLocator();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => instance<AuthProvider>(),
        ),
      ],
      child: MyApp(),
    ),
  );
}









class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      child: MaterialApp.router(
        title: 'CH',
        scaffoldMessengerKey: rootScaffoldMessengerKey,
        themeMode: ThemeMode.light,
        theme: ThemeData(fontFamily: 'poppins'),
        darkTheme: ThemeData(fontFamily: 'poppins'),
        routerConfig: routes.myRoutes,
        debugShowCheckedModeBanner: false,
        debugShowMaterialGrid: false,
      ),
    );
  }
}
