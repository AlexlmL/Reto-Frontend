import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_router.dart';

class AppRoot extends ConsumerWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = router;

    return MaterialApp.router(
      title: 'Reto Frontend',
      debugShowCheckedModeBanner: false,

      routerDelegate: r.routerDelegate,
      routeInformationParser: r.routeInformationParser,
      routeInformationProvider: r.routeInformationProvider,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
    );
  }
}
