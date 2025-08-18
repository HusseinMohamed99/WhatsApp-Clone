import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/helpers/adaptive/adaptive_layout.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_cubit.dart';
import 'package:whatsapp_clone/core/routing/app_router.dart';
import 'package:whatsapp_clone/core/routing/routes.dart';
import 'package:whatsapp_clone/core/theming/themingManager/dark_theming.dart';
import 'package:whatsapp_clone/core/theming/themingManager/light_theming.dart';

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // Keep the cubit only if you need its TextThemes; it won't control themeMode anymore
      create: (_) => getIt<ChangeThemingCubit>(),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) {
          return Builder(
            builder: (context) {
              final theming = context.read<ChangeThemingCubit>();

              // Build both themes once using your custom text themes
              // NOTE: No listeners — this stays static and Flutter switches between them based on system mode
              final light = buildLightTheming(
                textTheme: theming.lightTextTheme,
              );
              final dark = buildDarkTheming(textTheme: theming.darkTextTheme);

              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'WhatsApp Clone',

                theme: light, // Light palette
                darkTheme: dark, // Dark palette

                // ^ Use the system theme; when the OS toggles, Flutter switches automatically
                onGenerateRoute: AppRouters().generateRoute,
                initialRoute: Routes.homeLayout,

                // Keep text scale fixed if desired; does not block theme switching
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.0)),
                  child: AdaptiveLayout(
                    mobileLayout: (_) => child ?? const SizedBox(),
                    tabletLayout: (_) => child ?? const SizedBox(),
                    desktopLayout: (_) => const Scaffold(
                      body: Center(
                        child: Text('🖥️ Desktop version not supported yet'),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
