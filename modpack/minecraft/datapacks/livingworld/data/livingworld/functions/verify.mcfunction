# livingworld:verify — проверка систем «Живого мира» + тестовые предметы
# Выполнить: /function livingworld:verify

tellraw @a {"text":"══════ ПРОВЕРКА «ЖИВОГО МИРА» ══════","color":"gold"}
tellraw @a {"text":"1. Scoreboard: /scoreboard objectives list — должны быть race, class, region, guild_*, event_*","color":"white"}
tellraw @a {"text":"2. Квесты: книга FTB Quests → главы «Пробуждение»…«Финал»","color":"white"}
tellraw @a {"text":"3. Таверны: /locate structure dungeons_and_taverns:tavern","color":"white"}
tellraw @a {"text":"4. Данжи: /locate structure cataclysm: (или when_dungeons_arise / idas:)","color":"white"}
tellraw @a {"text":"5. Магия: в креативе есть свитки Iron's Spells; дерево скиллов — клавиша O","color":"white"}
tellraw @a {"text":"6. Меню: FancyMenu — фон/логотип на титульном экране","color":"white"}

# Тестовые предметы KubeJS (если KubeJS установлен)
give @p kubejs:outpost_pass{display:{Name:'{"text":"§bПропуск заставы (тест)"}'}} 1
give @p kubejs:guild_token{display:{Name:'{"text":"§6Жетон гильдии (тест)"}'}} 1
give @p kubejs:sealed_letter{display:{Name:'{"text":"§fПисьмо (тест)"}'}} 1

tellraw @a {"text":"Выданы тестовые предметы. Если их нет — проверь kubejs/startup_scripts и перезапусти игру.","color":"yellow"}
tellraw @a {"text":"═══════════════════════════════════","color":"gold"}
