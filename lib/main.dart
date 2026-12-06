import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:random_numbers/infrastructure/service/share_prefs.dart';
// import 'package:random_numbers/infrastructure/data/sql/db_schema.dart';

import 'package:random_numbers/presentation/blocs/announcement/announcement_cubit.dart';
import 'package:random_numbers/presentation/blocs/login/login_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/blocs/menu/menu_bloc.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

// import 'infrastructure/service/db_services.dart';
import 'presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// -----------------------------------------------------
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefs.initPrefs();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // await _configureAudioSession();
  // inicializar sqflite para windows y linux en caso de que sea necesario.
  if (Platform.isWindows || Platform.isLinux) {
    // Initialize FFI
    try {
      sqfliteFfiInit();
      // Change the default factory. On iOS/Android, if not using `sqlite_flutter_lib` you can forget
      // this step, it will use the sqlite version available on the system.
      databaseFactory = databaseFactoryFfi;
    } catch (e) {
      // Agregar el error al archivo logs.txt
      final Directory documentDirectory =
          await getApplicationDocumentsDirectory();
      final File file = File(join(documentDirectory.path, 'lottery-logs.txt'));
      file.writeAsString('${e.toString()}\n', mode: FileMode.append);
    }
  }

  // final db = (await DBService.database)!;
  // await db.rawQuery('DROP TABLE IF EXISTS lottery;');
  // await db.rawQuery( dbSquema );
  
  HttpOverrides.global = MyHttpOverrides();
  runApp(
    const MyApp(),
  );
}
// -----------------------------------------------------
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _MyAppState extends State<MyApp> with SingleTickerProviderStateMixin {
  late final AnimationController menuController;
  // -----------------------------------------------------
  @override
  void initState() {
    menuController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    super.initState();
  }
  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => LoginBloc(),
          lazy: false,
        ),
        BlocProvider(
          create: (context) => MenuBloc(menuController: menuController),
        ),
        BlocProvider(
          create: (context) => LotterySettingsCubit(),
        ),
        BlocProvider(
          create: (context) => LotteryBloc(),
        ),
        BlocProvider(
          create: (context) => AnnouncementCubit(),
        ),
      ],
      child: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if ( state.loginStatus == LoginStatus.authenticated ) {
            context.read<LotteryBloc>().add(OnReadVpsWinners());
          }
        },
        child: MaterialApp.router(
          title: 'Material App',
          debugShowCheckedModeBanner: false,
          routerConfig: RouteConfig.router,
          theme: AppTheme().getTheme(),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~