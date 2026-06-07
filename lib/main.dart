import 'package:flutter/material.dart';
import 'package:players_app/features/player_search/presentation/providers/player_provider.dart';
import 'package:provider/provider.dart';
import 'injection_container.dart' as di; // استدعاء ملف الحقن
import 'features/player_search/presentation/pages/player_search_page.dart';

void main() async {
  // التأكد من تهيئة بيئة Flutter قبل تنفيذ أي كود غير متزامن
  WidgetsFlutterBinding.ensureInitialized();
  
  // تهيئة حاوية حقن الاعتماديات (تحضير جميع الكلاسات)
  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // تزويد التطبيق بالـ Provider الخاص باللاعبين
        // نستخدم di.sl() لنجلب النسخة الجاهزة التي تم حقنها مسبقاً
        ChangeNotifierProvider(create: (_) => di.sl<PlayerProvider>()),
      ],
      child: MaterialApp(
        title: 'Player Search App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: PlayerSearchPage(), // تعيين صفحة البحث كالصفحة الرئيسية
      ),
    );
  }
}