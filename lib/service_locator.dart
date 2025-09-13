

import 'package:dio_refresh/dio_refresh.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/app/app_prefs.dart';
import 'core/constants/credential.dart';
import 'core/network/api_service.dart';
import 'core/network/dio_factory.dart';
import 'core/network/network_info.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/auth/domain/repository/auth_repository.dart';
import 'features/auth/presentation/provider/auth_provider.dart';

final instance = GetIt.instance;

Future<void> initServiceLocator() async {
  //Register Local DB

  final SharedPreferencesWithCache sharedPreferencesWithCache =await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(
      allowList: <String> { AppCredentials.userID,AppCredentials.refreshTokenKey,AppCredentials.accessTokenKey},
    ),
  );

  instance.registerLazySingleton<SharedPreferencesWithCache>(() => sharedPreferencesWithCache);
  instance.registerLazySingleton<AppPreferences>(() => AppPreferences(instance()));

  //Register Network

  instance.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(InternetConnection()));
  instance.registerLazySingleton<TokenManager>(() => TokenManager.instance);


  instance.registerLazySingleton<DioFactory>(() => DioFactory( instance(), instance()));
  final dio = await instance<DioFactory>().getDio();
  instance.registerLazySingleton<ApiService>(() => ApiService(dio));


  // Register Repositories
  instance.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(instance(), instance(), instance()));
  instance.registerLazySingleton<AuthRepositoryImpl>(() => AuthRepositoryImpl(instance(), instance(), instance()));






  // instance.registerFactory<HomeRepository>(() => HomeRepositoryImpl(instance()));
  // instance.registerFactory<HomeRepositoryImpl>(() => HomeRepositoryImpl(instance()));
  //
  //
  // instance.registerFactory<MatchRepository>(() => MatchRepositoryImpl(instance()));
  // instance.registerFactory<MatchRepositoryImpl>(() => MatchRepositoryImpl(instance()));
  //
  //
  // instance.registerFactory<ChatRepository>(() => ChatRepositoryImpl(instance()));
  // instance.registerFactory<ChatRepositoryImpl>(() => ChatRepositoryImpl(instance()));
  //
  // // Register WebSocket Service
  // instance.registerLazySingleton<WebSocketService>(() => WebSocketService());
  // instance.registerLazySingleton<GlobalSocketService>(() => GlobalSocketService());
  //
  // Register Providers
  instance.registerLazySingleton<AuthProvider>(() => AuthProvider(authRepository: instance()));


  // instance.registerLazySingleton<HomeProvider>(() => HomeProvider( homeRepository:  instance(), appPreferences: instance(), globalSocketService: instance()));
  // instance.registerLazySingleton<MatchProvider>(() => MatchProvider( matchRepository:  instance()));
  // instance.registerLazySingleton<ChatProvider>(() => ChatProvider( chatRepository:  instance(), webSocketService: instance(), appPreferences: instance()));
}

