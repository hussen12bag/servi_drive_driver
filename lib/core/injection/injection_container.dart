import 'package:get_it/get_it.dart';
 
import 'package:servi_drive_driver/feature/home/presentation/cubit/make_offer_cubit/make_offer_cubit.dart';
import 'package:servi_drive_driver/feature/home/presentation/cubit/pending_trips_cubit/pending_trips_cubit.dart';
import 'package:servi_drive_driver/feature/home/presentation/cubit/trip_details_cubit/trip_details_cubit.dart';
import 'package:servi_drive_driver/feature/home/domain/usecase/get_available_trips_usecase.dart';
import 'package:servi_drive_driver/feature/home/domain/usecase/get_trip_details_usecase.dart';
import 'package:servi_drive_driver/feature/home/domain/usecase/make_offer_usecase.dart';
import 'package:servi_drive_driver/feature/home/data/repository/driver_home_repository_implements.dart';
import 'package:servi_drive_driver/feature/home/data/datasource/driver_home_remote.dart';
import 'package:servi_drive_driver/feature/auth/presentation/cubit/login/login_cubit.dart';
import 'package:servi_drive_driver/feature/auth/domain/usecase/login_usecase.dart';
import 'package:servi_drive_driver/feature/auth/data/repository/auth_repository_implements.dart';
import 'package:servi_drive_driver/feature/auth/data/datasource/remote/auth_remote.dart';
import 'package:servi_drive_driver/feature/more/data/datasource/remote/more_remote.dart';
import 'package:servi_drive_driver/feature/more/data/repository/more_repository_implements.dart';
import 'package:servi_drive_driver/feature/more/domain/repository/more_repository.dart';
import 'package:servi_drive_driver/feature/more/domain/usecase/edit_profile_usecase.dart';
import 'package:servi_drive_driver/feature/more/domain/usecase/get_profile_usecase.dart';
import 'package:servi_drive_driver/feature/more/domain/usecase/upload_profile_image_usecase.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/edit_profile_cubit/edit_profile_cubit.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/get_profile_cubit/get_profile_cubit.dart';
import 'package:servi_drive_driver/feature/more/presentation/cubit/upload_profile_image_cubit/upload_profile_image_cubit.dart';

import '../../feature/home/domain/repository/driver_home_repository.dart';
import '../../feature/auth/domain/repository/auth_repository.dart';
  

final sl = GetIt.instance;

Future<void> init() async {
  // Cubits
  sl.registerFactory(() => PendingTripsCubit(usecase: sl()));
   sl.registerFactory(() => LoginCubit(usecase: sl()));
  sl.registerFactory(() => TripDetailsCubit(
    getTripDetailsUseCase: sl(),
     
  ));
  sl.registerFactory(() => GetProfileCubit(usecase: sl()));
  sl.registerFactory(() => UploadProfileImageCubit(usecase: sl()));
  sl.registerFactory(() => EditProfileCubit(usecase: sl()));
  sl.registerFactory(() => MakeOfferCubit(makeOfferUseCase: sl()));

  // Use Cases
  sl.registerLazySingleton(() => GetAvailableTripsUseCase(repository: sl()));
   sl.registerLazySingleton(() => LoginUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetTripDetailsUseCase(repository: sl()));
  sl.registerLazySingleton(() => MakeOfferUseCase(repository: sl()));
  sl.registerLazySingleton(() => UploadProfileImageUsecase(repository: sl()));
  sl.registerLazySingleton(() => EditProfileUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetProfileUsecase(repository: sl()));

  // Repositories
  sl.registerLazySingleton<DriverHomeRepository>(
          () => DriverHomeRepositoryImplements(remote: sl()));
  sl.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImplements(remote: sl()));
  sl.registerLazySingleton<MoreRepository>(
          () => MoreRepositoryImplements(remote: sl()));
   
   // Data Sources
  sl.registerLazySingleton<DriverHomeRemote>(() => DriverHomeRemoteImplement());
  sl.registerLazySingleton<AuthRemote>(() => AuthRemoteImplement());
  sl.registerLazySingleton<MoreRemote>(() => MoreRemoteImplement());
}
