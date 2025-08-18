import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/core/di/dependency_injection.dart';
import 'package:whatsapp_clone/core/helpers/adaptive/adaptive_layout.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_cubit.dart';
import 'package:whatsapp_clone/core/logic/theming/change_theming_state.dart';
import 'package:whatsapp_clone/core/routing/app_router.dart';
import 'package:whatsapp_clone/core/routing/routes.dart';
import 'package:whatsapp_clone/core/theming/themingManager/dark_theming.dart';
import 'package:whatsapp_clone/core/theming/themingManager/light_theming.dart';

class WhatsAppClone extends StatelessWidget {
  const WhatsAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChangeThemingCubit>(),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) {
          return BlocBuilder<ChangeThemingCubit, ChangeThemingState>(
            builder: (context, state) {
              final themeCubit = context.read<ChangeThemingCubit>();

              // Build both themes (can be moved to DI to avoid rebuilding)
              final light = buildLightTheming(
                textTheme: themeCubit.lightTextTheme,
              );
              final dark = buildDarkTheming(
                textTheme: themeCubit.darkTextTheme,
              );

              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'WhatsApp Clone',
                theme: light,
                darkTheme: dark,
                themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,

                onGenerateRoute: AppRouters().generateRoute,
                initialRoute: Routes.homeLayout,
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
