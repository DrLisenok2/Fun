# livingworld:raid_start — событие «Набег бандитов»
# Эффект: цены на еду/зелья +30%, оружие +20% (ветка диалога event_raid=1)
scoreboard players set @a event_raid 1
tellraw @a {"text":"[СОБЫТИЕ] Бандиты напали на окрестности! Цены на еду и зелья выросли, стража мобилизована.","color":"red"}
playsound minecraft:entity.ender_dragon.growl master @a ~ ~ ~ 1 1
