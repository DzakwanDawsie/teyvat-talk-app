import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:teyvat_talk_app/data/api/api_service.dart';
import 'package:teyvat_talk_app/data/local/chat_storage_service.dart';
import 'package:teyvat_talk_app/provider/character_provider.dart';
import 'package:teyvat_talk_app/provider/chat_provider.dart';
import 'package:teyvat_talk_app/provider/meta_provider.dart';
import 'package:teyvat_talk_app/screen/chat/chat_screen.dart';
import 'package:teyvat_talk_app/screen/home/home_screen.dart';
import 'package:teyvat_talk_app/screen/profile/character_detail_screen.dart';
import 'package:teyvat_talk_app/static/navigation_route.dart';
import 'package:teyvat_talk_app/style/theme/app_theme.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env");
  runApp(
    MultiProvider(
      providers: [
        Provider(create: (_) => ApiService()),
        Provider(create: (_) => ChatStorageService()),
        ChangeNotifierProvider(
          create: (context) => CharacterProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => MetaProvider(context.read<ApiService>()),
        ),
        ChangeNotifierProvider(
          create: (context) => ChatProvider(
            context.read<ApiService>(),
            context.read<ChatStorageService>(),
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Teyvat Talk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      initialRoute: NavigationRoute.home.name,
      routes: {
        NavigationRoute.home.name: (context) => const HomeScreen(),
        NavigationRoute.chat.name: (context) => const ChatScreen(),
        NavigationRoute.profile.name: (context) =>
            const CharacterDetailScreen(),
      },
    );
  }
}
