# app_test

A new Flutter project.


Небольшое Flutter-приложение с онбордингом, paywall-экраном и эмуляцией подписки.
Проект реализован с использованием Clean Architecture и feature-first структуры.

---

## 🧱 Архитектура

Проект построен по принципам **Clean Architecture**:

- **Presentation** — UI и управление состоянием (Widgets, ViewModel)
- **Domain** — бизнес-сущности (Entity)
- **Core** — общие модули (навигация, хранилище)

UI не зависит напрямую от способа хранения данных.
Бизнес-логика изолирована от интерфейса.

---

## 📁 Структура проекта

lib/
├── main.dart // Точка входа, инициализация приложения
├── app.dart // MaterialApp и тема
├── core/
│ ├── navigation/
│ │ └── app_router.dart
│ └── storage/
│ └── subscription_storage.dart
└── features/
├── onboarding/
│ └── presentation/
│ └── onboarding_screen.dart
├── paywall/
│ ├── domain/
│ │ └── subscription_entity.dart
│ └── presentation/
│ ├── paywall_screen.dart
│ └── paywall_viewmodel.dart
└── home/
└── presentation/
└── home_screen.dart


---

## 💾 Сохранение подписки

Состояние подписки сохраняется с помощью `SharedPreferences`.

При старте приложения данные инициализируются, и пользователь автоматически
перенаправляется либо на главный экран, либо на онбординг.

---

## 🚀 Что можно улучшить при большем времени

- Добавить **настоящий In-App Purchase / Billing**
- Перейти на **GoRouter** для более гибкой навигации
- Использовать **Riverpod** вместо ChangeNotifier
- Добавить **unit-тесты** для ViewModel
- Реализовать **многостраничный онбординг (PageView)**
- Добавить обработку ошибок и состояний сети

---

