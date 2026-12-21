# livingworld:fair_start — событие «Ярмарка/Караван» (раз в 2-3 дня)
# Эффект: приезжий торговец даёт скидку -20% (ветка диалога event_fair=1)
scoreboard players set @a event_fair 1
tellraw @a {"text":"[СОБЫТИЕ] В королевство прибыл караван торговцев! Ярмарка: скидки -20% у приезжих торговцев.","color":"yellow"}
playsound minecraft:event.raid.horn master @a ~ ~ ~ 1 1
