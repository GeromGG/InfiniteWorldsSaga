## Чеклист JSON-схем и хранения

### JSON-схемы
- [ ] GameConfig (жанр, стиль, магия/технологии, сложности, память NPC, автономность, UI)
- [ ] Character (идентичность, атрибуты, навыки, инвентарь, финансы)
- [ ] TurnState (turn, storyAnchor, rngSeed, world/characterDeltas, pendingRolls, flags, log)
- [ ] AuditLogEntry (метрики запроса/ответа, storyChunk, diff)
- [ ] NPCMemory (short/long-term, веса, lastSeenTurn)
- [ ] Features (feature flags и параметры)

### Хранение и безопасность
- [ ] Локальная БД: Isar/Hive (SaveSlot, TurnState, EventLog, NPCMemory, PromptPack)
- [ ] flutter_secure_storage для API ключей
- [ ] Облачный синк (Supabase/Firebase) по saveId/turn
- [ ] Экспорт/импорт сейвов

### Валидация и миграции
- [ ] Валидация state_json по схеме
- [ ] Отклонение и re-issue при несоответствии
- [ ] Версионирование схем, миграции сейвов


