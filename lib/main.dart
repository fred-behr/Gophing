import 'package:flutter/material.dart';
import 'package:gophing/models/user.dart';
import 'package:gophing/pages/home/home.dart';
import 'package:gophing/pages/loading/native_expanded_loading.dart';
import 'package:gophing/pages/profile/profile.dart';
import 'package:gophing/server/implementations/local_test_server.dart';
import 'package:gophing/server/server.dart';
import 'package:gophing/widgets/bottom_nav_bar.dart';
import 'models/main_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
      ),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
      ),
      home: const Controller(),
    );
  }
}

class Controller extends StatefulWidget {
  const Controller({super.key});
  @override
  State<Controller> createState() => _ControllerState();
}

class _ControllerState extends State<Controller> {
  final Server server = LocalTestServer();
  late final User user;
  bool isLoading = true;
  MainPages currentPage = MainPages.home;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => load());
  }

  void load() async {
    await server.initialize();
    user = await server.getUser();
    setState(() => isLoading = false);
  }

  void onPageChanged(MainPages page) => setState(() => currentPage = page);

  Widget getPage() {
    if (isLoading) return const NativeExpandedLoading(size: 26);
    switch (currentPage) {
      case MainPages.home: return Home(
        server: server,
        user: user,
        onPushProfile: () => onPageChanged(MainPages.profile),
      );
      case MainPages.search: return Placeholder();
      case MainPages.messages: return Placeholder();
      case MainPages.profile: return Profile();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: isLoading? null :BottomNavBar(
        currentPage: currentPage,
        onPageChanged: onPageChanged,
      ),
      body: getPage(),
    );
  }
}
