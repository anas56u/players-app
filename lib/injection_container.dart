import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:players_app/features/player_search/data/datasources/player_remote_data_source.dart';
import 'package:players_app/features/player_search/data/repositories/player_repository_impl.dart';
import 'package:players_app/features/player_search/domain/repositories/player_repository.dart';
import 'package:players_app/features/player_search/domain/usecase/get_player_by_name_usecase.dart';
import 'package:players_app/features/player_search/presentation/providers/player_provider.dart';

// sl: Service Locator (اختصار متعارف عليه)
final sl = GetIt.instance;

Future<void> init() async {
  /// 1. طبقة العرض (Presentation)
  // نستخدم registerFactory للـ Provider لضمان إنشاء نسخة جديدة إذا تم تدميره
  sl.registerFactory(() => PlayerProvider(getPlayerUseCase: sl()));

  /// 2. طبقة النطاق (Domain)
  // نستخدم registerLazySingleton لإنشاء نسخة واحدة فقط في الذاكرة عند الحاجة إليها
  sl.registerLazySingleton(() => GetPlayerByNameUseCase(sl()));

  /// 3. طبقة البيانات (Data)
  // هنا نربط الواجهة (Interface) بالتنفيذ الفعلي (Implementation)
  sl.registerLazySingleton<IPlayerRepository>(
    () => PlayerRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<IPlayerRemoteDataSource>(
    () => PlayerRemoteDataSourceImpl(client: sl()),
  );

  /// 4. الحزم الخارجية (External)
  // حقن مكتبة http لكي نتمكن من استخدامها في Data Source
  sl.registerLazySingleton(() => http.Client());
}