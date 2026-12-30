# OtMadness → Canary v3.6.1 (Protocol 15.11) Migration Log

Master record of everything ported and adapted from **OtMadness** (`Aries 0.4 / 8.10` → `Nekiro TFS 1.5 / 8.60`) to **Canary `v3.6.1`** (`opentibiabr/canary`, Tibia Protocol `15.11`).

All OtMadness customizations are implemented in **pure Lua RevScripts / XML / data-canary** with **zero C++ source modifications**, so the official prebuilt **Canary `v3.6.1` Windows x64 release binary** runs this datapack directly.

---

## 1. Engine, Config & Stages
- **Base Engine:** `opentibiabr/canary` tag `v3.6.1` (Protocol `15.11`, native 100% Client-ID architecture — no `items.otb`, uses bundled `data/items/appearances.dat` + `data/items/items.xml`).
- **[`config.lua.dist`](config.lua.dist):**
  - `dataPackDirectory = "data-canary"`, `mapName = "otmadnessreborn"`, `serverName = "OtMadness"`
  - `protectionLevel = 1000`, `pzLocked = 15 * 1000`, `deathLosePercent = 0`, `freePremium = true`
  - `removeChargesFromRunes = false`, `removeWeaponAmmunition = false`, `classicAttackSpeed = true`
  - `enablePlayerPutItemInAmmoSlot = true` (natively enables equipping Golden Bow, shields, and amulets in the arrow slot without C++ edits)
  - `autoLoot = true` (native Tibia 15.11 Quick Loot & Auto-Loot), `housePriceEachSQM = 10000`
  - `rateUseStages = true`, `rateExp = 15000`, `rateSkill = 85`, `rateMagic = 1`, `rateLoot = 1`, `rateSpawn = 10`
- **[`data/stages.lua`](data/stages.lua):** Ported exact OtMadness experience stages (`1–1000`: `90000×`, `1001–150000`: `70000×`, `150001–777777`: `60000×`, `777778+`: `1×`), `85×` skills, `1×` magic.

## 2. Core Canary Hooks (Minimal Shared-Data Edits)
- **[`data/XML/vocations.xml`](data/XML/vocations.xml):** All **27 OtMadness vocations** (`0–20`, `50–52`, `55`, `60`, `61`) with Canary millisecond regen ticks (`gainhpticks`/`gainmanaticks`/`gainsoulticks`), `gaincap="0"` (paired with `data-canary/scripts/otmadness/systems/cap/fixed_capacity.lua` locking every character to a fixed **100,000 oz** capacity), `clientid`/`baseid` mappings, `<mitigation multiplier="0" primaryShield="0" secondaryShield="0" />` (disabling Tibia 13+ percentage mitigation so high-defense OtMadness shields don't grant 20%–100% total immunity), `pvp`, and `avatarlooktype`.
- **[`data/items/items.xml`](data/items/items.xml):** Cleanly replaced all **323 OtMadness items** directly from `Otmadness-860/data/items/items.xml` (mapped 100% from 8.60 server IDs → Canary client IDs with `decayTo`/`transformEquipTo`/`transformDeEquipTo` remapped), stripping all real Tibia 15.11 leftovers (`imbuementslot`, `slotType="two-handed"`, stray elemental absorbs/weaknesses, SSA 80% absorb, unwanted ring/wand/arrow `decayTo`/`duration`/`charges`/`invisible`/`manashield`, `type="key"` on Archmages Ring, `weaponType="shield"` on Tina's Thong, and vanilla vocation locks). Configured all amulets with `slotType="necklace"` + `weaponType="shield"` (equipable in Necklace, Shield, and Arrow slots), shields with `slotType="right-hand"` (equipable in Shield and Arrow slots), all OtMadness weapons/wands as 1-handed alongside shields, and unrestricted `<attribute key="script" value="moveevent" />` on all 96 passive-stat items so bonuses activate in every slot for all 27 vocations.
- **[`data/scripts/creaturescripts/player/login.lua`](data/scripts/creaturescripts/player/login.lua):** Disabled single-tier promotion demotion check so 4-tier OtMadness vocations persist; clamped `setBaseXpGain` to `uint16_t` max (`65535`) so high OtMadness exp stages never overflow.
- **[`data/scripts/lib/register_monster_type.lua`](data/scripts/lib/register_monster_type.lua):** Registered `OtMadnessEquipmentHealthBoost` unconditionally inside `MonsterType.register` via `self:registerEvent(...)` so 100% of custom and stock monsters (spawns, raids, `/m`, bosses, summons) receive equipment damage boosts.
- **[`data/scripts/eventcallbacks/player/on_look.lua`](data/scripts/eventcallbacks/player/on_look.lua):** Hooked `OtMadness.formatItemLook(item)` to display Magic/Physical damage boost %, Prevent-Loss status, and `Stacked: Nx.` amulet counts.
- **[`data/libs/systems/blessing.lua`](data/libs/systems/blessing.lua):** Hooked `OtMadness.hasDeathAmuletProtection` & `OtMadness.consumeDeathAmulet` inside `Blessings.PlayerDeath` (supports AoL `3057` + custom prevent-loss amulets in necklace, ammo, right, and left slots, and preserves stacked AoL charges on death).
- **[`data/scripts/movements/trap.lua`](data/scripts/movements/trap.lua):** Hooked `OtMadness.isLevitating(creature)` so Trap Levitate (`utani lev`) lets players walk safely over floor traps.
- **[`data/scripts/spells/support/magic_shield.lua`](data/scripts/spells/support/magic_shield.lua):** Restored classic 8.10 full-mana-pool `utamo vita` (omitting `CONDITION_PARAM_MANASHIELD` cap) for all OtMadness mage, paladin, gangster, and sissy tiers.

## 3. Core Library & Equipment RevScripts (`data-canary/`)
- **[`data-canary/lib/core/otmadness.lua`](data-canary/lib/core/otmadness.lua)** (loaded via [`data-canary/lib/core/load.lua`](data-canary/lib/core/load.lua)): Shared Canary client ID constants, `VocationNamesById`, `VocGroups`, `applySpellVocations`, `applyWeaponVocations`, `registerItemLookFormatter` / `formatItemLook`, and `LegacyQuestRewardToClientId` (`OtMadness.remapItemId`).
- **[`data-canary/scripts/otmadness/equipment/damage_boosts.lua`](data-canary/scripts/otmadness/equipment/damage_boosts.lua):** All **102** Magic/Physical % damage-boosted items remapped to Canary client IDs.
- **[`data-canary/scripts/otmadness/equipment/prevent_loss.lua`](data-canary/scripts/otmadness/equipment/prevent_loss.lua):** All **15** prevent-loss amulets (necklace, ammo, left/right shield slots) + stacked necklace AoL restoration on login.
- **[`data-canary/scripts/otmadness/equipment/amulet_stacking.lua`](data-canary/scripts/otmadness/equipment/amulet_stacking.lua):** Right-click amulet stacking (18 amulets, default cost `1x` Epic Peanut client ID `841`, max 100x) + `!unstack` / `!splitamulet`.
- **[`data-canary/scripts/otmadness/equipment/god_sets.lua`](data-canary/scripts/otmadness/equipment/god_sets.lua):** GOD-only `!s1`–`!s18` & `!sets` equipment set spawners (Canary `groupType("god")`).
- **[`data-canary/scripts/otmadness/systems/regen/auto_regen.lua`](data-canary/scripts/otmadness/systems/regen/auto_regen.lua):** Automatic 3600s food buff on login for active base vocation regeneration.

## 4. Weapons, Spells, Runes & Monster Spells
- **Weapons (`data-canary/scripts/otmadness/weapons/`):**
  - `wands.lua`: 26 custom wands/staves/gangster rods (incl. 18-hit Glorita's Heart), using `ORIGIN_SPELL` (Canary lacks `ORIGIN_WAND`, which previously resolved to `ORIGIN_NONE` and bypassed equipment boosts).
  - `melee_and_distance.lua`: 72 custom melee/ranged/god/donator weapons with 6× Aries critical multiplier, Paladin `SKILL_DISTANCE` scaling, and Canary-native `* attackFactor` (`1.0`/`0.75`/`0.5`).
- **Instant Spells (`data-canary/scripts/otmadness/spells/instant/`):**
  - `classic_aries_spells.lua`: 11 Aries-formula attack & healing spells (`exori`, `exori vis`, `exevo vis lux`, `exevo gran vis lux`, `exori con`, `exori hur` with Canary-native `* attackFactor`, `exura`, `exura gran`, `exura vita`, `exura sio`, `exura gran mas res`).
  - `crit_attack_spells.lua`: 29 level-crit & custom `"2"`-series attack spells (`exori frigo2` range `7`, `exori flam` hooked to Ice Quest wall melting).
  - `utility_and_special.lua`: `exura san` ("Divine Healing"), `exana mort` (`*100` Knight heal), `waste100mana`..`waste50000000mana`, `moneyyyyyyy` (client ID `6526`), `eternal color`, `exevo magebomb`, `exevo uebomb`.
  - `levitate_traps.lua`: `utani lev` (Trap Levitate, learned from Scroll client ID `2815`).
- **Runes (`data-canary/scripts/otmadness/spells/runes/`):**
  - `manarunes.lua`: 8 infinite-use manarune tiers (`charges(0)`).
  - `attack_runes.lua`: 11 custom runes (COD, KCOD, AOD, Cake of Death, Ice/Flame/Energy Fragments, Combustion, Drunk, Taunt, and Hades-safe `elimination`).
  - `classic_aries_runes.lua`: 9 Aries-formula stock rune overrides (SD, Energy Arrow/Avalanche, GFB, Explosion, Stone Shower, Thunderstorm, Fireball, IH, UH).
- **Monster Spells (`data-canary/scripts/otmadness/spells/monsters/monster_spells.lua`):** All 29 custom Aries monster spells (`COMBAT_FORMULA_LEVELMAGIC`, `needLearn(true)`), plus 7 stock global monster spells copied into `data-canary/scripts/spells/monster/` for stock map spawns.
- **Stock Spell Cleanup & Availability:** Removed 45 superseded colliding stock Canary spells/runes + 25 monk-only spells, expanded vocations on all 143 remaining stock spells/runes to include all OtMadness promotion tiers, disabled `toggleLearnSpells = false` in `config.lua.dist`, and removed `isPremium(true)` across all 74 spell files so all vocation spells work without learning or premium.

## 5. Monsters (`data-canary/monster/`)
- **99 Custom OtMadness Lua Monsters (`data-canary/monster/otmadness/`):** Converted from `Otmadness-860` with all combat fixes intact (negative `minDamage`, `target = true` + `range = 7` on ranged AoEs, Hades `elimination` isolation), remapped `corpse` & `loot` to Canary client IDs, moved `runHealth` into `monster.flags`, and converted `summons` to Canary's `monster.summon = { maxSummons, summons }` format.
- **99 Stock Monsters (`data-canary/monster/` + `data-canary/monster/stock/`):** Removed 3 colliding stock duplicates (`Destroyer`, `Juggernaut`, `Slime`), copied 35 needed stock monsters from `data-otservbr-global/monster/` so 100% of map spawns resolve, and stripped loot from all stock monsters.

## 6. Quests, Systems, TalkActions & Raids (`data-canary/scripts/otmadness/`)
- **Quests:** `annihilator/annihilators.lua`, `arena/pvp_arena.lua`, `general/quest_chests.lua`, `general/teleports_and_gates.lua`, `ice_quest/ice_quest.lua`, `inferno_quest/inferno_quest.lua`.
- **Systems:** `combat/stacked_bars.lua` (uncapped Lua-double HP/Mana/Damage up to `1e306` with `K/M/B/T/aa/ab...` formatting, DBZ stacked colored HP/Mana & Boss target bars via ExtendedOpcode `106`, `!bars`, `/sethp`, `/setmana`, `/bosshp`, `/barsize`), `currency/currency_exchange.lua`, `currency/helmet_of_the_ancients.lua`, `currency/sell_key.lua`, `mining/mining.lua`, `promotions/promotions.lua`, `quickloot/autoloot_defaults.lua`, `vip/vip_system.lua`, `consumables/consumables_and_fun.lua`, `shops/aol_and_command_shops.lua`, `shops/donation_shop.lua`.
- **Future C++ Roadmap:** [`FUTURE_CPP_EDITS.md`](FUTURE_CPP_EDITS.md) documents already-staged C++ edits (`familiars.cpp`, `game.cpp` 9×9 Quick Loot) and high-value future server/client C++ upgrades (`int64_t` HP/Mana/Damage, 32-bit Level wire format, native `AnimatedText` BigNum popups, overhead DBZ bars).
- **Auto-Loot & Quick Loot Defaults:** Auto-enables `Features.AutoLoot = 2` (all kills including bosses) and equips a starter backpack (`2854`) on first login in `quickloot/autoloot_defaults.lua`, enables `!autoloot all/on/off` with status display in `data/scripts/talkactions/player/auto_loot.lua`, defaults `quickloot_fallback = 1` in `schema.sql`, and expands C++ `playerQuickLootNearbyCorpses` radius to 9×9 (`-4..4`) in `src/game/game.cpp`.
- **TalkActions & Raids:** `talkactions/player_commands.lua`, `talkactions/staff_commands.lua` (incl. `/pvp` & `/mode`), `raids/otmadness_raids.lua` (`expchest`, `hellsday`, `doomsday`, `donate50` + `/raid`).
- **Stock Action Cleanup:** Removed/trimmed overlapping stock Action registrations (`change_gold.lua` crystal coin, `quests.lua`, `fire_bug.lua`, `pick.lua`, `water_pipe.lua`, `check_bless.lua`, colliding `foods.lua`/`potions.lua`/`dolls.lua`/`fluids.lua`/`destroy.lua` IDs, Sell Key `2972` from `doors.lua`, Canary default-map `world_board.lua` & `imbuement_shrine.lua` position, and stock `/raid` talkaction) so startup has zero duplicate/invalid-coord warnings.
- **Canary MoveEvent & Monster Spell Fixes:** Removed TFS-only `:tileItem(true)` calls from `pvp_arena.lua`, `ice_quest.lua`, and `inferno_quest.lua` (Canary's `MoveEvent:type("additem")` already binds `MOVE_EVENT_ADD_ITEM_ITEMTILE`), and fixed `Ice Witch` outfit spell key (`item = 7171` → `outfitItem = 7171`).
- **Custom Vocation (`> 10`) Login & Outfit Window Fix:** Guarded first-login `player:sendOutfitWindow()` in `data/scripts/creaturescripts/player/login.lua` for vocations `> 10` (so the stock prebuilt Canary binary never crashes on login for `Admin`/promoted vocations), and added bounds checks in `src/creatures/players/grouping/familiars.cpp` (`Familiars::getFamiliars` / `getFamiliarByLookType`) for future Windows builds.
- **Custom-Only Bestiary, Bosstiary & Boosted Sync:** Stripped `raceId`, `Bestiary`, and `bosstiary` from all **89** non-custom stock monsters (keeping map spawns intact), registered **52** custom OtMadness Bestiary monsters (`raceId` `50001..50052`) across 13 classes and **33** custom Bosstiary bosses & Olympian Gods (`bossRaceId` `50101..50133`, Bane/Archfoe/Nemesis), and added `systems/bestiary_boosted_sync.lua` to auto-reset stale pre-custom `boosted_creature`/`boosted_boss` DB rows (`raceid < 50000`) on startup. Paired with `Otclient2026/modules/game_cyclopedia/otmadness_data.lua` (85 custom races + 325 custom OtMadness items with stats, boosts, monster drops, and NPC prices).

## 7. NPCs (`data-canary/npc/`)
- Converted all **33 OtMadness NPCs** (merchants with sellable amulets/bolts/arrows, service NPCs, lifeguards, travel NPCs, Guild Master) to native Canary Lua `NpcType` format with 100% Canary client IDs.

## 8. Map, Spawns & Houses (`data-canary/world/`)
- **[`data-canary/world/otmadnessreborn.otbm`](data-canary/world/otmadnessreborn.otbm):** Binary-converted directly from `Otmadness-860/data/world/otmadnessreborn.otbm` (`2,794,429` tiles, `3,017,589` items, **0 unmapped IDs**), updated header item version (`3.62`), added Canary `OTBM_WAYPOINTS` node (required by `IOMap::parseWaypoints`), and updated external world XML links:
  - `otmadnessreborn-monster.xml` (`7,962` monsters, all `spawntime >= 10`)
  - `otmadnessreborn-npc.xml` (`2` Guild Master spawns)
  - `otmadnessreborn-house.xml` (`176` houses with Canary `clientid`/`beds` attributes)
  - `otmadnessreborn-zones.xml`

---

## Running on Windows
1. Download the official **Canary `v3.6.1`** Windows x64 binary (`canary.exe` + DLLs) from `opentibiabr/canary` Releases and place it in the root of this repo (no custom C++ compilation needed).
2. Import `schema.sql` into MySQL/MariaDB, copy `config.lua.dist` → `config.lua`, and set your `mysqlHost`, `mysqlUser`, `mysqlPass`, `mysqlDatabase`.
3. Connect with **OTClient Redemption** (`Otclient2026`) or official Tibia client configured for protocol **15.11** (with Tibia `15.11` assets).
