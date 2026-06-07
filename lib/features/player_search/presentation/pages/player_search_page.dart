import 'package:flutter/material.dart';
import 'package:players_app/features/player_search/presentation/providers/player_provider.dart';
import 'package:provider/provider.dart';

class PlayerSearchPage extends StatelessWidget {
  PlayerSearchPage({super.key});

  // متحكم النص لأخذ اسم اللاعب من المستخدم
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('البحث عن لاعب'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // حقل البحث
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'أدخل اسم اللاعب (مثال: Lionel Messi)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            // زر البحث
            ElevatedButton(
              onPressed: () {
                // استدعاء دالة البحث من الـ Provider
                Provider.of<PlayerProvider>(context, listen: false)
                    .fetchPlayer(_controller.text);
              },
              child: const Text('ابحث'),
            ),
            const SizedBox(height: 32),
            // الاستماع لحالة التطبيق وعرض النتيجة
            Expanded(
              child: Consumer<PlayerProvider>(
                builder: (context, provider, child) {
                  // 1. حالة التحميل
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  // 2. حالة الخطأ
                  if (provider.errorMessage != null) {
                    return Center(
                      child: Text(
                        provider.errorMessage!,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  
                  // 3. حالة النجاح (عرض بيانات اللاعب)
                  if (provider.player != null) {
                    final player = provider.player!;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // عرض صورة افتراضية في حال لم يرسل الـ API صورة
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: player.imageUrl.isNotEmpty 
                              ? NetworkImage(player.imageUrl) 
                              : null,
                          child: player.imageUrl.isEmpty 
                              ? const Icon(Icons.person, size: 50) 
                              : null,
                        ),
                        const SizedBox(height: 16),
                        Text('الاسم: ${player.name}', style: const TextStyle(fontSize: 20)),
                        Text('المركز: ${player.position}', style: const TextStyle(fontSize: 18)),
                        Text('رقم القميص: ${player.number}', style: const TextStyle(fontSize: 18)),
                      ],
                    );
                  }

                  // الحالة الافتراضية (قبل البحث)
                  return const Center(child: Text('ابدأ البحث عن لاعبك المفضل'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}