-- OtMadness Real-Tibia Style Damage Mitigation System (Pure Lua RevScriptSys)
-- Replaces legacy Aries flat `absorbpercentall` (which reached 90-100%+ immunity) with an
-- asymptotic diminishing-returns Mitigation Rating curve:
--     Reduction% = min(MAX_PERCENT, (TotalRating / (TotalRating + SCALE_K)) * 100)
-- Features:
--   * Vocation Mitigation (Knights highest, Paladins medium, Sorc/Druid/Gangster low glass-cannon)
--   * Promotion tier scaling + overflow-safe Shielding skill & Shield item bonuses
--   * Fight Mode tactics (Full Attack 0.85x, Balanced 1.0x, Full Defense 1.20x on vocation rating)
--   * Gear Mitigation Rating (converted from 33 OtMadness helmets & amulets, ready for Tier 0-10 upgrades)
--   * Item Look tooltip (`Mitigation rating +XX.`) + `!mitigation` / `!mit` player command + `/mitk` GOD tuning

OtMadness = OtMadness or {}
OtMadness.Mitigation = OtMadness.Mitigation or {}

local MIT = OtMadness.Mitigation

local function readConfigNumber(key, fallback, minVal, maxVal)
	local f = io.open("config.lua", "r")
	if not f then
		return fallback
	end
	local content = f:read("*a")
	f:close()
	if not content then
		return fallback
	end
	for line in content:gmatch("[^\r\n]+") do
		local stripped = line:gsub("%-%-.*$", "")
		local raw = stripped:match("^%s*" .. key .. "%s*=%s*(.-)%s*$")
		if raw and raw ~= "" then
			raw = raw:gsub('^["\']', ""):gsub('["\']$', "")
			local val = tonumber(raw)
			if val then
				if minVal and val < minVal then val = minVal end
				if maxVal and val > maxVal then val = maxVal end
				return val
			end
		end
	end
	return fallback
end

MIT.Config = {
	OPCODE = 106,
	SCALE_K = readConfigNumber("mitigationScaleK", 150, 10, 100000),
	MAX_PERCENT = readConfigNumber("mitigationMaxPercent", 85, 10, 95),
	TIER_BONUS_PER_LEVEL = 0.10, -- +10% item mitigation rating per Forge Tier (Tier 10 = 2.0x)
	SHIELD_SKILL_HALF_POINT = 120,
	MULTIPLY_AMULET_STACK = false, -- Keep stacked amulets at 1x rating to prevent infinite mitigation stacking
}

-- Vocation mitigation profiles:
--   base: flat vocation mitigation rating
--   skillMax: max bonus rating from Shielding skill (asymptotic: skill / (skill + 120))
--   shieldMax: max bonus rating from wearing a shield (log-scaled so high-def custom shields never overflow)
local VOCATION_PROFILES = {
	-- None
	[0]  = { base = 2,  skillMax = 4,  shieldMax = 4 },

	-- Sorcerer line (low glass-cannon mage mitigation)
	[1]  = { base = 5,  skillMax = 6,  shieldMax = 6 },  -- Sorcerer
	[5]  = { base = 7,  skillMax = 7,  shieldMax = 7 },  -- Master Sorcerer
	[9]  = { base = 9,  skillMax = 8,  shieldMax = 8 },  -- Wizard
	[13] = { base = 11, skillMax = 9,  shieldMax = 9 },  -- Magus
	[17] = { base = 13, skillMax = 10, shieldMax = 10 }, -- Necromancer

	-- Druid line (low mage mitigation)
	[2]  = { base = 5,  skillMax = 6,  shieldMax = 6 },  -- Druid
	[6]  = { base = 7,  skillMax = 7,  shieldMax = 7 },  -- Elder Druid
	[10] = { base = 9,  skillMax = 8,  shieldMax = 8 },  -- Cleric
	[14] = { base = 11, skillMax = 9,  shieldMax = 9 },  -- Priest
	[18] = { base = 13, skillMax = 10, shieldMax = 10 }, -- Shaman

	-- Paladin line (medium mitigation)
	[3]  = { base = 12, skillMax = 14, shieldMax = 12 }, -- Paladin
	[7]  = { base = 15, skillMax = 16, shieldMax = 14 }, -- Royal Paladin
	[11] = { base = 18, skillMax = 18, shieldMax = 16 }, -- Archer
	[15] = { base = 21, skillMax = 20, shieldMax = 18 }, -- Sharp Shooter
	[19] = { base = 24, skillMax = 22, shieldMax = 20 }, -- Mercenary

	-- Knight line (highest frontline tank mitigation)
	[4]  = { base = 22, skillMax = 26, shieldMax = 22 }, -- Knight
	[8]  = { base = 27, skillMax = 30, shieldMax = 26 }, -- Elite Knight
	[12] = { base = 32, skillMax = 34, shieldMax = 30 }, -- Weapon Master
	[16] = { base = 37, skillMax = 38, shieldMax = 34 }, -- Barbarian
	[20] = { base = 42, skillMax = 42, shieldMax = 38 }, -- Ninja

	-- Special / VIP / Staff vocations
	[50] = { base = 4,  skillMax = 5,  shieldMax = 5 },  -- Gangster (low mitigation: high-DPS glass cannon)
	[61] = { base = 4,  skillMax = 5,  shieldMax = 5 },  -- Gangsta (low mitigation: high-DPS glass cannon)
	[51] = { base = 6,  skillMax = 6,  shieldMax = 6 },  -- Sissy
	[52] = { base = 5,  skillMax = 6,  shieldMax = 6 },  -- Voc That No Longer Exists
	[55] = { base = 30, skillMax = 30, shieldMax = 25 }, -- Admin
	[60] = { base = 18, skillMax = 18, shieldMax = 15 }, -- Demi-God
}

local DEFAULT_VOCATION_PROFILE = { base = 5, skillMax = 6, shieldMax = 6 }

-- OtMadness Gear Mitigation Ratings (replaces legacy absorbpercentall on custom helmets & amulets)
-- Fun/GM items (Blunt 141, slirpas earmuffs 7459) and consumable might ring (3048) remain untouched in items.xml.
OtMadness.EquipmentMitigation = {
	-- Amulets (15 items)
	[3024]  = 5,   -- kings amulet (was 2%)
	[3085]  = 10,  -- dragon slayers amulet (was 5%)
	[3013]  = 16,  -- bling bling amulet (was 10%)
	[3014]  = 22,  -- gladiators amulet (was 12%)
	[3081]  = 28,  -- demon slayers amulet (was 15%)
	[816]   = 35,  -- lightning lords amulet (was 20%)
	[814]   = 42,  -- assassins amulet (was 25%)
	[815]   = 50,  -- ice kings amulet (was 30%)
	[817]   = 58,  -- inferno amulet (was 35%)
	[3016]  = 62,  -- Tina's Ruby Necklace (was 37%)
	[3019]  = 62,  -- Legendary Chain-Link Necklace of ZOMGNAOWAI (was 37%)
	[3055]  = 68,  -- dont fuck with this amulet (was 40%)
	[3082]  = 68,  -- archmages amulet (was 40%)
	[11468] = 68,  -- The Great Mootoo's Medal Of Honor (was 40%)
	[3080]  = 75,  -- broken amulet (was 42%)

	-- Helmets (18 items)
	[3369]  = 8,   -- mad helmet (was 5%)
	[3385]  = 14,  -- kings helmet (was 10%)
	[3400]  = 22,  -- dragon slayers helmet (was 15%)
	[3365]  = 30,  -- bling bling helmet (was 20%)
	[3391]  = 42,  -- gladiators helmet (was 30%)
	[3387]  = 55,  -- demon slayers helmet (was 40%)
	[828]   = 70,  -- lightning lords helmet (was 50%)
	[830]   = 85,  -- assassins helmet (was 60%)
	[829]   = 100, -- ice kings helmet (was 70%)
	[3229]  = 100, -- Epic Full Plate-Helm of the Ancients (was 70%)
	[894]   = 115, -- Rapehat of the Jesker (was 77%)
	[3390]  = 125, -- inferno helmet (was 80%)
	[3408]  = 135, -- SleepLess DeathGaze (was 83%)
	[3230]  = 155, -- Complete Epic Full Plate-Helm of the Ancients (was 90%)
	[3368]  = 155, -- helmet of prophecy (was 90%)
	[3384]  = 155, -- Xen-Helmet (was 90%)
	[3574]  = 155, -- Archmages Helmet (was 90%)
	[8864]  = 185, -- apollos helmet (was 99%)
}

local EQUIP_SLOTS = {
	CONST_SLOT_HEAD, CONST_SLOT_NECKLACE, CONST_SLOT_BACKPACK,
	CONST_SLOT_ARMOR, CONST_SLOT_RIGHT, CONST_SLOT_LEFT,
	CONST_SLOT_LEGS, CONST_SLOT_FEET, CONST_SLOT_RING, CONST_SLOT_AMMO,
}

-- Matches real Tibia Creature::mitigateDamage exclusions
local BYPASS_COMBAT_TYPES = {
	[COMBAT_NONE] = true,
	[COMBAT_HEALING] = true,
	[COMBAT_LIFEDRAIN] = true,
	[COMBAT_MANADRAIN] = true,
	[COMBAT_AGONYDAMAGE] = true,
}

local function getFightModeFactor(player)
	local mode = player.getFightMode and player:getFightMode() or FIGHTMODE_BALANCED
	if mode == FIGHTMODE_ATTACK then
		return 0.85, "Offensive"
	elseif mode == FIGHTMODE_DEFENSE then
		return 1.20, "Defensive"
	end
	return 1.00, "Balanced"
end

local function getEquippedShieldDefense(player)
	local bestDef = 0
	local slots = { CONST_SLOT_RIGHT, CONST_SLOT_LEFT }
	for i = 1, 2 do
		local item = player:getSlotItem(slots[i])
		if item then
			local it = ItemType(item:getId())
			if it and it:getWeaponType() == WEAPON_SHIELD then
				local def = it:getDefense() or 0
				if def > bestDef then
					bestDef = def
				end
			end
		end
	end
	return bestDef
end

function MIT.getItemRating(item)
	if not item then
		return 0
	end
	local base = OtMadness.EquipmentMitigation[item:getId()]
	if not base or base <= 0 then
		return 0
	end
	local tier = item.getTier and (item:getTier() or 0) or 0
	local rating = base * (1 + tier * MIT.Config.TIER_BONUS_PER_LEVEL)
	if MIT.Config.MULTIPLY_AMULET_STACK and OtMadness.getAmuletStack then
		rating = rating * OtMadness.getAmuletStack(item)
	end
	return rating
end

function MIT.getVocationRating(player)
	local voc = player:getVocation()
	local vocId = voc and voc:getId() or 0
	local profile = VOCATION_PROFILES[vocId] or DEFAULT_VOCATION_PROFILE

	local shieldSkill = math.max(0, player:getEffectiveSkillLevel(SKILL_SHIELD) or 0)
	local skillBonus = profile.skillMax * (shieldSkill / (shieldSkill + MIT.Config.SHIELD_SKILL_HALF_POINT))

	local shieldDef = getEquippedShieldDefense(player)
	local shieldBonus = 0
	if shieldDef > 0 then
		-- Log-scaled so high-defense custom shields (e.g. 100..2,000,000) scale smoothly and never overflow
		local norm = math.min(1, math.log10(1 + shieldDef) / 3)
		shieldBonus = profile.shieldMax * norm
	end

	local fightFactor, modeName = getFightModeFactor(player)
	local vocRating = (profile.base + skillBonus + shieldBonus) * fightFactor
	return vocRating, modeName, skillBonus, shieldBonus
end

function MIT.getGearRating(player)
	local total = 0
	for i = 1, #EQUIP_SLOTS do
		local item = player:getSlotItem(EQUIP_SLOTS[i])
		if item then
			total = total + MIT.getItemRating(item)
		end
	end
	return total
end

function MIT.ratingToPercent(totalRating)
	if not totalRating or totalRating <= 0 then
		return 0
	end
	local k = math.max(1, MIT.Config.SCALE_K)
	local pct = (totalRating / (totalRating + k)) * 100
	if pct > MIT.Config.MAX_PERCENT then
		pct = MIT.Config.MAX_PERCENT
	end
	return pct
end

function MIT.getPlayerMitigation(player)
	if not player or not player:isPlayer() then
		return 0, 0, 0, 0, "Balanced"
	end
	local vocRating, modeName = MIT.getVocationRating(player)
	local gearRating = MIT.getGearRating(player)
	local totalRating = vocRating + gearRating
	local pct = MIT.ratingToPercent(totalRating)
	return pct, totalRating, vocRating, gearRating, modeName
end

-- Apply mitigation to incoming player damage (preserves sign; skips healing/drains/agony).
function MIT.apply(creature, attacker, damage, combatType, origin)
	if not creature or not creature:isPlayer() or damage == 0 then
		return damage
	end
	if BYPASS_COMBAT_TYPES[combatType] then
		return damage
	end

	local pct = MIT.getPlayerMitigation(creature)
	if pct <= 0 then
		return damage
	end

	local sign = damage < 0 and -1 or 1
	local mag = math.abs(damage) * (1 - (pct / 100))
	-- Always allow at least 1 damage through so hits never round down to 0 immunity
	if mag < 1 then
		mag = 1
	end
	return sign * mag
end

local lastMitPayload = {} -- [pid] = last JSON string sent (0 packets when idle)

function MIT.sendPlayerState(player, force)
	if not player or player:isRemoved() or not player:isUsingOtClient() then
		return
	end
	local pid = player:getId()
	local pct, totalRating, vocRating, gearRating, modeName = MIT.getPlayerMitigation(player)
	local encoded = string.format(
		'{"t":"mit","pct":%.2f,"tot":%.1f,"voc":%.1f,"gear":%.1f,"mode":"%s","k":%d,"cap":%d}',
		pct, totalRating, vocRating, gearRating, modeName, MIT.Config.SCALE_K, MIT.Config.MAX_PERCENT
	)
	if not force and lastMitPayload[pid] == encoded then
		return
	end
	lastMitPayload[pid] = encoded
	player:sendExtendedOpcode(MIT.Config.OPCODE, encoded)
end

local mitLoginEv = CreatureEvent("OtMadnessMitigationLogin")
function mitLoginEv.onLogin(player)
	local pid = player:getId()
	lastMitPayload[pid] = nil
	addEvent(function(id)
		local p = Player(id)
		if p then
			MIT.sendPlayerState(p, true)
		end
	end, 250, pid)
	return true
end
mitLoginEv:register()

local mitLogoutEv = CreatureEvent("OtMadnessMitigationLogout")
function mitLogoutEv.onLogout(player)
	lastMitPayload[player:getId()] = nil
	return true
end
mitLogoutEv:register()

-- Lightweight dirty-checked sync (updates Skills window automatically on gear/stance/skill changes; 0 packets when unchanged)
local mitSyncEv = GlobalEvent("OtMadnessMitigationSync")
function mitSyncEv.onThink(interval)
	local players = Game.getPlayers()
	for i = 1, #players do
		local p = players[i]
		if p:isUsingOtClient() then
			MIT.sendPlayerState(p)
		end
	end
	return true
end
mitSyncEv:interval(1000)
mitSyncEv:register()

-- Show Mitigation Rating on Look for all converted equipment
if OtMadness.registerItemLookFormatter then
	OtMadness.registerItemLookFormatter("mitigation", function(item)
		local base = OtMadness.EquipmentMitigation[item:getId()]
		if not base or base <= 0 then
			return nil
		end
		local tier = item.getTier and (item:getTier() or 0) or 0
		local rating = MIT.getItemRating(item)
		if tier > 0 then
			return string.format("Mitigation rating +%.1f (base +%d, Tier %d).", rating, base, tier)
		end
		return string.format("Mitigation rating +%d.", base)
	end)
end

-- Player command: !mitigation / !mit
local mitCmd = TalkAction("!mitigation", "!mit")
function mitCmd.onSay(player, words, param)
	local pct, totalRating, vocRating, gearRating, modeName = MIT.getPlayerMitigation(player)
	local ehpMult = pct < 100 and (100 / (100 - pct)) or 999
	player:sendTextMessage(MESSAGE_STATUS, string.format(
		"[Mitigation] Reduction: %.2f%% (Effective HP: %.2fx) | Total Rating: %.1f (Vocation [%s]: %.1f + Gear: %.1f) | Scale K: %d | Cap: %d%%",
		pct, ehpMult, totalRating, modeName, vocRating, gearRating, MIT.Config.SCALE_K, MIT.Config.MAX_PERCENT
	))
	MIT.sendPlayerState(player, true)
	return true
end
mitCmd:groupType("normal")
mitCmd:register()

-- GOD command: /mitk <scaleK> [maxPercent]
local mitKCmd = TalkAction("/mitk")
function mitKCmd.onSay(player, words, param)
	local trimmed = param:trim()
	if trimmed == "" then
		player:sendTextMessage(MESSAGE_STATUS, string.format(
			"[Mitigation] Current Scale K: %d, Cap: %d%%. Usage: /mitk <scaleK> [maxPercent] (edit mitigationScaleK / mitigationMaxPercent in config.lua to persist)",
			MIT.Config.SCALE_K, MIT.Config.MAX_PERCENT
		))
		return true
	end
	local parts = trimmed:split(" ")
	local newK = tonumber(parts[1])
	if not newK or newK < 10 or newK > 100000 then
		player:sendCancelMessage("Invalid Scale K (range: 10..100000). Example: /mitk 150")
		return true
	end
	MIT.Config.SCALE_K = newK
	if parts[2] then
		local newCap = tonumber(parts[2])
		if newCap and newCap >= 10 and newCap <= 95 then
			MIT.Config.MAX_PERCENT = newCap
		end
	end
	for _, p in ipairs(Game.getPlayers()) do
		MIT.sendPlayerState(p, true)
	end
	player:sendTextMessage(MESSAGE_STATUS, string.format(
		"[Mitigation] Updated live Scale K to %d and Cap to %d%%.",
		MIT.Config.SCALE_K, MIT.Config.MAX_PERCENT
	))
	return true
end
mitKCmd:separator(" ")
mitKCmd:groupType("god")
mitKCmd:register()
