# livingworld:init — создаёт все scoreboard-объекты «Живого мира»
# Загружается автоматически при старте мира (тег minecraft:load)
# Также можно вызвать вручную: /function livingworld:init

scoreboard objectives add race dummy "Раса"
scoreboard objectives add class dummy "Класс"
scoreboard objectives add region dummy "Регион"
scoreboard objectives add guild_hunter dummy "Гильдия охотников"
scoreboard objectives add guild_trader dummy "Гильдия торговцев"
scoreboard objectives add guild_guard dummy "Стража"
scoreboard objectives add guild_church dummy "Церковь"
scoreboard objectives add event_fair dummy "Ярмарка"
scoreboard objectives add event_raid dummy "Набег"

tellraw @a {"text":"[Живой Мир] Scoreboard-системы инициализированы: расы, классы, гильдии, события.","color":"gold"}
