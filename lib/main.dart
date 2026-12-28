import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import 'database/catalog_dao.dart';
import 'database/database_helper.dart';
import 'database/favorite_dao.dart';
import 'database/shopping_dao.dart';
import 'providers/catalog_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/shell_provider.dart';
import 'providers/shopping_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Font Plus Jakarta Sans dibundel di assets/google_fonts/ -> 100% offline.
  GoogleFonts.config.allowRuntimeFetching = false;
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/google_fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts'], license);
  });
  LucideIcons.forceCompileTimeTreeShaking();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(AppTheme.overlayStyle);

  runApp(MeatWiseApp(database: DatabaseHelper.instance));
}

class MeatWiseApp extends StatelessWidget {
  const MeatWiseApp({super.key, required this.database});

  final DatabaseHelper database;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ShellProvider()),
        ChangeNotifierProvider(
          create: (_) => CatalogProvider(CatalogDao(database))..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesProvider(FavoriteDao(database))..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => ShoppingProvider(ShoppingDao(database))..load(),
        ),
      ],
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppTheme.overlayStyle,
        child: MaterialApp(
          title: 'MeatWise',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,
          themeMode: ThemeMode.dark,
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
