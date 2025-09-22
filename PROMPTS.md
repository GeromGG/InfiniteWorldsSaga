## Чеклист промптов и форматов

### Системный промпт
- [ ] Правила нарратива (без списков, изоляция данных, пауза в конце)
- [ ] Контракт на запрет отключённых механик
- [ ] Инструкции по формату ответа: <story> и <state_json>
- [ ] Поддержка JSON Mode/response_format (если доступно)
- [ ] Вставка <features_json> и GameConfig

### Пользовательские промпты
- [ ] Стартовый промпт с GameConfig/Character
- [ ] Продолжение хода: включение lastTurns, memory, clientSignals
- [ ] Перегенерация при нарушении схемы (краткий re-issue)

### Форматы ввода/вывода
- [ ] Структура запроса: mode, gameConfig, character, memory, lastTurns, clientSignals, features
- [ ] Структура ответа: <story> + <state_json>
- [ ] Политика forbiddenKeys/mustOmitWhenDisabled

### Качество и стоимость
- [ ] Контекстные слои (резюме, факты, текущая сцена)
- [ ] Лимиты токенов, температура, top_p/penalties
- [ ] Кэш prompt packs (жанр/стиль/лексика/табу)


