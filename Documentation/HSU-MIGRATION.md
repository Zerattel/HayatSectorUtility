# HSU — миграция на новые системы питания и медицины

Рабочий пакет: Zerattels Hayat Sector Utility. Резервная копия: соседняя папка HSU Legacy (не включать одновременно с HSU).
Полные оригинальные определения, текстуры и аудио сохранены в Legacy; ниже указаны старые идентификаторы, описания и параметры. Новые API и баланс не придумывались.

## Перенести после готовности движков Сурви

### Портативный диализатор крови — autodializ
Источник: ../../HSU Legacy/Items/Jobgear/SpecialGear.xml
Портативный диализатор крови создан мегакорпорацией «Hope» для применения в боевых условиях. Известно что этот портативный диализатор совместим с некоторыми видами скафандров. Применяется для очищения крови от различных гадостей - в первую очередь для лечения Сепсиса и Рабдомиолиза.

Старые параметры и привязки:
- Price {"baseprice": "300", "soldbydefault": "false"}
- Price {"storeidentifier": "merchantmedical", "sold": "true", "multiplier": "0.9"}
- Deconstruct {"time": "10"}
- Fabricate {"suitablefabricators": "fabricator", "requiredtime": "30"}
- RequiredSkill {"identifier": "medical", "level": "40"}
- RequiredItem {"identifier": "plastic", "mincondition": "0.5", "usecondition": "true"}
- RequiredItem {"identifier": "fpgacircuit"}
- RequiredItem {"identifier": "toolbelt"}
- RequiredItem {"identifier": "steel", "mincondition": "0.5", "usecondition": "true"}
- StatusEffect {"type": "OnWearing", "target": "This", "Condition": "-100", "disabledeltatime": "true", "delay": "0.3", "stackable": "false"}
- StatusEffect {"type": "OnBroken", "target": "This", "Condition": "100", "disabledeltatime": "true", "delay": "3", "stackable": "false"}
- StatusEffect {"type": "OnWearing", "target": "Contained,Character,This", "Condition": "-0.4", "comparison": "And"}
- Conditional {"IsDead": "false"}
- RequiredItem {"items": "batterycell", "type": "Contained"}
- StatusEffect {"type": "OnWearing", "target": "Contained,Character,This", "Condition": "-0.2", "comparison": "And"}
- Conditional {"IsDead": "false"}
- RequiredItem {"items": "fulguriumbatterycell", "type": "Contained"}
- StatusEffect {"type": "OnWearing", "target": "Character,This", "comparison": "Or", "disabledeltatime": "true"}
- Conditional {"IsDead": "false"}
- RequiredItem {"items": "mobilebattery", "type": "Contained"}
- ReduceAffliction {"identifier": "sepsis", "amount": "0.006"}
- ReduceAffliction {"identifier": "infectedwound", "amount": "0.009", "limbtype": "All"}
- ReduceAffliction {"identifier": "muscledamage", "amount": "0.007"}
- StatusEffect {"type": "OnWearing", "target": "Character,This", "comparison": "And"}
- Conditional {"IsDead": "false", "Condition": "gte 99"}
- RequiredItem {"items": "mobilebattery", "type": "Contained"}
- ItemContainer {"capacity": "1", "maxstacksize": "1", "hideitems": "true", "containedstateindicatorstyle": "battery"}
- Containable {"items": "mobilebattery"}

### Ремнабор для Автоматонов — automatonrepairer
Источник: ../../HSU Legacy/Items/Misc/Misc.xml
Ремнабор. Содержит в себе всё нужное для ремонта автоматонов. Синтетическую кожу, хорошие сплавы и ППВМ схемы.

Старые параметры и привязки:
- Fabricate {"suitablefabricators": "fabricator", "requiredtime": "25", "amount": "3"}
- RequiredSkill {"identifier": "electrical", "level": "16"}
- RequiredItem {"identifier": "fpgacircuit", "amount": "2"}
- RequiredItem {"identifier": "titaniumaluminiumalloy", "amount": "1"}
- RequiredItem {"identifier": "antibleeding2", "amount": "1"}
- Deconstruct {"time": "2"}
- RequiredSkill {"identifier": "electrical", "level": "25"}
- StatusEffect {"type": "OnUse", "target": "This,UseTarget", "Condition": "-100.0", "setvalue": "true"}
- Conditional {"IsMachine": "True"}
- StatusEffect {"type": "OnUse", "target": "This,UseTarget"}
- Conditional {"IsMachine": "! True"}
- StatusEffect {"type": "OnSuccess", "target": "UseTarget", "comparison": "and", "duration": "20"}
- Conditional {"IsMachine": "True"}
- Conditional {"HasTag": "hybernated"}
- ReduceAffliction {"type": "damage", "amount": "4"}
- ReduceAffliction {"type": "burn", "amount": "4"}
- ReduceAffliction {"type": "gunshotwound", "amount": "4"}
- Affliction {"identifier": "stun", "amount": "25"}
- StatusEffect {"type": "OnFailure", "target": "UseTarget", "comparison": "and", "duration": "10"}
- Conditional {"IsMachine": "True"}
- Conditional {"HasTag": "hybernated"}
- ReduceAffliction {"type": "damage", "amount": "4"}
- ReduceAffliction {"type": "burn", "amount": "4"}
- ReduceAffliction {"type": "gunshotwound", "amount": "4"}
- Affliction {"identifier": "stun", "amount": "20"}
- StatusEffect {"type": "OnSuccess", "target": "UseTarget", "comparison": "and", "duration": "2"}
- Conditional {"IsMachine": "True"}
- Conditional {"HasTag": "! hybernated"}
- ReduceAffliction {"type": "damage", "amount": "4"}
- ReduceAffliction {"type": "burn", "amount": "4"}
- ReduceAffliction {"type": "gunshotwound", "amount": "4"}
- StatusEffect {"type": "OnFailure", "target": "UseTarget", "comparison": "and", "duration": "1"}
- Conditional {"IsMachine": "True"}
- Conditional {"HasTag": "! hybernated"}
- ReduceAffliction {"type": "damage", "amount": "4"}
- ReduceAffliction {"type": "burn", "amount": "4"}
- ReduceAffliction {"type": "gunshotwound", "amount": "4"}
- StatusEffect {"type": "OnSuccess", "target": "UseTarget"}
- Conditional {"entitytype": "! automaton"}
- StatusEffect {"type": "OnFailure", "target": "UseTarget"}
- Conditional {"entitytype": "! automaton"}
- StatusEffect {"type": "OnBroken", "target": "This"}

### Пиво ''Пролетарий'' — Beer
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Довольно вкусное пиво с не самым высоким содержанием алкоголя. Сам напиток очень вкусный, и имеет приятное медовое послевкусие. На удивление качественное для своей цены

Старые параметры и привязки:
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true"}
- Conditional {"Condition": "equals 100"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-5.0"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "0.2"}
- ReduceAffliction {"identifier": "psychosis", "amount": "0.5"}
- ReduceAffliction {"identifier": "nausea", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.05"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"thirst": "gt 0.4"}
- ReduceAffliction {"type": "thirst", "amount": "2.5"}
- ReduceAffliction {"type": "hunger", "amount": "0.2"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- SpawnItem {"identifier": "he-emptybottle", "spawnposition": "SameInventory", "spawnifcantbecontained": "true"}
- Fabricate {"suitablefabricators": "vendfabr", "requiredtime": "1", "requiresrecipe": "false", "amount": "1"}
- RequiredItem {"identifier": "20mark", "amount": "2"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "0.8", "requiredmoney": "40", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Glass Bong — drugpipe
Источник: ../../HSU Legacy/Items/Misc/Misc.xml
Good for using various drugs

Старые параметры и привязки:
- Price {"baseprice": "70"}
- Price {"storeidentifier": "merchantoutpost"}
- Price {"storeidentifier": "merchantcity"}
- Price {"storeidentifier": "merchantresearch"}
- Price {"storeidentifier": "merchantmilitary"}
- Price {"storeidentifier": "merchantmine"}
- StatusEffect {"type": "OnUse", "target": "This"}
- RequiredItem {"items": "pipetobacco,cannabisfiber,opium", "type": "Contained"}
- StatusEffect {"type": "OnUse", "target": "Contained", "Condition": "-4.0", "disabledeltatime": "false"}
- RequiredItem {"items": "pipetobacco,cannabisfiber,opium", "type": "Contained"}
- StatusEffect {"tags": "medical", "type": "OnUse", "target": "Character"}
- Affliction {"identifier": "high", "amount": "3"}
- ReduceAffliction {"type": "damage", "amount": "0.08"}
- ReduceAffliction {"identifier": "psychosis", "amount": "1"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2"}
- Affliction {"identifier": "oxygenlow", "amount": "0.4"}
- RequiredItem {"items": "cannabisfiber", "type": "Contained"}
- StatusEffect {"tags": "medical", "type": "OnUse", "target": "Character"}
- ReduceAffliction {"type": "damage", "amount": "0.9"}
- ReduceAffliction {"type": "burn", "amount": "0.25"}
- Affliction {"identifier": "oxygenlow", "amount": "0.4"}
- Affliction {"identifier": "opiateaddiction", "amount": "0.5"}
- Affliction {"identifier": "opiateoverdose", "amount": "0.35"}
- ReduceAffliction {"identifier": "opiatewithdrawal", "amount": "0.9"}
- RequiredItem {"items": "opium", "type": "Contained"}
- StatusEffect {"tags": "medical", "type": "OnUse", "target": "Character"}
- Affliction {"identifier": "psychosisresistance", "amount": "15"}
- ReduceAffliction {"identifier": "psychosis", "amount": "5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "10"}
- Affliction {"identifier": "oxygenlow", "amount": "0.4"}
- RequiredItem {"items": "pipetobacco", "type": "Contained"}
- ItemContainer {"hideitems": "true", "drawinventory": "true", "capacity": "1", "maxstacksize": "1", "slotsperrow": "6", "itempos": "74,-281", "iteminterval": "0,0", "itemrotation": "0", "canbeselected": "false", "containedspritedepth": "0.79"}
- Containable {"items": "pipetobacco,cannabisfiber,opium"}

### Бренди «Dutchman's» — DutcBrandy
Источник: ../../HSU Legacy/Items/Misc/Food.xml
В 2385г. СБ корпорации Dutchman's UnderSurface Dockyard подметили, что работники в конце смены выпивают «самодельный» Бренди. Покопавшись в деле, СБ выяснили что это довольно распространено в рядах DUSD. Его производил некий «Лукас Флир». Когда об этом узнал сам Дуглас Датчмэн, он попросил дать ему попробовать Бренди Лукаса, и был восхищен его качеством настолько, что проспонсировал создание собственной Броварни «Dutchman's Brewery», которая принесла большой доход DUSD, и производит качественные и крепкие напитки по сей день.

Старые параметры и привязки:
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"IsBot": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "comparison": "And", "multiplyafflictionsbymaxvitality": "true", "disabledeltatime": "true"}
- Conditional {"IsBot": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "24.9"}
- Affliction {"identifier": "psychosisresistance", "amount": "99.6"}
- Affliction {"identifier": "drunk", "amount": "30.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "33.2"}
- ReduceAffliction {"identifier": "psychosis", "amount": "33.2"}
- ReduceAffliction {"identifier": "nausea", "amount": "33.2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "33.2"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "33.2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "8.3"}
- ReduceAffliction {"type": "damage", "amount": "3.32"}
- ReduceAffliction {"type": "thirst", "amount": "6.64"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "200"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"IsBot": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "2.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- ReduceAffliction {"type": "thirst", "amount": "0.4"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "20"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true", "comparison": "And"}
- Conditional {"Condition": "equals 100"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-6.0"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And", "delay": "10"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "1.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"thirst": "gt 0.4"}
- Conditional {"InWater": "false"}
- ReduceAffliction {"type": "thirst", "amount": "0.8"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"bladder": "gte 0.01"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "1", "requiredmoney": "60", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Медовуха «Святой Мёд» — HolyMead
Источник: ../../HSU Legacy/Items/Misc/Food.xml
«Святой Мёд» - это редкий и довольно экзотический слабоалкогольный газированный напиток. Попытка повторить древний земной напиток под названием «Медовуха», но никто не скажет насколько близки к оригинальному вкусу технологи из Святого Флота производящего этот напиток. Мёд для сусла производится в простых биореакторах на станции «Дионис». Его тонкий аромат мёда и мускатного ореха с нотками корицы и примерно такой-же вкус с хмельным послевкусием делает единственным минусом этого напитка непомерно высокую цену.

Старые параметры и привязки:
- SuitableTreatment {"type": "thirst", "suitability": "25"}
- SuitableTreatment {"type": "embarrassment", "suitability": "80"}
- SuitableTreatment {"type": "chemaddiction", "suitability": "50"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"IsBot": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "comparison": "And", "multiplyafflictionsbymaxvitality": "true", "disabledeltatime": "true"}
- Conditional {"IsBot": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "24.9"}
- Affliction {"identifier": "psychosisresistance", "amount": "99.6"}
- Affliction {"identifier": "drunk", "amount": "30"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "33.2"}
- ReduceAffliction {"identifier": "psychosis", "amount": "33.2"}
- ReduceAffliction {"identifier": "nausea", "amount": "33.2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "33.2"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "33.2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "8.3"}
- ReduceAffliction {"type": "damage", "amount": "3.32"}
- ReduceAffliction {"type": "thirst", "amount": "6.64"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "200"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"IsBot": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "1"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- ReduceAffliction {"type": "thirst", "amount": "0.4"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "20"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true", "comparison": "And"}
- Conditional {"Condition": "equals 100"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-6.0"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And", "delay": "10"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "1.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"thirst": "gt 0.4"}
- Conditional {"InWater": "false"}
- ReduceAffliction {"type": "thirst", "amount": "1"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"bladder": "gte 0.01"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "1", "requiredmoney": "80", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Вино «Лирикус» — LiricusWine
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Изысканное вино долгой (насколько это возможно в Хаятуйских условиях) выдержки. Имеет очень резкий, но многогранный и тонкий вкус. Ценители готовы вырывать бутылки этого вина с руками. Производиться и выдерживается вино на станциях «Лирикус»

Старые параметры и привязки:
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"IsBot": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "comparison": "And", "multiplyafflictionsbymaxvitality": "true", "disabledeltatime": "true"}
- Conditional {"IsBot": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "24.9"}
- Affliction {"identifier": "psychosisresistance", "amount": "99.6"}
- Affliction {"identifier": "drunk", "amount": "20.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "33.2"}
- ReduceAffliction {"identifier": "psychosis", "amount": "33.2"}
- ReduceAffliction {"identifier": "nausea", "amount": "33.2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "33.2"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "33.2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "8.3"}
- ReduceAffliction {"type": "damage", "amount": "3.32"}
- ReduceAffliction {"type": "thirst", "amount": "6.64"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "200"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"IsBot": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "2.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- ReduceAffliction {"type": "thirst", "amount": "0.4"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "20"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true", "comparison": "And"}
- Conditional {"Condition": "equals 100"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-6.0"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And", "delay": "10"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "0.9"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"thirst": "gt 0.4"}
- Conditional {"InWater": "false"}
- ReduceAffliction {"type": "thirst", "amount": "1.0"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"bladder": "gte 0.01"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "1", "requiredmoney": "60", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Синт-Орехи — nuts
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Питательные синтетические орехи. Очень хорошая закуска к пиву

Старые параметры и привязки:
- RequiredItem {"items": "diving", "type": "Picked", "requireempty": "True"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "True"}
- Conditional {"Condition": "equals 100"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-10.0"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Affliction {"identifier": "he-stuffed", "amount": "0.2"}
- ReduceAffliction {"type": "damage", "amount": "0.35"}
- Affliction {"identifier": "haste", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"thirst": "gt 0.4"}
- Affliction {"identifier": "thirst", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"hunger": "gt 0.1"}
- ReduceAffliction {"type": "hunger", "amount": "3"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendfabr", "requiredtime": "1", "requiresrecipe": "false", "amount": "1"}
- RequiredItem {"identifier": "20mark", "amount": "1"}
- RequiredItem {"identifier": "10mark", "amount": "1"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "0.8", "requiredmoney": "30", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Пиво «Опілля Корифей» — opilla
Источник: ../../HSU Legacy/Items/Misc/Food.xml
«Опілля Корифей» - это пиво, сваренное по рецепту, сохранившемуся ещё с времён земли. Известно о том, что этот рецепт был обнародован «Терранским Консенсусом» конфедерации Gleele. С тех пор люди, желающие испробовать один из немногих сохранившихся рецептов земного пойла обрели ещё один вариант в виде этого чудесного пива.

Старые параметры и привязки:
- SuitableTreatment {"type": "thirst", "suitability": "25"}
- SuitableTreatment {"type": "embarrassment", "suitability": "80"}
- SuitableTreatment {"type": "chemaddiction", "suitability": "50"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"IsBot": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "comparison": "And", "multiplyafflictionsbymaxvitality": "true", "disabledeltatime": "true"}
- Conditional {"IsBot": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "24.9"}
- Affliction {"identifier": "psychosisresistance", "amount": "99.6"}
- Affliction {"identifier": "drunk", "amount": "41.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "33.2"}
- ReduceAffliction {"identifier": "psychosis", "amount": "33.2"}
- ReduceAffliction {"identifier": "nausea", "amount": "33.2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "33.2"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "33.2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "8.3"}
- ReduceAffliction {"type": "damage", "amount": "3.32"}
- ReduceAffliction {"type": "thirst", "amount": "5.5"}
- ReduceAffliction {"type": "hunger", "amount": "0.2"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "200"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"IsBot": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "condition": "0", "setvalue": "true", "comparison": "And"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "2.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- ReduceAffliction {"type": "thirst", "amount": "2.5"}
- ReduceAffliction {"type": "hunger", "amount": "0.2"}
- ReduceAffliction {"type": "he-dieofthirst", "amount": "20"}
- StatusEffect {"type": "OnSuccess", "target": "This,UseTarget", "duration": "16.6", "comparison": "And", "multiplyafflictionsbymaxvitality": "true"}
- Conditional {"InWater": "false"}
- Conditional {"stun": "gt 0"}
- Conditional {"IsPlayer": "true"}
- Conditional {"bladder": "gte 0.01"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true", "comparison": "And"}
- Conditional {"Condition": "equals 100"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-6.0"}
- Conditional {"InWater": "false"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "he-internalburn", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And", "delay": "10"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "psychosisresistance", "amount": "6"}
- Affliction {"identifier": "drunk", "amount": "2.5"}
- ReduceAffliction {"identifier": "hallucinating", "amount": "2.0"}
- ReduceAffliction {"identifier": "psychosis", "amount": "2.0"}
- ReduceAffliction {"identifier": "nausea", "amount": "2"}
- ReduceAffliction {"identifier": "he-halucinova", "amount": "2.0"}
- ReduceAffliction {"identifier": "embarrassment", "strength": "2"}
- ReduceAffliction {"identifier": "chemaddiction", "amount": "0.5"}
- ReduceAffliction {"type": "damage", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"thirst": "gt 0.4"}
- Conditional {"InWater": "false"}
- ReduceAffliction {"type": "thirst", "amount": "2.5"}
- ReduceAffliction {"type": "hunger", "amount": "0.2"}
- StatusEffect {"type": "OnUse", "target": "Character", "comparison": "And"}
- Conditional {"bladder": "gte 0.01"}
- Conditional {"InWater": "false"}
- Affliction {"identifier": "bladder", "amount": "0.5"}
- Affliction {"identifier": "fillbladder", "amount": "3.0"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "1", "requiredmoney": "45", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### organcrate — organcrate
Источник: ../../HSU Legacy/Items/Misc/Misc.xml
(Описание в исходнике отсутствовало.)

Старые параметры и привязки:
- Price {"baseprice": "150"}
- Price {"storeidentifier": "merchantmedical", "sold": "true", "multiplier": "0.9", "minavailable": "8"}
- Deconstruct {"time": "10"}
- Fabricate {"suitablefabricators": "fabricator", "requiredtime": "20"}
- RequiredSkill {"identifier": "mechanical", "level": "20"}
- ItemContainer {"capacity": "12", "canbeselected": "false", "hideitems": "true", "keepopenwhenequipped": "true", "movableframe": "true"}
- Containable {"items": "smallitem,organ", "excludeditems": "toolbox,cargoscooter"}

### organtoolbox — organtoolbox
Источник: ../../HSU Legacy/Items/Misc/Misc.xml
(Описание в исходнике отсутствовало.)

Старые параметры и привязки:
- Price {"baseprice": "100"}
- Price {"storeidentifier": "merchantmedical", "sold": "true", "multiplier": "0.9", "minavailable": "8"}
- Deconstruct {"time": "10"}
- Fabricate {"suitablefabricators": "fabricator", "requiredtime": "20"}
- RequiredSkill {"identifier": "mechanical", "level": "20"}
- Price {"baseprice": "25"}
- Price {"locationtype": "outpost", "multiplier": "1", "minavailable": "4"}
- Price {"locationtype": "city", "multiplier": "0.9", "minavailable": "6"}
- Price {"locationtype": "research", "multiplier": "1.25", "minavailable": "1"}
- Price {"locationtype": "military", "multiplier": "1.25", "minavailable": "1"}
- Price {"locationtype": "mine", "multiplier": "1.25", "minavailable": "8"}
- Affliction {"identifier": "blunttrauma", "strength": "2"}
- Affliction {"identifier": "stun", "strength": "0.6"}
- StatusEffect {"type": "OnUse", "target": "UseTarget"}
- Conditional {"entitytype": "eq Character"}
- ItemContainer {"capacity": "6", "keepopenwhenequipped": "true", "movableframe": "true"}
- Containable {"items": "smallitem,organ", "excludeditems": "toolbelt,toolbox"}

### Газировка ''Supreme-Soda'' — soda_spire
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Вкусная, освежающая и распространённая по Хаяту газировка. Отлично утоляет жажду

Старые параметры и привязки:
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true"}
- Conditional {"Condition": "equals 100"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-10.0"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Affliction {"identifier": "haste", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"thirst": "gt 0.4"}
- ReduceAffliction {"type": "thirst", "amount": "3"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendfabr", "requiredtime": "1", "requiresrecipe": "false", "amount": "1"}
- RequiredItem {"identifier": "20mark", "amount": "2"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "0.8", "requiredmoney": "45", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

### Консервированная Вода — water_shit
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Лучше, чем пить воду за бортом, но не сосвем. Химически обработанная банка воды, которая теряет свои свойства при термической обработке. Никто на самом деле не знает, вода ли это вообще, но жажду вполне себе утоляет.

Старые параметры и привязки:
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "true"}
- Conditional {"Condition": "equals 100"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-10.0"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Affliction {"identifier": "haste", "amount": "1.5"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"thirst": "gt 0.4"}
- ReduceAffliction {"type": "thirst", "amount": "2.5"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendfabr", "requiredtime": "1", "requiresrecipe": "false", "amount": "1"}
- RequiredItem {"identifier": "20mark", "amount": "1"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "0.8", "requiredmoney": "15", "fabricationlimitmin": "4", "fabricationlimitmax": "12"}

### Питательный батончик от ''NEntertaiment'' — zlak_bat
Источник: ../../HSU Legacy/Items/Misc/Food.xml
Питательный батончик, облитый тонким слоем шоколада, с начинкой из различных синт-злаков от всем известных ''Liricus'', Корпорации Южной Республики, которая производит довольно качественные товары массового спроса по типу одежды, посуды, еды и т.п. Эти батончики очень популярны у офисных работников, так как ими можно быстро и недорого перекусить.

Старые параметры и привязки:
- RequiredItem {"items": "diving", "type": "Picked", "requireempty": "True"}
- StatusEffect {"type": "OnSecondaryUse", "target": "This", "Condition": "99", "setvalue": "True"}
- Conditional {"Condition": "equals 100"}
- StatusEffect {"type": "OnUse", "target": "This", "Condition": "-12.0"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Affliction {"identifier": "he-stuffed", "amount": "0.25"}
- ReduceAffliction {"type": "damage", "amount": "0.5"}
- ReduceAffliction {"type": "burn", "amount": "0.5"}
- Affliction {"identifier": "haste", "amount": "2"}
- StatusEffect {"type": "OnUse", "target": "Character"}
- Conditional {"hunger": "gt 1.0"}
- ReduceAffliction {"type": "hunger", "amount": "2.4"}
- StatusEffect {"type": "OnBroken", "target": "This"}
- Fabricate {"suitablefabricators": "vendfabr", "requiredtime": "1", "requiresrecipe": "false", "amount": "1"}
- RequiredItem {"identifier": "20mark", "amount": "1"}
- Fabricate {"suitablefabricators": "vendingmachinedrinks,vendingmachinefood", "requiredtime": "0.8", "requiredmoney": "20", "fabricationlimitmin": "1", "fabricationlimitmax": "12"}

## Сопряжения в других системах

Рабочие файлы теперь находятся в Characters/ (Jobs.xml, NPCSets.xml, Talents/TalentTrees.xml), исходные пути Legacy сохранены ниже.
- jobs.xml и npc.xml: старые медицинские предметы в наборах ксеногенетика удалены; вернуть с новыми идентификаторами после согласования.
- Characters/Clemantissoldier01/Clemantissoldier01.xml: старый предмет antibloodloss2 из инвентаря исключён.
- TalentTrees.xml: старый талант thiaminemaniac исключён; прочие таланты оставлены.
- Zirnitra: локальные маски заменяют внешние идентичные по SHA-256 маски; условные спрайты ампутаций и киберконечностей сохранены в исходном Legacy ragdoll, отключены в рабочем.

## Намеренно не переносить (хлам и персональные шутки)
- HFSecret1d — Подушка) (Items/Misc/Misc.xml)
- HFSecret2z — Подушка (Items/Misc/Misc.xml)
- magazine1 — Журнал «PlayBoy» (Items/Misc/Misc.xml)
- magazine2 — Журнал «Это ловушка!» (Items/Misc/Misc.xml)
- magazine3 — Журнал «Твоя Вайфу» (Items/Misc/Misc.xml)
- magazine4 — Журнал «Синтетическая Химия» (Items/Misc/Misc.xml)
- magazine6 — Журнал «Баро-Генез» (Items/Misc/Misc.xml)
- monster — Энергетический напиток Зверь (Items/Misc/Misc.xml)
- ShutUpNextTime.png — Украшение комнаты Дэвида (Map/Outposts/OutpostItems.xml)
- fursuit.png и fursuit2.png: не зарегистрированные остатки графики.
- Закомментированные элементы и не подключённый неисправный mukweapon.xml находятся только в Legacy.
- Старые ссылки на отключённые финстуннеры удалены из npc.xml.
- Атлас monster.png сохранён: используется действующими предметами.

## Структура рабочих XML
- Items/Weapons/PulseLaser.xml: 1 определений.
- Items/Decorations/OutpostDecor.xml: 13 определений.
- Items/Equipment/PersonalEffects.xml: 3 определений.
- Items/Ship/Terminals.xml: 2 определений.
- Items/Equipment/Utility.xml: 1 определений.
- Items/Ship/Materials.xml: 1 определений.
- Items/Ship/Containers.xml: 3 определений.
- Items/Ship/Lighting.xml: 1 определений.
- Items/Equipment/Control.xml: 2 определений.
- Items/Consumables/Tobacco.xml: 8 определений.
- Items/Ship/DynamicFins.xml: 20 определений.
- Items/Equipment/Clothing.xml: 6 определений.
- Items/Equipment/Medical.xml: 1 определений.
- Items/Weapons/Gauss.xml: 7 определений.
- Items/Weapons/Sidearms.xml: 2 определений.
- Items/Weapons/Rifles.xml: 4 определений.
- Items/Weapons/Rotary.xml: 3 определений.
- Items/Ship/SoundEmitters.xml: 9 определений.
- Items/Weapons/TurretAmmo.xml: 4 определений.
- Items/Equipment/DivingSuits.xml: 4 определений.
