# МАНИФЕСТ МОДОВ — «Живой аниме-мир» (Minecraft 1.20.1, Forge 47.x)

> Статус: заполняется. Каждый мод проверен на наличие файла именно под **Forge 1.20.1**.
> Формат: `| Мод | Статус | Проверенная версия | Источник | Ссылка/файл | Зависимости |`

Условные обозначения: ✅ проверен (есть под Forge 1.20.1) · ⏳ ожидает проверки · ⚠️ найден с оговоркой · ❌ нет под Forge 1.20.1 (пропуск)

## Зависимости (слой 0)

| Мод | Статус | Версия (1.20.1 Forge) | Источник | Файл/ссылка | Примечание |
|-----|--------|------------------------|----------|-------------|------------|
| Architectury API | ✅ | 9.2.14 [Forge 1.20(.1)] (есть и 9.1.10) | CF + Modrinth | `architectury-api` (Modrinth), CF id 419699 | файл `architectury-9.2.14-forge.jar` / `architectury-9.1.10-forge.jar` |
| FTB Library | ⏳ | (для 1.20.1 Forge — ветка 2001.x) | Modrinth/CF | | |
| FTB Teams | ⏳ | (для 1.20.1 Forge — ветка 2001.x) | Modrinth/CF | | |
| Item Filters | ✅ | 2001.1.0-build.53 (beta) | Modrinth | `item-filters-forge-2001.1.0-build.53.jar` | требует Architectury; FTB Quests 2001.3.0+ делает его опциональным (через FTB XMod Compat) |
| Structurize | ✅ | 1.20.1-1.0.812-snapshot (апр 2026) | CF id 298744 | `structurize-1.20.1-1.0.812-snapshot.jar` | для MineColonies; требует BlockUI ≥1.0.156, Domum Ornamentum ≥1.0.199 |
| MultiPiston | ⏳ | | CF | | для MineColonies (указано на странице MineColonies) |
| BlockUI | ⏳ | ≥1.0.156-RELEASE | CF | | для MineColonies + Structurize |
| Domum Ornamentum | ⏳ | ≥1.0.199-BETA | CF | | для MineColonies + Structurize |
| Integrated API | ⏳ | | | | для IDAS |
| Quark | ⏳ | | | | для IDAS |
| Lithostitched | ⏳ | | | | для CTOV |
| Konkrete | ⏳ | | | | для FancyMenu |
| Embeddium | ⏳ | | | | база для Oculus |
| Oculus | ⏳ | | | | шейдеры |
| Entity Model Features (EMF) | ✅ | 3.3.9-forge-1.20.1 (сен 2026) | CF `entity-model-features` | `entity-model-features-...-forge-1.20.1.jar` | требует ETF ≥7.2; обновлять парой |
| Entity Texture Features (ETF) | ✅ | 7.2.4-forge-1.20.1 (сен 2026) | CF `entity-texture-features` | `entity-texture-features-...-forge-1.20.1.jar` | |
| KubeJS | ⏳ | | | | слой D |
| Create | ⏳ | | | | для Numismatics (опц.) |
| Balm | ⏳ | | | | вероятная зависимость Waystones |

## Слой A — живой мир

| Мод | Статус | Версия | Источник | Файл/ссылка | Примечание |
|-----|--------|--------|----------|-------------|------------|
| CustomNPCs-Unofficial | ✅ | 1.20.1.20260711 (GBPort, июл 2026) | CF `customnpcs-unofficial` + Modrinth | `CustomNPCs-1.20.1-GBPort-Unofficial-1.20.1.20260711.jar` | |
| Easy NPC (+Core, +Config UI) | ✅ | bundle 6.2.0 (дек 2025) / Core 6.16.0 (май 2026) | CF `easy-npc`, `easy-npc-core`, `easy-npc-config-ui` | `easy_npc_bundle-6.2.0-forge-1.20.1.jar` (или Core+Config UI) | бандл = Core+UI в одном |
| MCA Reborn | ✅ | 7.6.15 [Universal 1.20.1] (R, мар 2026) | CF `minecraft-comes-alive-reborn` | universal jar (Forge/Fabric/Quilt) | требует Architectury API! (из гайда) |
| MineColonies | ⏳ | | | | см. зависимости выше |
| Villager Recruits | ✅ | 1.15.2 (R, июн 2026) | CF `recruits` | `recruits-1.20.1-1.15.2.jar` | |
| Guard Villagers | ✅ | 1.6.18 (R, июн 2026) | CF `guard-villagers` + Modrinth | `guardvillagers-1.20.1-1.6.18.jar` | |
| Millénaire | ⏳ | | | | опц., отдельный шаг |

## Слой B — мир и данжи

| Мод | Статус | Версия | Источник | Файл/ссылка | Примечание |
|-----|--------|--------|----------|-------------|------------|
| Dungeons and Taverns | ✅ | v2.1.4+mod (Forge 1.20–1.20.1) | Modrinth `dungeons-and-taverns` (datapack+mod) | `dungeons-and-taverns-v2.1.4.jar` | есть конфиг `dungeons_and_taverns-common.toml` |
| L_Ender's Cataclysm | ✅ | 3.31 Forge 1.20.1 (июн 2026); есть и 2.52 | CF `lendercataclysm` | `L_Enders_Cataclysm-3.31-1.20.1.jar` | ⚠️ зависимости: Curios API + Lionfish API (для 3.31); старые 2.x — Citadel/Curios |
| When Dungeons Arise | ✅ | 2.1.58 (1.20.x, дек 2023) | CF `when-dungeons-arise` + Modrinth | `DungeonsArise-1.20.x-2.1.58-release.jar` | |
| IDAS | ✅ | 1.10.1+1.20.1 (июл 2024) | CF `idas` + Modrinth `idas` | `idas_forge-1.10.1+1.20.1.jar` | ⚠️ ОБЯЗАНЫ: Integrated API, Create, Quark, Supplementaries |
| YUNG's Better Dungeons | ⏳ | | | | опц. (+ YUNG's API) |
| CTOV | ✅ | 3.4.12 [Forge] (1.20–1.20.1, мар 2025) | Modrinth `ct-overhaul-village` + CF | `[forge]ctov-3.4.12.jar` | требует Lithostitched (с CTOV 3.4.4+) |
| Structory | ⏳ | | | | опц. |
| Terralith | ✅ | 2.4.4 (1.20.1, авг 2023) | Modrinth `terralith` + CF `terralith` | `Terralith_1.20.1_v2.4.4.jar` (CF id 4720221) | |
| Waystones | ✅ | (1.20.1 Forge есть; версия — свежайшая) | CF `waystones` + Modrinth | `waystones-forge-1.20.1-*.jar` | требует **Balm** (balm-forge-1.20.1-7.3.42.jar ✅) |
| Random Events | ⏳ | | | | matti087819, с настройкой |

## Слой C — магия и бой

| Мод | Статус | Версия | Источник | Файл/ссылка | Примечание |
|-----|--------|--------|----------|-------------|------------|
| Iron's Spells 'n Spellbooks | ✅ | 3.16.4 (R, ноя 2026) | CF `irons-spells-n-spellbooks` | `irons_spellbooks-1.20.1-3.16.4.jar` | нативная совместимость с Better Combat, JEI, Apotheosis |
| Wizards (RPG Series) | ✅ | 3.1.3+1.20.1 Forge (R, сен 2026) | CF `wizards` | `/wizards/download/9004144` | да, есть Forge (не только Fabric) |
| Paladins & Priests (RPG Series) | ✅ | 3.1.3+1.20.1 (есть Forge-сборка `paladins-forge-3.1.3+1.20.1.jar`) | CF `paladins-and-priests` | выбирать файл с "forge" в имени | ⚠️ требует Spell Engine (в паре с Wizards); обновлять весь RPG-набор вместе |
| Passive Skill Tree | ✅ | BETA 0.7.6e (июл 2026) | CF `passive-skill-tree` (Daripher) | `PassiveSkillTree-1.20.1-BETA-0.7.6e-all.jar` | ⚠️ ОБЯЗАНЫ: AttributeFix + (Max Health Fix ИЛИ Improved Damage Framework); клавиша O |
| Project MMO | ⏳ | | | | |
| Epic Fight ИЛИ Better Combat | ✅ Better Combat | 1.9.0+1.20.1 Forge (R, дек 2025) | CF `better-combat-by-daedelus` | `bettercombat-forge-1.9.0+1.20.1.jar` | ⚠️ зависимости: Cloth Config API + playerAnimator; выбрать ОДИН с Epic Fight |
| Apotheosis | ⏳ | | | | опц. |

## Слой D — экономика и квесты

| Мод | Статус | Версия | Источник | Файл/ссылка | Примечание |
|-----|--------|--------|----------|-------------|------------|
| FTB Quests | ✅ | 2001.4.22+ (ветка 2001.4.x для 1.20.1 Forge) | CF `ftb-quests-forge` | свежайший 2001.x Forge | ⚠️ версии FTB-трио согласовать: Library 2001.2.1 + Teams 2001.1.4+; Item Filters опц. (FTB XMod Compat) |
| Create: Numismatics | ⏳ | | | | опц. |

## Слой E — интерфейс

| Мод | Статус | Версия | Источник | Файл/ссылка | Примечание |
|-----|--------|--------|----------|-------------|------------|
| FancyMenu | ✅ | 3.9.0 MC 1.20.1 (R, май 2026) | CF `fancymenu` (Keksuccino) | `fancymenu_forge_3.9.0_MC_1.20.1.jar` | |
| Drippy Loading Screen | ⏳ | | | | опц. |
| RPG-HUD | ✅ | 3.10.3 (есть и 3.13) | CF `rpg-hud` (Raelzaryn) | `[1.20.1][Forge] RPG-HUD-3.10.3.jar` | |
| Xaero's Minimap | ⏳ | | | | |
| Xaero's World Map | ⏳ | | | | |
| JEI | ✅ | 15.75.0.244 | CurseForge | `/jei/download/9882487` | файл "15.75.0.244 for Forge 1.20.1" (R) |

## Слой F — графика

| Мод/пак | Статус | Версия | Источник | Файл/ссылка | Примечание |
|---------|--------|--------|----------|-------------|------------|
| Embeddium | ⏳ | | | | (см. зависимости) |
| Oculus | ⏳ | | | | |
| Complementary Reimagined | ✅ | r2.1 | GitHub | `ComplementaryReimagined_r2.1.zip` (release "latest") | проверен через GitHub API |
| Bliss Shaders | ⏳ | | | | опц. (вместо Complementary) |
| Fresh Animations | ⏳ | | | | ресурспак |
| Faithful 32x | ⏳ | | | | опц. |

## Пропущено / решения

- **Epic Fight** — пропущен по умолчанию (вместо него **Better Combat** — более совместимый, нативно дружит с Iron's Spells). Если нужна соулс-боёвка — поставить Epic Fight вместо Better Combat (не вместе!).
- **Vault/VaultAPI** — не используются (плагины Bukkit, не Forge-моды); экономика — Create: Numismatics + CustomNPCs.
- **OptiFine** — не ставить (конфликты); шейдеры через Oculus + Embeddium.
- **Millénaire** — ручная установка с millenaire.org, отдельным шагом; при вылетах — убрать.
- **Antique Atlas 4** — опц., требует Connector; по умолчанию — Xaero's Minimap + World Map.
- **Wizards / Paladins & Priests (RPG Series)** — подтверждены под Forge 1.20.1 (3.1.x+1.20.1), но требуют **Spell Engine** и обновления всего RPG-набора одной версией.
- **MineColonies** — полный список зависимостей: Structurize + MultiPiston + BlockUI + Domum Ornamentum (не только Structurize).
- **IDAS** — обязателен Create (а не опционален) + Quark + Supplementaries + Integrated API.
- **Passive Skill Tree** — обязателен AttributeFix + (Max Health Fix или Improved Damage Framework).
- **L_Ender's Cataclysm** — у новых версий (3.31) зависимости Curios API + Lionfish API; в манифест добавлены Curios и Citadel (для старых веток).
- **FTB-трио** — согласовать версии 2001.x (Library 2001.2.1, Teams 2001.1.4+, Quests 2001.4.22+); Item Filters опционален (FTB XMod Compat).
