# Журнал разработки

## Исходное состояние

- В локальном `stand-arena.zip` 178 записей и 50 923 849 байт. SHA-256 — `575DE83236EF034107BC8F28B31B1B1941BBB17CAD46806E4B70E9C80651FA7F`.
- Исходная реализация использует Kotlin, Compose, Room и Firebase. JavaScript-файл содержит тесты правил Firestore. Сборка и запуск исходной игры пока не проверены.
- Локальный Git до настройки не содержал коммитов. Запрос всех ссылок к `origin` успешно вернул пустой список.

## Окружение

| Инструмент | Результат проверки |
| --- | --- |
| Git | 2.49.0.windows.1 |
| Node.js / npm | 24.11.1 / 11.6.2 |
| Flutter / Dart | 3.50.3 / 3.14.3 в отдельном SDK для каркаса. Ранее установленный SDK остаётся на 3.29.0 / 3.7.0. |
| Android | SDK 36.1.0, Android Studio доступна, JDK 17. `flutter doctor -v` не смог определить статус лицензий. Android-устройство не обнаружено. |
| iOS | Проверка сборки требует macOS и Xcode. |
| GameDev Agent Skills | `npx skills list` и файловая проверка подтвердили локальную установку Router и 79 других скиллов. |
| Flame | В каркас подключён Flame 1.38.2. `flame --help` успешно выполнен с CLI 0.1.0. |
| Официальные скиллы Flame | `flame-best-practices` и `flame-cli` локально установлены из [исходного репозитория](https://github.com/flame-engine/flame/tree/7a7a90ba78b4acb98d1a03d26a9e438644b84839/packages/flame/skills). Команда `dart run skills@ get -p flame --agent codex --all` не нашла их в опубликованном пакете. Инструкции основной ветки описывают Flame 2, а каркас использует API 1.38.2. |

## Каркас Flutter

`stand_arena_flutter/` содержит оболочки Android и iOS и экран с `GameWidget`. Игровые механики пока только в Kotlin-архиве.

- `flutter pub get`, проверка формата, `flutter analyze` и виджет-тест подключения Flame прошли.
- Первый Android-шаблон использовал Gradle 8.10.2. Его заменил платформенный шаблон Flutter 3.50.3 с Gradle 9.5.0.

Порядок работ описан в [плане](DEVELOPMENT_ROADMAP.md).
