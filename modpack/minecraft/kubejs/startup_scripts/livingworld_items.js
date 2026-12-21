// ============================================================
// livingworld_items.js — свои предметы «Живого мира» (KubeJS, 1.20.1)
// Папка: kubejs/startup_scripts/livingworld_items.js
// После правок — перезапуск игры (предметы регистрируются на старте)
// ============================================================
StartupEvents.registry('item', event => {
	// --- Пропуск заставы (нельзя выбросить — страж проверяет наличие) ---
	event.create('outpost_pass')
		.displayName('§bПропуск заставы')
		.lore(['§7Официальный документ королевства.', '§7Проход через заставы.'])
		.texture('minecraft:item/paper')
		.fireResistant(true)

	// --- Жетон гильдии ---
	event.create('guild_token')
		.displayName('§6Жетон гильдии')
		.lore(['§7Знак принадлежности к гильдии.', '§7Ранг гильдии — в scoreboard.'])
		.texture('minecraft:item/gold_nugget')

	// --- Письмо (квестовые доставки) ---
	event.create('sealed_letter')
		.displayName('§fЗапечатанное письмо')
		.lore(['§7Доставить адресату. Не вскрывать!'])
		.texture('minecraft:item/paper')

	// --- Грамота на основание колонии ---
	event.create('colony_charter')
		.displayName('§eГрамота на колонию')
		.lore(['§7Позволяет основать колонию MineColonies.'])
		.texture('minecraft:item/map')

	// --- Расовые перки (выдаются Стражем выбора расы) ---
	event.create('race_token_human').displayName('§fПерк: Человек').lore(['§7Адаптивность: +1 к везению торговцев']).texture('minecraft:item/leather')
	event.create('race_token_elf').displayName('§aПерк: Эльф').lore(['§7Лесная грация: скидка на травы и луки']).texture('minecraft:item/feather')
	event.create('race_token_dwarf').displayName('§6Перк: Дворф').lore(['§7Кузнечное дело: скидка на руду и металл']).texture('minecraft:item/iron_ingot')
	event.create('race_token_beastkin').displayName('§dПерк: Зверолюд').lore(['§7Звериные чувства: уклонение +5%']).texture('minecraft:item/rabbit_hide')
})
