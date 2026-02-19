import 'package:flutter/foundation.dart';

enum AppEnv{mock,real}
AppEnv currentEnv(){
  return kReleaseMode ? AppEnv.real :AppEnv.mock;
}