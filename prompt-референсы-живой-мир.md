# ПРОМТЫ ДЛЯ ГЕНЕРАЦИИ РЕФЕРЕНСОВ: «Живой аниме-мир» (Minecraft 1.20.1, Forge)

> Дополнение к `prompt-живой-мир-майн.md`. Здесь — готовые промты для генераторов изображений (GigaChat, Midjourney, Stable Diffusion, DALL·E и др.), чтобы получить референсы под художественную часть сборки: главное меню, интерфейс, локации, NPC, фракции, предметы, расы, классы и события.

---

## 0. ОБЩИЕ ПРАВИЛА ГЕНЕРАЦИИ

**Как пользоваться:**
1. Копировать блок **Prompt (EN)** — большинство генераторов точнее понимают английский. Русская строка рядом — для генераторов, которые работают с русским.
2. Указывать соотношение сторон из строки «Формат».
3. Генерировать 3–4 варианта на один промт, выбирать лучший.
4. Дорисовывать/чистить вручную (убрать лишние надписи, обрезать, привести к палитре Minecraft).

**Единый стиль-префикс (можно добавлять в начало любого промта):**
```
anime fantasy illustration, cel-shaded, clean line art, soft painterly lighting, Studio Ghibli meets modern anime RPG key visual, rich but harmonious colors, detailed, no text, no watermark
```

**Единый негативный промт (для всех):**
```
text, letters, watermark, logo, signature, blurry, lowres, jpeg artifacts, photorealistic, 3D render, western cartoon, deformed hands, extra fingers, cropped, frame, border, oversaturated, muddy colors, nsfw
```

**Под Minecraft (важно для бота):**
- Генератор не рисует ванильные текстуры 16×16 и готовые скины 64×64 — результат используется **как референс** (образец формы, цвета, композиции), а не как финальный ассет.
- Для скинов бери раздел C: «full body, standing, front view, symmetrical» → художник/бот перерисовывает в 64×64 PNG (Steve/Alex).
- Для FancyMenu — PNG 1920×1080 (16:9), для иконок — 512×512 (1:1), для персонажей — 2:3 (832×1216 и подобные).
- Для построек из референсов B: упростить форму до блоков, собрать палитру 12–16 цветов (например, по референсу подобрать аналоги: sandstone, deepslate, spruce, copper, dark oak).
- Прозрачный фон: если генератор не умеет, генерируй на однотонном тёмном фоне и вырезай.

---

## A. ГЛАВНОЕ МЕНЮ И ИНТЕРФЕЙС

### A1. Фон главного меню (FancyMenu, стиль Зимана)
**Для чего:** фон 1920×1080 для главного меню; вверху оставить место под логотип, в центре — под кнопки.
**Формат:** 16:9
```
anime fantasy kingdom at night, view from a hill over a walled capital city with a tall castle, warm glowing windows, magical blue and gold lights, distant mountains, a huge moon, soft clouds, a winding road with lanterns leading to the gates, cinematic composition, empty sky in the upper center for a logo, calm central area for menu buttons, atmospheric, highly detailed background art, no characters in the foreground, no text
```
RU: Ночное аниме-королевство, вид с холма на столицу со стенами и замком, тёплые окна, магические синие и золотые огни, большая луна, пустое небо под логотип и спокойный центр под кнопки.

### A2. Логотип / герб королевства
**Для чего:** логотип в меню, эмблема сборки.
**Формат:** 1:1 (или 16:9 для широкого лого)
```
heraldic crest of a fantasy kingdom, a golden crown above a shield with a stylized sun and crossed sword and quill, deep navy and royal blue enamel, gold trim, small gems, anime cel-shaded illustration, clean bold silhouette, centered, isolated on flat dark background, no text
```
RU: Герб королевства — золотая корона над щитом с солнцем, мечом и пером, синяя эмаль с золотом, изолированно на тёмном фоне.

### A3. Экран загрузки (Drippy Loading Screen)
**Формат:** 16:9
```
anime fantasy landscape, a stone road through a flowering meadow toward a distant castle and a tavern by the road, morning sun rays, floating petals, soft haze, peaceful mood, wide cinematic panorama, empty space at the bottom for a loading bar, detailed, no text
```
RU: Утренняя аниме-панорама — дорога через цветущий луг к замку и таверне у дороги, лучи солнца, лепестки, пустое место внизу под полосу загрузки.

### A4. Набор HUD (RPG-HUD-стиль, референс)
**Для чего:** рамки портрета, полосы HP/маны/опыта, компас — для ресурспака AnimeUI.
**Формат:** 16:9 (лист с элементами) или по одному 1:1
```
game UI kit, RPG HUD elements, circular character portrait frame, ornate gold and dark blue bars for health and mana, thin experience bar, round compass with a needle, small item durability frames, anime fantasy style, cel-shaded, clean edges, flat vector-like shapes, arranged neatly on a dark neutral background, no text, no numbers
```
RU: Набор RPG-HUD — круглая рамка портрета, полосы здоровья и маны в тёмно-синем с золотом, тонкая полоса опыта, круглый компас, аккуратно разложено на тёмном фоне без текста и цифр.

### A5. Окно журнала квестов (FTB Quests-стиль, референс)
**Формат:** 16:9
```
fantasy RPG quest journal UI, open book with parchment pages and a dark leather cover with gold corners, chapter tabs on the side, small map and wax seal decorations, warm lamp light, anime illustration style, clean layout with empty areas for content, no text
```
RU: Журнал квестов — раскрытая книга с пергаментом и тёмной кожаной обложкой с золотыми углами, вкладки-главы, маленькая карта и сургучная печать, пустые области под контент.

### A6. Иконки предметов (лист 4×2)
**Для чего:** пропуск заставы, жетон гильдии, письмо, монеты, свиток, зелье, ключ, книга.
**Формат:** 1:1
```
RPG item icon set, eight separate icons arranged in a 4x2 grid on a dark flat background: a wax-sealed passage writ, a bronze guild token, a sealed letter, gold and silver coins, a rolled magic scroll, a glowing red potion, an ornate iron key, a leather quest book, anime fantasy style, crisp cel-shaded icons, soft inner glow, each icon centered in its cell, no text
```
RU: Набор из 8 RPG-иконок на тёмном фоне: пропуск с печатью, бронзовый жетон гильдии, запечатанное письмо, золотые и серебряные монеты, свиток, красное зелье, ключ, книга квестов.

### A7. Карта мира (стиль Antique Atlas / Xaero's)
**Формат:** 16:9
```
hand-drawn fantasy world map on aged parchment, a kingdom with a walled capital, small towns, a river, forests, mountains, a swamp, a coastline, tiny illustrated icons for a castle, a tavern, a watchtower and a dungeon entrance, ink lines, muted earth tones with blue water, anime storybook style, top-down view, no text, no labels
```
RU: Нарисованная от руки карта королевства на пергаменте — столица, городки, река, леса, горы, побережье, иконки замка, таверны, сторожевой башни и входа в данж, без подписей.

### A8. Кнопки меню (UI-кит, 3 состояния)
**Формат:** 1:1 (лист)
```
fantasy game menu button set, three horizontal buttons stacked: normal, hovered with a soft golden glow, pressed, dark blue translucent plates with thin gold ornaments and chamfered corners, anime RPG style, clean flat shapes, centered on dark background, no text
```
RU: Три горизонтальные кнопки — обычная, с золотым свечением при наведении, нажатая; тёмно-синие полупрозрачные пластины с золотым орнаментом.

---

## B. ЛОКАЦИИ И АРХИТЕКТУРА (референсы для построек и структур)

### B1. Столица королевства
**Формат:** 16:9
```
anime fantasy capital city, panoramic view from above, white stone walls, blue tiled roofs, a tall central castle with golden spires, market squares with colorful awnings, canals and stone bridges, cherry trees, banners with a sun emblem, bright afternoon light, Studio Ghibli style, highly detailed
```
RU: Столица с высоты — белокаменные стены, синяя черепица, замок с золотыми шпилями, рынки, каналы, мосты, сакура, знамёна с солнцем.

### B2. Улица столицы (вид от первого лица)
**Формат:** 16:9
```
eye-level street view inside a fantasy anime city, cobblestone street, half-timbered shops, a bakery, a blacksmith with glowing forge, lanterns, flower boxes, townspeople silhouettes in the distance, warm morning light, inviting atmosphere, detailed background
```
RU: Улица города на уровне глаз — брусчатка, фахверковые лавки, пекарня, кузница со свечением горна, фонари, цветы в ящиках, силуэты горожан вдали.

### B3. Деревня (стиль CTOV)
**Формат:** 16:9
```
medieval anime village in a green valley, wooden and stone cottages with thatched roofs, a small chapel, a windmill, farm fields, a well in the center, a dirt road with a signpost, chickens, a forest edge behind, soft morning mist, isometric-like elevated view, detailed, no text
```
RU: Деревня в зелёной долине — деревянные и каменные домики, часовня, мельница, поля, колодец, дорога с указателем, куры, лес на заднем плане, утренний туман, вид сверху.

### B4. Таверна снаружи
**Формат:** 16:9
```
cozy fantasy tavern at the edge of a forest road, two-story timber building with a steep red roof, glowing windows, a hanging wooden sign with a mug emblem, stables on the side, a lantern post, barrels, smoke from the chimney, dusk, warm light, anime background art
```
RU: Уютная таверна у лесной дороги — двухэтажный деревянный дом с красной крышей, светящиеся окна, вывеска с кружкой, конюшня, фонарь, бочки, дым из трубы, сумерки.

### B5. Таверна внутри
**Формат:** 16:9
```
interior of a fantasy tavern, crackling fireplace, long wooden tables and benches, a bar counter with barrels and mugs, a staircase to the rooms, a notice board with quest papers, hanging chandelier, warm amber light, a few silhouetted patrons, anime illustration, cozy, detailed
```
RU: Интерьер таверны — камин, длинные столы, стойка с бочками и кружками, лестница на второй этаж, доска объявлений, люстра, тёплый янтарный свет, силуэты посетителей.

### B6. Гильдия охотников
**Формат:** 16:9
```
hunter guild hall in a fantasy anime city, a large stone hall with a giant wooden board covered in quest papers, mounted monster trophies, a weapons rack, a counter with a guild receptionist silhouette, high arched windows, dusty sunbeams, banners with a fang and bow emblem, epic yet grounded, detailed
```
RU: Зал гильдии охотников — большая каменная зал с доской объявлений, трофеи монстров на стенах, стойка оружия, стойка регистрации, высокие окна, лучи света, знамёна с эмблемой клыка и лука.

### B7. Гильдия торговцев / рынок
**Формат:** 16:9
```
bustling fantasy market square, colorful awnings, spice stalls, fabric rolls, potion bottles, scales and coin chests on a merchant guild counter, a tall scale sign above a stone building, shoppers, crates, bright midday light, anime background art, rich detail
```
RU: Рынок гильдии торговцев — цветные навесы, пряности, ткани, зелья, весы и сундук с монетами на стойке, вывеска с весами на каменном здании, покупатели, ящики, яркий полдень.

### B8. Больница / церковь-лазарет
**Формат:** 16:9
```
fantasy anime hospital inside a white chapel, rows of clean beds with green blankets, shelves of herbs and potion bottles, stained glass window with a sun-and-leaf motif, a healer in white robes tending a patient silhouette, soft daylight, calm healing atmosphere, detailed
```
RU: Лазарет в белой часовне — ряды чистых кроватей, полки с травами и зельями, витраж с мотивом солнца и листа, целительница в белых одеждах, мягкий дневной свет.

### B9. Застава с воротами
**Формат:** 16:9
```
fortified kingdom outpost gate on a mountain road, tall stone wall with a wooden portcullis, two guard towers with blue banners, a checkpoint booth with a ledger, lanterns, snowy pine forest behind, morning light, anime background art, detailed
```
RU: Застава на горной дороге — высокая каменная стена с решётчатыми воротами, две сторожевые башни с синими знамёнами, будка с журналом, фонари, заснеженный сосновый лес, утро.

### B10. Данж: катакомбы
**Формат:** 16:9
```
ancient underground catacombs, crumbling stone arches, flickering torches on walls, moss and roots, old coffins and carved runes, shallow water on the floor, a distant blue torch glow, dark fantasy anime style, atmospheric, detailed
```
RU: Древние катакомбы — разрушенные арки, факелы, мох и корни, саркофаги, руны, вода на полу, синее свечение вдали.

### B11. Данж: ледяная крепость
**Формат:** 16:9
```
frozen dungeon hall inside an ice fortress, giant icicles, glowing blue crystals, cracked frozen floor, ancient frozen statues, a huge door sealed with frost, cold light shafts, anime dark fantasy style, epic, detailed
```
RU: Ледяной зал в крепости — гигантские сосульки, синие кристаллы, треснувший лёд, застывшие статуи, огромная дверь во льду, холодные лучи света.

### B12. Данж: огненный замок
**Формат:** 16:9
```
volcanic dungeon hall, black stone pillars, rivers of lava, hanging iron chains, glowing embers in the air, a massive door with a fire sigil, red and orange light, anime dark fantasy style, epic composition, detailed
```
RU: Огненный зал — чёрные каменные колонны, реки лавы, цепи, искры в воздухе, огромная дверь с огненной печатью, красно-оранжевый свет.

### B13. Данж: руины / крепость
**Формат:** 16:9
```
overgrown ruined fortress in a forest, broken towers, ivy-covered walls, a collapsed bridge, glowing blue runes on stones, shafts of sunlight through the canopy, mysterious, anime fantasy background art, detailed
```
RU: Заросшая руинами крепость в лесу — разрушенные башни, стены в плюще, обрушенный мост, светящиеся синие руны, лучи солнца сквозь кроны.

### B14. Арена босса
**Формат:** 16:9
```
epic boss arena inside a ruined cathedral, circular stone floor with a glowing magic circle, broken columns, flying rubble, purple lightning in the dark sky above the open roof, dramatic rim light, anime dark fantasy key art, no characters
```
RU: Арена босса в разрушенном соборе — круглый каменный пол с магическим кругом, сломанные колонны, обломки в воздухе, фиолетовые молнии в тёмном небе, драматический свет, без персонажей.

---

## C. ПЕРСОНАЖИ (референсы для скинов CustomNPCs и портретов)

> Общая концовка для всех персонажей: `full body, standing pose, front view, symmetrical, plain light background, anime character design sheet, clean cel-shaded, distinct silhouette, no text`. Формат: 2:3.

### C1. Герой-наёмник (человек)
```
young human adventurer, short messy brown hair, determined eyes, worn leather armor with a blue scarf, a longsword on the back, travel cloak, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C2. Эльф-лучник
```
elf ranger, long silver hair, pointed ears, green hooded cloak, leather bracers, ornate bow and quiver, calm expression, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C3. Дворф-кузнец
```
dwarf blacksmith, broad shoulders, braided red beard, heavy apron and gloves, hammer over shoulder, glowing forge embers as accents, warm smile under bushy brows, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C4. Зверолюд
```
beastkin warrior, cat-like ears and tail, shaggy dark hair, fur-trimmed vest, claw gauntlets, golden eyes, agile stance, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C5. Трактирщик
```
friendly tavern keeper, middle-aged, wool vest over a white shirt, rolled sleeves, towel over shoulder, holding a wooden mug, warm smile, cozy lantern light, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C6. Страж заставы
```
kingdom gate guard, polished steel armor with blue tabard and sun emblem, halberd, helmet under one arm, stern but tired face, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C7. Гильдмастер охотников
```
veteran hunter guild master, tall scarred man, worn dark coat with fang emblem, greatsword on his back, gauntlet, confident posture, one glowing eye, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C8. Торговец
```
cheerful merchant, colorful layered robe, wide-brimmed hat with a feather, coin pouch on belt, ledger under arm, sly smile, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C9. Целительница / жрица
```
healer priestess, white and green robes with leaf embroidery, long auburn hair, gentle eyes, a wooden staff topped with a glowing leaf crystal, satchel of herbs, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C10. Гильдмастер торговцев
```
merchant guild master, elegant navy coat with gold trim, scales emblem brooch, monocle, silver hair, carrying a heavy strongbox, composed expression, anime fantasy character design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

### C11. Босс данжа
```
ancient dungeon boss, towering armored lich king, cracked obsidian crown, tattered royal cloak, glowing violet runes on armor, massive runeblade, dark mist at his feet, anime dark fantasy boss design, full body, standing pose, front view, symmetrical, plain background, cel-shaded, no text
```

---

## D. РАСЫ, КЛАССЫ, ФРАКЦИИ, СОБЫТИЯ

### D1. Четыре расы (линейка)
**Формат:** 16:9
```
four fantasy races standing in a row, human adventurer, tall elf ranger, stocky dwarf blacksmith, beastkin warrior with cat ears, anime fantasy character lineup, full body, front view, equal spacing, plain background, cel-shaded, clean silhouettes, no text
```
RU: Линейка из четырёх рас — человек-приключенец, высокий эльф-лучник, коренастый дворф-кузнец, зверолюд с кошачьими ушами.

### D2. Четыре класса (карточки)
**Формат:** 16:9
```
four RPG class cards side by side: a warrior with sword and shield, a mage with a glowing spellbook and staff, a rogue with twin daggers, a priest with a staff and holy light, anime fantasy character design, full body, front view, plain background, cel-shaded, no text
```
RU: Четыре классовые карточки — воин с мечом и щитом, маг со светящейся книгой и посохом, разбойник с двумя кинжалами, жрец с посохом и святым светом.

### D3. Эмблемы четырёх гильдий
**Формат:** 1:1
```
set of four heraldic guild emblems in a 2x2 grid on a dark background: crossed bow and fang for hunters, scales and coin for traders, shield and tower for the city guard, sun and green leaf for the church, gold and enamel, anime fantasy style, clean vector-like shapes, each centered, no text
```
RU: Набор из 4 эмблем в сетке 2×2: лук и клык (охотники), весы и монета (торговцы), щит и башня (стража), солнце и зелёный лист (церковь).

### D4. Случайные события (4 сцены)
**Формат:** 16:9 (по одной сцене) или 2×2
- **Караван:**
```
traveling merchant caravan on a forest road, covered wagons with colorful goods, guards on horses, lanterns, autumn trees, anime fantasy illustration, detailed, no text
```
- **Набег бандитов:**
```
bandit raid on a village road at dusk, masked raiders with torches, villagers running, a guard drawing a sword, smoke and sparks, anime fantasy illustration, dynamic, detailed, no text
```
- **Ярмарка:**
```
fantasy town fair in a square, colorful stalls, lanterns and banners, fireworks in the evening sky, crowds, anime fantasy illustration, festive, warm, detailed, no text
```
- **Гонец с письмом:**
```
messenger riding a horse through a forest path, leather satchel with a sealed letter, dust trail, speed lines, anime fantasy illustration, dynamic, detailed, no text
```

### D5. Титульный арт сюжета (key art)
**Формат:** 16:9
```
epic anime fantasy key art, a small party of adventurers standing on a cliff looking toward a distant castle, a magic portal glowing in the sky above a dark forest, a dragon silhouette in the clouds, golden sunrise, dramatic composition, detailed, no text
```
RU: Ключевой арт — отряд приключенцев на утёсе смотрит на далёкий замок, в небе над тёмным лесом светится магический портал, силуэт дракона в облаках, золотой рассвет.

### D6. Мудуборд / палитра (под шейдер и ресурспак)
**Формат:** 16:9
```
color palette mood board for an anime fantasy RPG, twelve swatches: deep navy, royal blue, warm gold, parchment cream, forest green, cherry blossom pink, ember orange, lavender, stone grey, moss brown, arcane violet, magic cyan, with two small reference mood images: a lantern-lit street at night and a sunny meadow with a castle, clean layout, no text
```
RU: Палитра из 12 цветов + две мини-референсные картинки: ночная улица с фонарями и солнечный луг с замком.

---

## E. КУДА ИДЁТ КАЖДЫЙ РЕФЕРЕНС

| Референс | Куда использовать в сборке | Формат |
|-----------|----------------------------|--------|
| A1 (фон меню) | `config/fancymenu/assets/` → фон главного меню FancyMenu | PNG 1920×1080 |
| A2 (логотип) | Там же → логотип над кнопками | PNG с прозрачностью |
| A3 (загрузка) | Drippy Loading Screen / FancyMenu | PNG 1920×1080 |
| A4, A8 (HUD, кнопки) | Ресурспак `AnimeUI` (`assets/minecraft/textures/gui/`) | PNG 1:1 / полосы |
| A5 (журнал) | Оформление FTB Quests (ресурспак/тема) | PNG 16:9 |
| A6 (иконки) | Ресурспак: иконки предметов/UI | PNG 64–512 px |
| A7 (карта) | Стиль Antique Atlas 4 / Xaero's World Map | PNG 16:9 |
| B1–B14 | Строительство в MineColonies/вручную, схемы, концепты для структур | PNG 16:9 |
| C1–C11 | Скины NPC CustomNPCs 64×64 PNG (перерисовать по референсу), портреты в диалогах | 2:3 |
| D1–D2 | Иконки выбора расы/класса в стартовом диалоге | 16:9 |
| D3 | Иконки фракций/гильдий в UI и на знамёнах | 1:1 |
| D4 | Иллюстрации к квестам-событиям в FTB Quests | 16:9 |
| D5 | Титульный экран/обложка сборки | 16:9 |
| D6 | Настройка шейдера (Complementary/Bliss) и палитры ресурспака | 16:9 |

---

## F. КАК ПОПРОСИТЬ ДРУГОГО БОТА СГЕНЕРИРОВАТЬ РЕФЕРЕНСЫ

Скопировать боту:
```
Ты — художник-референсщик для сборки «Живой аниме-мир» (Minecraft 1.20.1, Forge).
Сгенерируй референсы по списку из файла prompt-референсы-живой-мир.md (разделы A–D):
- A1–A8: фон меню, логотип, загрузочный экран, HUD, журнал квестов, иконки предметов, карта, кнопки;
- B1–B14: локации (столица, деревня, таверна снаружи/внутри, гильдии, лазарет, застава, 5 данжей, арена босса);
- C1–C11: персонажи (герой, эльф, дворф, зверолюд, трактирщик, страж, гильдмастеры, торговец, целительница, босс);
- D1–D6: расы, классы, эмблемы гильдий, 4 события, титульный арт, палитра.
Для каждого используй Prompt (EN) + стиль-префикс и негативный промт из раздела 0;
формат — как указано в промте (16:9 для фонов и локаций, 2:3 для персонажей, 1:1 для иконок/эмблем).
Сохрани результаты в папку artifacts/refs/ с именами вида A1-main-menu.png, B5-tavern-interior.png, C2-elf-ranger.png и т.д.
В конце выведи таблицу «файл — что изображено — куда использовать» по разделу E.
Если генератор не поддерживает английский — используй русскую строку RU из описания.
```
