## Чеклист механик (Feature Flags) и зависимости

### Основные тумблеры
- [ ] Боёвка: off / turn_based / real_time_lite
- [ ] Инвентарь: off / light / full
- [ ] Атрибуты/скиллы: on/off
- [ ] Броски/кубики: off / hidden / visible
- [ ] Экономика: off / stable / realistic / crisis
- [ ] Крафт/ремонт: on/off
- [ ] Survival (сон/еда/вода): on/off
- [ ] Смерть: story_fail / injuries / permadeath
- [ ] Репутация/фракции: on/off
- [ ] Мораль/карма/закон: off / soft / strict
- [ ] Стелс: on/off
- [ ] Путешествия/карта: off / abstract / detailed
- [ ] Социальная симуляция: off / summary / detailed
- [ ] Глобальные события: off / rare / active
- [ ] Подсказки модели (намёки): disallow / subtle / allow
- [ ] Панель разработчика: on/off
- [ ] Контент-фильтры: on/off + профиль/строгость

### Зависимости и правила
- [ ] combat=off ⇒ death=story_fail
- [ ] inventory=off ⇒ запрет предметных worldDeltas
- [ ] economy=off ⇒ отключить цены/торговлю/долги
- [ ] dice=off ⇒ модель не возвращает pendingRolls
- [ ] Вычисления бросков — на клиенте при dice∈{hidden,visible}
- [ ] Смена критичных флагов — с нового хода, фиксировать в логе

### Валидация на клиенте
- [ ] Предзапрет несовместимых комбинаций
- [ ] Автоисправление и уведомление пользователя
- [ ] Хэш конфигурации featuresHash в SaveSlot/TurnState

### UX настроек
- [ ] Пресеты + «Расширенные»
- [ ] Короткие пояснения под каждым тумблером
- [ ] Экономия токенов: вырезать контекст отключённых фич


