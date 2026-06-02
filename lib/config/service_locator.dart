import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:meditouch/core/utils/auth_storage.dart';
import 'package:meditouch/core/utils/bp_device_storage.dart';
import 'package:meditouch/core/utils/user_storage.dart';
import 'package:meditouch/data/network/auth_remote_data_source_impl.dart';
import 'package:meditouch/data/network/user_remote_data_source_impl.dart';
import 'package:meditouch/data/repository/auth_repository_impl.dart';
import 'package:meditouch/data/repository/user_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:meditouch/data/database/app_database.dart';
import 'package:meditouch/data/database/bp_local_data_source_impl.dart';
import 'package:meditouch/data/database/db_factory.dart';
import 'package:meditouch/data/database/health_local_data_source.dart';
import 'package:meditouch/data/network/api_service.dart';
import 'package:meditouch/data/network/bp_remote_data_source_impl.dart';
import 'package:meditouch/data/network/health_remote_data_source.dart';
import 'package:meditouch/data/repository/bp_repository.dart';
import 'package:meditouch/data/repository/bp_repository_impl.dart';
import 'package:meditouch/config/config.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() => _instance;

  ServiceLocator._internal();

  bool _initialized = false;

  late final DbFactory _dbFactory;
  late final AppDatabase _appDatabase;
  late final ApiService _apiService;

  late final BpLocalDataSource _bpLocalDataSource;
  late final BpRemoteDataSource _bpRemoteDataSource;
  late final BpRepository _bpRepository;

  late final UserRemoteDataSource _userRemoteDataSource;
  late final UserStorage _userStorage;
  late final UserRepository _userRepository;

  late final SharedPreferences _sharedPreferences;
  late final FlutterSecureStorage _secureStorage;

  late final BpDeviceStorage _bpDeviceStorage;

  late final AuthStorage _authStorage;
  late final AuthRemoteDataSource _authRemoteDataSource;
  late final AuthRepository _authRepository;


  BpRepository get bpRepository => _bpRepository;

  UserRepository get userRepository => _userRepository;

  BpDeviceStorage get bpDeviceStorage => _bpDeviceStorage;

  AuthRepository get authRepository => _authRepository;

  UserRemoteDataSource get userRemoteDataSource => _userRemoteDataSource;

  BpRemoteDataSource get bpRemoteDataSource => _bpRemoteDataSource;


  Future<void> init() async {
    if (_initialized) {
      debugPrint('[ServiceLocator] init() called more than once. Ignored.');
      return;
    }

    debugPrint('[ServiceLocator] Initializing...');

    // 1) DB
    _dbFactory = const DbFactory();
    _appDatabase = await _dbFactory.createAppDatabase(dbName: Config.DB_NAME);

    // 2) 공용 스토리지들 먼저
    _sharedPreferences = await SharedPreferences.getInstance();
    _secureStorage = const FlutterSecureStorage();

    // 3) AuthStorage 먼저 생성
    _authStorage = AuthStorage(_secureStorage, _sharedPreferences);

    // 4) AuthStorage를 이용해서 ApiService 생성
    //    (ApiService.create 시그니처를 수정해야 함)
    _apiService = ApiService.create(authStorage: _authStorage);

    // 5) 이제부터 Remote/Repository 들 초기화
    _bpLocalDataSource = BpLocalDataSourceImpl(_appDatabase.bpDao);
    _bpRemoteDataSource = BpRemoteDataSourceImpl(_apiService);
    _bpRepository = BpRepositoryImpl(
      local: _bpLocalDataSource,
      remote: _bpRemoteDataSource,
    );

    _userRemoteDataSource = UserRemoteDataSourceImpl(_apiService);
    _userStorage = UserStorage(_secureStorage, _sharedPreferences);
    _userRepository = UserRepositoryImpl(
      local: _userStorage,
      remote: _userRemoteDataSource,
    );

    _bpDeviceStorage = BpDeviceStorage(_sharedPreferences);

    // 6) Auth Remote + Repository
    _authRemoteDataSource = AuthRemoteDataSourceImpl(_apiService);
    _authRepository = AuthRepositoryImpl(
      local: _authStorage,
      remote: _authRemoteDataSource,
    );

    _initialized = true;
    debugPrint('[ServiceLocator] Initialization complete.');
  }
}