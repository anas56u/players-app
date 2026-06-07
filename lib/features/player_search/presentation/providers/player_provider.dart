import 'package:flutter/material.dart';
import 'package:players_app/core/errors/Failure.dart';
import 'package:players_app/features/player_search/domain/entities/player_entity.dart';
import 'package:players_app/features/player_search/domain/usecase/get_player_by_name_usecase.dart';

class PlayerProvider extends ChangeNotifier {
  final GetPlayerByNameUseCase getPlayerUseCase;

  PlayerProvider({required this.getPlayerUseCase});

  bool isLoading = false;
  PlayerEntity? player;
  String? errorMessage;

  Future<void> fetchPlayer(String name) async {
    // 1. بدء حالة التحميل وتصفير الأخطاء القديمة
    isLoading = true;
    errorMessage = null;
    player = null;
    notifyListeners(); 

    // 2. استدعاء حالة الاستخدام (Use Case)
    final result = await getPlayerUseCase.execute(name);

    // 3. التعامل مع النتيجة (نجاح أو فشل)
    result.fold(
      (Failure failure) {
        isLoading = false;
        errorMessage = failure.message; // استخراج رسالة الخطأ لعرضها في الـ UI
        notifyListeners();
      },
      (PlayerEntity playerData) {
        isLoading = false;
        player = playerData; // حفظ بيانات اللاعب لعرضها في الـ UI
        notifyListeners();
      },
    );
  }
}