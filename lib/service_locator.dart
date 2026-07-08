import 'package:christian_dating_app/features/message/data/repository/message_repo_impl.dart';
import 'package:christian_dating_app/features/message/domain/message_repository.dart';
import 'package:christian_dating_app/features/message/presentation/provider/message_provider.dart';
import 'package:christian_dating_app/features/message/socket_service.dart';
import 'package:christian_dating_app/features/prayer/data/repository/prayer_repo_impl.dart';
import 'package:christian_dating_app/features/prayer/domain/prayer_repository.dart';
import 'package:christian_dating_app/features/prayer/presentation/provider/prayer_provider.dart';
import 'package:christian_dating_app/features/subscription/subscription_provider.dart';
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
import 'features/home/data/repository/home_repo_impl.dart';
import 'features/home/domain/home_repository.dart';
import 'features/home/presentation/provider/home_provider.dart';
import 'features/match/data/repository/match_repo_impl.dart';
import 'features/match/domain/match_repository.dart';
import 'features/match/presentation/provider/match_provider.dart';

final instance = GetIt.instance;

Future<void> initServiceLocator() async {
  //Register Local DB

  final SharedPreferencesWithCache sharedPreferencesWithCache =
      await SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(
          allowList: <String>{
            AppCredentials.userID,
            AppCredentials.refreshTokenKey,
            AppCredentials.accessTokenKey,
          },
        ),
      );

  instance.registerLazySingleton<SharedPreferencesWithCache>(
    () => sharedPreferencesWithCache,
  );
  instance.registerLazySingleton<AppPreferences>(
    () => AppPreferences(instance()),
  );

  //Register Network
  instance.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(InternetConnection()),
  );
  instance.registerLazySingleton<TokenManager>(() => TokenManager.instance);

  instance.registerLazySingleton<DioFactory>(
    () => DioFactory(instance(), instance()),
  );
  final dio = await instance<DioFactory>().getDio();
  instance.registerLazySingleton<ApiService>(() => ApiService(dio));

  // Register Repositories
  instance.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(instance(), instance(), instance()),
  );
  instance.registerLazySingleton<AuthRepositoryImpl>(
    () => AuthRepositoryImpl(instance(), instance(), instance()),
  );

  instance.registerFactory<HomeRepository>(
    () => HomeRepositoryImpl(instance()),
  );
  instance.registerFactory<HomeRepositoryImpl>(
    () => HomeRepositoryImpl(instance()),
  );

  instance.registerFactory<MatchRepository>(
    () => MatchRepositoryImpl(instance()),
  );
  instance.registerFactory<MatchRepositoryImpl>(
    () => MatchRepositoryImpl(instance()),
  );

  instance.registerFactory<PrayerRepository>(
    () => PrayerRepositoryImpl(instance()),
  );
  instance.registerFactory<PrayerRepositoryImpl>(
    () => PrayerRepositoryImpl(instance()),
  );

  instance.registerFactory<MessageRepository>(
    () => MessageRepoImpl(instance()),
  );
  instance.registerFactory<MessageRepoImpl>(() => MessageRepoImpl(instance()));

  instance.registerLazySingleton<SocketService>(() => SocketService());

  // Register Providers
  instance.registerLazySingleton<AuthProvider>(
    () => AuthProvider(authRepository: instance(), socketService: instance()),
  );
  instance.registerLazySingleton<HomeProvider>(() => HomeProvider(instance()));
  instance.registerLazySingleton<MatchProvider>(
    () => MatchProvider(instance()),
  );
  instance.registerLazySingleton<PrayerProvider>(
    () => PrayerProvider(instance()),
  );
  instance.registerLazySingleton<MessageProvider>(
    () => MessageProvider(
      messageRepository: instance(),
      socketService: instance(),
    ),
  );

  instance.registerLazySingleton<SubscriptionProvider>(
    () => SubscriptionProvider(),
  );
}
