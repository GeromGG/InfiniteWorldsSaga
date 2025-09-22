## InfiniteWorldsSaga

Кроссплатформенная текстовая RPG (ЛитРПГ/РеалРПГ) на Flutter с интеграцией LLM.

### Статус
- Идёт проектирование. Уже есть чеклисты идей и архитектуры.

### Ключевые материалы
- Идеи: [IDEAS_CHECKLIST.md](IDEAS_CHECKLIST.md)
- Механики/фичи: [FEATURE_FLAGS.md](FEATURE_FLAGS.md)
- Промпты/форматы: [PROMPTS.md](PROMPTS.md)
- JSON-схемы/хранение: [DATA_SCHEMAS.md](DATA_SCHEMAS.md)
- Пресеты миров: [PRESETS.md](PRESETS.md)
- Обзор проекта: [docs/PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md)

### Возможности (план)
- Ввод API-ключей OpenAI/OpenRouter пользователем (secure storage)
- Двухканальные ответы LLM: повествование и строгое состояние в JSON
- Выключаемые механики (боёвка, экономика, инвентарь и пр.)
- Локальная БД (Isar/Hive), опциональный облачный синк

### Начало работы
1) Установите Flutter: `https://flutter.dev/docs/get-started/install`
2) Подготовьте ключи API (опционально на старте): OpenAI/OpenRouter
3) Клонируйте репозиторий и откройте в IDE
4) (Позже) запустите приложение: `flutter run`

### Безопасность ключей
- Ключи хранятся в `flutter_secure_storage`.
- Файлы `.env` и секреты исключены из Git.

### Содействие развитию
- См. [CONTRIBUTING.md](CONTRIBUTING.md) и [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- Ошибки и запросы фич: используйте шаблоны в `.github/ISSUE_TEMPLATE/`.

### Лицензия
- MIT — см. [LICENSE](LICENSE).

