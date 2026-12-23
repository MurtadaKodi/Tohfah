
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tohfah/providers/store_provider.dart';
import 'pages/product_catalog_page.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ChangeNotifierProvider(
      create: (_) => StoreProvider(prefs),
      child: TohfahApp(prefs: prefs),
    ),
  );
}

class TohfahApp extends StatefulWidget {
  const TohfahApp({
    required this.prefs,
    super.key,
  });

  final SharedPreferences prefs;

  @override
  State<TohfahApp> createState() => _TohfahAppState();
}

class _TohfahAppState extends State<TohfahApp> {
  static const String _themeKey = 'isDarkMode';

  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();

    final isDarkMode =
        widget.prefs.getBool(_themeKey) ?? false;

    _themeMode =
        isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  Future<void> _toggleTheme() async {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });

    await widget.prefs.setBool(
      _themeKey,
      _themeMode == ThemeMode.dark,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'تُحفة',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: _themeMode,
      builder: (context, child) =>
          Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
      home: ProductCatalogPage(
        onToggleTheme: _toggleTheme,
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    const accent = Color(0xFF806B4D);

    final surface = brightness == Brightness.light
        ? const Color(0xFFFAF8F4)
        : const Color(0xFF171614);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      surface: surface,
    );

    return ThemeData(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      useMaterial3: true,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
