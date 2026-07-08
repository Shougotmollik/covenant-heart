import 'package:christian_dating_app/features/home/presentation/provider/home_provider.dart';
import 'package:christian_dating_app/features/match/presentation/provider/match_provider.dart';
import 'package:christian_dating_app/features/message/presentation/provider/message_provider.dart';
import 'package:christian_dating_app/features/prayer/presentation/provider/prayer_provider.dart';
import 'package:christian_dating_app/features/subscription/subscription_provider.dart';
import 'package:christian_dating_app/service_locator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:christian_dating_app/routes.dart' as routes;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'features/auth/presentation/provider/auth_provider.dart';
import 'core/constants/credential.dart';

GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initServiceLocator();

  if (kDebugMode) {
    await Purchases.setLogLevel(LogLevel.debug);
  }

  await Purchases.configure(PurchasesConfiguration(RevenueCatConfig.appKey));

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => instance<AuthProvider>(),
        ),
        ChangeNotifierProvider<HomeProvider>(
          create: (_) => instance<HomeProvider>(),
        ),
        ChangeNotifierProvider<MatchProvider>(
          create: (_) => instance<MatchProvider>(),
        ),
        ChangeNotifierProvider<PrayerProvider>(
          create: (_) => instance<PrayerProvider>(),
        ),
        ChangeNotifierProvider<MessageProvider>(
          create: (_) => instance<MessageProvider>(),
        ),
        ChangeNotifierProvider<SubscriptionProvider>(
          create: (_) => instance<SubscriptionProvider>(),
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
