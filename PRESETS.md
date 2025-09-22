## Пресеты миров и зависимости

### Пресеты
- [ ] Книга: почти всё off, socialSim=summary, death=story_fail
- [ ] Приключение: combat=turn_based, inventory=light, dice=hidden, economy=stable
- [ ] Выживание: survival on, injuries, economy=realistic, dice=visible
- [ ] Хард-сим: всё on, economy=crisis, socialSim=detailed, globalSim=active
- [ ] Нарратив+: combat off, attributes off, factions on, travel=abstract

### Проверки совместимости
- [ ] Переключение пресета синхронизирует зависимые флаги
- [ ] Предупреждение о невалидных сочетаниях
- [ ] Переключение «на лету» для безопасных флагов, остальные — с нового хода

### Логи/аудит
- [ ] Запись выбранного пресета в SaveSlot
- [ ] featuresHash для детекции расхождений между сейвом и сессией


