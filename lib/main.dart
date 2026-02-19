import 'package:flutter/material.dart';
import 'package:hw_lesson30_getit/domain/useCases/get_user_usecase.dart';
import 'core/env.dart';
import 'di/di.dart';
import 'ui/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final env = currentEnv();
  await setupDependencies(env);

  runApp(MyApp(env: env));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.env});

  final AppEnv env;

  @override
  Widget build(BuildContext context) {
    final useCase = getIt<GetUserUsecase>();

    return MaterialApp(
      home: HomePage(useCase: useCase),
    );
  }
}

