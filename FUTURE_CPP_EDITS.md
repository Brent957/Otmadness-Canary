# OtMadness Canary — Future C++ Edits Roadmap

Right now, **Otmadness-Canary** runs on the **official prebuilt Canary `v3.6.1` Windows x64 binary (`canary.exe`)** with all custom systems implemented in pure Lua/XML + OTClient modules.

This document tracks **worthwhile C++ improvements** for whenever you decide to switch to a custom-compiled `canary.exe` (and matching `otclient.exe` where protocol changes apply).

---

## 1. Already Staged in This Repo's C++ Source
These edits are **already committed** in `src/` and will activate automatically the first time you compile a custom `canary.exe`:

| # | Feature | File & Symbol | Notes |
|---|---|---|---|
| 1 | **Custom Vocation (`> 10`) Familiar Bounds Check** | `src/creatures/players/grouping/familiars.cpp` (`Familiars::getFamiliars`, `getFamiliarByLookType`) | Prevents out-of-bounds crash on fixed `familiars[11]` array when vocations `> 10` (e.g. `Admin` voc `55`, `Gangster` voc `50`, Tier 3–4 promotions) open the Outfit/Familiar window. Currently worked around in `data/scripts/creaturescripts/player/login.lua`. |
| 2 | **9×9 Quick Loot Nearby Corpses Radius** | `src/game/game.cpp` (`Game::playerQuickLootNearbyCorpses`, lines ~6530–6531) | Expands native Quick Loot click radius from `3×3` (`-1..1`) to `9×9` (`-4..4`) around the player. |

---

## 2. High-Value Future C++ Edits (Server Only — Keeps Stock Protocol)

### A. Native `int64_t` Health, Mana, and `CombatDamage` (Up to `9.22 Quintillion`)
- **Problem:** Stock Canary uses `int32_t` for `Creature::health`, `Creature::healthMax`, `CombatDamage::primary.value`, `CombatDamage::secondary.value` (`max 2,147,483,647`), and `uint32_t` for `mana` / `manaMax` (`max 4,294,967,295`). Currently bypassed in Lua via `data-canary/scripts/otmadness/systems/combat/stacked_bars.lua`.
- **Files to edit:**
  - `src/creatures/creature.hpp` / `creature.cpp`: Change `health`, `healthMax`, `mana`, `manaMax`, `manaShield`, `changeHealth`, `changeMana`, `drainHealth`, `drainMana`, `gainHealth` to `int64_t`.
  - `src/creatures/combat/combat.hpp` / `combat.cpp`: Change `CombatDamage` primary/secondary `value` and `ValueCallback::getMinMaxValues` to `int64_t`.
  - `src/game/game.cpp`: Update `Game::combatChangeHealth` / `combatChangeMana` and `std::abs` clamping to `int64_t`.
  - `src/io/iologindata.cpp` & `schema.sql`: Change `players.health`, `healthmax`, `mana`, `manamax` columns from `INT` to `BIGINT` (`int64_t`).
- **Benefit:** Eliminates all Lua virtual-pool sync overhead; spell costs, `utamo vita`, monster damage, and native regen all scale cleanly to **`9.22 × 10^18` (`9.22ab`)** natively!
- **Client compatibility:** Clamp `ProtocolGame::AddPlayerStats` to `uint32_t` for vanilla clients, or pair with **Section 3A** below for native 64-bit OTClient stats.

### B. Native `items.xml` `increaseMagicPercent` & `increasePhysicalPercent`
- **Problem:** Canary doesn't have Aries 0.4's `increasemagicpercent` / `increasephysicalpercent` XML attributes, so `data-canary/scripts/otmadness/equipment/damage_boosts.lua` maintains a 102-item Lua lookup table + `onHealthChange` hook on every creature.
- **Files to edit:**
  - `src/items/items_definitions.hpp`, `src/items/functions/item/item_parse.hpp` / `.cpp`: Parse `increasemagicpercent` and `increasephysicalpercent` into `Abilities`.
  - `src/creatures/combat/combat.cpp` / `src/creatures/creature.cpp`: Apply summed equipment percentages directly in `Combat::CombatHealthFunc` (and show automatically in `Item::getDescription`!).
- **Benefit:** Zero Lua `onHealthChange` overhead per hit, automatic item look tooltips, and easy XML-only item balancing.

### C. Native `Player::queryAdd` Custom Slot Rules (Shields & Amulets Anywhere)
- **Problem:** Currently, amulets use `slotType="necklace"` + `weaponType="shield"` in `items.xml` so Canary's `Player::queryAdd` allows them in Necklace, Shield (`CONST_SLOT_RIGHT`), and Arrow (`CONST_SLOT_AMMO`) slots.
- **Files to edit:**
  - `src/creatures/players/player.cpp` (`Player::queryAdd`, lines ~4438–4635)
- **Benefit:** Cleanly allow `SLOTP_NECKLACE` items in `CONST_SLOT_RIGHT` without needing the `weaponType="shield"` XML tag, and allow dual-shield / custom slot rules cleanly via `config.lua`.

### D. Native `Combat` Mitigation Config Toggle
- **Problem:** Canary's Tibia 13+ `PlayerWheel::calculateMitigation()` turns OtMadness high-defense shields (`defense 999..2,000,000`) into 20%–100% total damage immunity. Currently disabled cleanly via `<mitigation multiplier="0" primaryShield="0" secondaryShield="0" />` in `data/XML/vocations.xml`.
- **Files to edit:**
  - `src/creatures/players/components/wheel/player_wheel.cpp` (`calculateMitigation`) & `src/creatures/creature.cpp` (`mitigateDamage`)
- **Benefit:** Optional config flag (`disablePlayerMitigation = true`) or hard cap (e.g. `std::min(mitigation, 25.0f)`) if you ever want classic mitigation re-enabled with a sane ceiling.

### E. Native Attack Speed Cap Removal & Classic 8.10 `utamo vita`
- **Problem:** Very fast OtMadness vocations (`attackspeed="50"` on Gangster/Demi-God/Gangsta) can hit Canary's `EVENT_CREATURE_THINK_INTERVAL` (`1000ms` / `200ms` scheduler granularity).
- **Files to edit:**
  - `src/creatures/players/player.cpp` (`Player::doAttacking`, `getAttackSpeed`)
  - `src/creatures/combat/condition.cpp` (native unlimited mana shield flag)
- **Benefit:** True 50ms–100ms Aries fast-attack feel without tick-quantization jitter.

---

## 3. High-Value Future C++ Edits (Server + `Otclient2026` Protocol Lockstep)
These require compiling **both** `canary.exe` and `otclient.exe` together:

### A. Native 64-Bit HP / Mana & 32-Bit Level Protocol (`15.11` OTCR Feature)
- **Problem:** Protocol `15.11` sends `level` as `uint16_t` (wraps visually at **`65,535`** even though OtMadness goes to level **`777,777`**!) and `health`/`mana` as `uint32_t` (`4.29B` max).
- **Files to edit:**
  - **Canary:** `src/server/network/protocol/protocolgame.cpp` (`AddPlayerStats`: send `uint64_t` health/maxHealth/mana/maxMana and `uint32_t` level when `player->isUsingOtClient()`).
  - **OTClient:** `src/client/protocolgameparse.cpp` (`parsePlayerStats`: read `getU64()` for HP/Mana and `getU32()` for level behind custom `Otc::GameOtMadness64BitStats` feature flag).
- **Benefit:** Level `777,777` displays accurately in the Skills/VIP/Look windows, and native HP/Mana bars sync at 60 FPS with zero ExtendedOpcode traffic!

### B. Native Formatted BigNum Damage Text Packet (`1000aa` / `1000ab`)
- **Problem:** Standard Tibia combat messages & `Game::addAnimatedText` transmit integers (`int32_t`), so Lua currently sends custom formatted damage popups via ExtendedOpcode `106` (`StaticText`).
- **Files to edit:**
  - **Canary:** `src/game/game.cpp` (`combatChangeHealth`) — format damage `>= 100,000` with `K/M/B/T/aa/ab` suffixes and send via a dedicated animated-text packet (or custom opcode) so true rising `AnimatedText` floats smoothly on every hit.
  - **OTClient:** `src/client/luafunctions.cpp` — expose `AnimatedText.create()`, `setText`, and `setColor` to Lua (only `StaticText.create()` is currently bound!) so even pure-Lua scripts can spawn smooth rising colored damage numbers!
- **Benefit:** Crisp rising floating damage numbers (`-42.5aa`, `-1.8ab`) with zero text overlap on rapid multi-hit weapons (`godmelee`, `distance`, `Glorita's Heart`).

### C. Native Multi-Bar Creature Health Bar Renderer (In-World Overhead Bars)
- **Problem:** Overhead health bars drawn above monsters/players on the game map currently show a single `0..100%` green/yellow/red bar based on `uint8_t healthPercent`.
- **Files to edit:**
  - **OTClient:** `src/client/creature.cpp` (`Creature::drawInformation`) — read optional `barColor` / `nextBarColor` / `barCount` properties (set from Lua via ExtendedOpcode `106`) to render **DBZ stacked colored overhead bars** directly above bosses and players on the map canvas too (not just the HUD panel!).
- **Benefit:** Instant visual DBZ boss-bar feedback right above every monster's head on the map.

---

## 4. Recommended Order When You Build Custom C++ Later
1. **First compile (zero client changes):** Activate already-staged `familiars.cpp` + `game.cpp` (9×9 Quick Loot) + add **2A** (`int64_t` HP/Mana/Damage) and **2B** (native `items.xml` damage boost attributes).
2. **Second compile (paired with `Otclient2026`):** Add **3A** (`uint32_t` level + `uint64_t` HP/Mana wire format), **3B** (`AnimatedText.create()` binding for smooth rising `aa/ab` damage popups), and **3C** (DBZ overhead map bars).
