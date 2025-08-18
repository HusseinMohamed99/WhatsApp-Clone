import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/bloc_observer.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/widgets/errors/init_error_screen.dart';
import 'package:whatsapp_clone/whats_app_clone.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();

  /// Custom error screen
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return InitErrorScreen(error: details.exceptionAsString());
  };

  /// Bloc observer for debugging
  Bloc.observer = MyBlocObserver();

  /// Detect system brightness (Light/Dark)
  final brightness =
      WidgetsBinding.instance.platformDispatcher.platformBrightness;
  final isDarkMode = brightness == Brightness.dark;

  /// Setup Dependency Injection
  setupGetIt(isDarkMode: isDarkMode);

  /// Force portrait orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  /// Run the app
  runApp(const WhatsAppClone());
}
