import 'package:flutter/material.dart';
import '../domain/subscription_entity.dart';
import '../../../core/storage/subscription_storage.dart';

class PaywallViewModel extends ChangeNotifier {
  SubscriptionEntity? selected;
  bool isLoading = false;

  final subscriptions = const [
    SubscriptionEntity(
      title: 'Месяц',
      description: 'Доступ на 30 дней',
      price: '299 ₽',
    ),
    SubscriptionEntity(
      title: 'Год',
      description: 'Лучшая цена • скидка 45%',
      price: '1999 ₽',
    ),
  ];

  void select(SubscriptionEntity value) {
    selected = value;
    notifyListeners();
  }

  Future<void> purchase() async {
    if (selected == null) return;
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));
    await SubscriptionStorage.save();

    isLoading = false;
    notifyListeners();
  }
}
