# Campaign and faction handoff / Survi

These definitions are intentionally NOT registered by HSU. Map and faction generation now belongs to Survi's campaign mod.

- ../Factions.xml: Noble Fleet, Dunar and separatist override; includes icons and faction hire references.
- ../Outposts/GenerationParameters.xml: custom outpost generation, faction NPC spawn rules.
- ../Outposts/Modules/HFModule.sub: original outpost module.
- FactionNPCSets.xml: noblecoalitionoutpost and klemantisoutpost, NPC definitions and equipment.
- OutpostConversations.xml: ten outpost-specific conversation trees.
- FactionRussian.xml: faction descriptions, vanilla names/description overrides and faction NPC titles.

Assets: ../../Assets/Images/factions.png contains the original faction icon atlas and portraits. ../../Assets/Map/Outposts/ contains Blueprints.png, hfg.png, HolyAssets.png, HolySigns.png and HolySigns.xcf; the atlas source rectangles are in ../../Items/Decorations/OutpostDecor.xml. Keep source paths when copying or update %ModDir% references.

HSU still registers OutpostDecor.xml because its decoration IDs are actively used by Vorozheya, Zarmazd and other player submarines. Survi can place these props from HSU or reuse the graphics; avoid registering duplicate IDs in both mods. HSU keeps player jobs, talents and non-outpost crew dialogue, and the separate drekavac NPC set plus Zirnitraspawn/spawnhamd events for spawning crew drones. Those are not faction or map-generation systems. Original campaign assets remain available; no submarine was modified.
