-- OtMadness Custom Equipment Damage Boosts (Canary RevScriptSys)
-- Replaces Aries 0.4 items.xml attributes: increasemagicpercent & increasephysicalpercent
OtMadness = OtMadness or {}
OtMadness.EquipmentDamageBoosts = {
	[2857] = { magic = 70, physical = 0 }, -- SleepLess Sand Bag (8.60:1991)
	[2860] = { magic = 55, physical = 0 }, -- Tina's Purse (8.60:1994)
	[2861] = { magic = 80, physical = 0 }, -- archmages bag (8.60:1995)
	[2862] = { magic = 80, physical = 0 }, -- Xen-Bag (8.60:1996)
	[2869] = { magic = 50, physical = 0 }, -- ice kings bag (8.60:2002)
	[2870] = { magic = 30, physical = 0 }, -- gladiators bag (8.60:2003)
	[2871] = { magic = 25, physical = 0 }, -- bling bling bag (8.60:2004)
	[2885] = { magic = 0, physical = 75 }, -- The Drunken LongSword (8.60:2015)
	[2894] = { magic = 0, physical = 75 }, -- Beer shank (8.60:2024)
	[3012] = { magic = 10, physical = 0 }, -- mad amulet (8.60:2129)
	[3013] = { magic = 20, physical = 0 }, -- bling bling amulet (8.60:2130)
	[3014] = { magic = 25, physical = 0 }, -- gladiators amulet (8.60:2131)
	[3016] = { magic = 50, physical = 0 }, -- Tina's Ruby Necklace (8.60:2133)
	[3019] = { magic = 50, physical = 0 }, -- Legendary Chain-Link Necklace of ZOMGNAOWAI (8.60:2136)
	[3024] = { magic = 10, physical = 0 }, -- kings amulet (8.60:2141)
	[3046] = { magic = 90, physical = 0 }, -- Tina's Magic Queefer (8.60:2162)
	[3047] = { magic = 75, physical = 0 }, -- Tina's Magic Queefer (8.60:2163)
	[3055] = { magic = 60, physical = 0 }, -- dont fuck with this amulet (8.60:2171)
	[3068] = { magic = 75, physical = 0 }, -- The Great Mootoo's Wand Of Chaos (8.60:2184)
	[3072] = { magic = 75, physical = 0 }, -- Legendary Oblivion-Wand of ZOMGNAOWAI (8.60:2188)
	[3080] = { magic = 100, physical = 100 }, -- broken amulet (8.60:2196)
	[3081] = { magic = 30, physical = 0 }, -- demon slayers amulet (8.60:2197)
	[3082] = { magic = 60, physical = 0 }, -- archmages amulet (8.60:2198)
	[3085] = { magic = 15, physical = 0 }, -- dragon slayers amulet (8.60:2201)
	[3229] = { magic = 100, physical = 100 }, -- Epic Full Plate-Helm of the Ancients (8.60:2342)
	[3230] = { magic = 200, physical = 200 }, -- Complete Epic Full Plate-Helm of the Ancients (8.60:2343)
	[3253] = { magic = 60, physical = 0 }, -- inferno bag (8.60:2365)
	[3360] = { magic = 30, physical = 0 }, -- bling bling armor (8.60:2466)
	[3363] = { magic = 25, physical = 0 }, -- dragon slayers legs (8.60:2469)
	[3364] = { magic = 30, physical = 0 }, -- bling bling legs (8.60:2470)
	[3370] = { magic = 10, physical = 0 }, -- mad armor (8.60:2476)
	[3371] = { magic = 10, physical = 0 }, -- mad legs (8.60:2477)
	[3381] = { magic = 20, physical = 0 }, -- kings armor (8.60:2487)
	[3382] = { magic = 20, physical = 0 }, -- kings legs (8.60:2488)
	[3383] = { magic = 80, physical = 0 }, -- Xen-Plate (8.60:2489)
	[3386] = { magic = 25, physical = 0 }, -- dragon slayers armor (8.60:2492)
	[3388] = { magic = 40, physical = 0 }, -- demon slayers armor (8.60:2494)
	[3389] = { magic = 40, physical = 0 }, -- demon slayers legs (8.60:2495)
	[3394] = { magic = 58, physical = 0 }, -- Tina's DD's (8.60:2500)
	[3397] = { magic = 35, physical = 0 }, -- gladiators armor (8.60:2503)
	[3398] = { magic = 35, physical = 0 }, -- gladiators legs (8.60:2504)
	[3399] = { magic = 70, physical = 0 }, -- SleepLess Robe (8.60:2505)
	[3401] = { magic = 70, physical = 0 }, -- SleepLess Leggings (8.60:2507)
	[3413] = { magic = 70, physical = 0 }, -- lightning lords shield (8.60:2513)
	[3414] = { magic = 80, physical = 0 }, -- assassins shield (8.60:2514)
	[3418] = { magic = 105, physical = 0 }, -- SleepLess Support (8.60:2518)
	[3419] = { magic = 20, physical = 0 }, -- kings shield (8.60:2519)
	[3421] = { magic = 110, physical = 0 }, -- Xen-Shield (8.60:2521)
	[3422] = { magic = 30, physical = 0 }, -- dragon slayers shield (8.60:2522)
	[3423] = { magic = 40, physical = 0 }, -- bling bling shield (8.60:2523)
	[3429] = { magic = 10, physical = 0 }, -- mad shield (8.60:2529)
	[3433] = { magic = 100, physical = 0 }, -- inferno shield (8.60:2533)
	[3434] = { magic = 110, physical = 0 }, -- Archmages shield (8.60:2534)
	[3436] = { magic = 95, physical = 0 }, -- Legendary Battle-Shield Of ZOMGNAOWAI (8.60:2536)
	[3437] = { magic = 57, physical = 0 }, -- Tina's Thong (8.60:2537)
	[3439] = { magic = 50, physical = 0 }, -- gladiators shield (8.60:2539)
	[3442] = { magic = 90, physical = 0 }, -- ice kings shield (8.60:2542)
	[3557] = { magic = 80, physical = 0 }, -- Xen-Legs (8.60:2647)
	[3567] = { magic = 80, physical = 0 }, -- Archmages armor (8.60:2656)
	[2872] = { magic = 20, physical = 0 }, -- dragon slayers bag (8.60:3940)
	[5668] = { magic = 75, physical = 0 }, -- Shit Fucker Upper (8.60:5669)
	[5803] = { magic = 0, physical = 50 }, -- arbalest (8.60:5803)
	[5926] = { magic = 35, physical = 0 }, -- demon slayers bag (8.60:5926)
	[5927] = { magic = 10, physical = 0 }, -- mad bag (8.60:5927)
	[5949] = { magic = 40, physical = 0 }, -- lightning lords bag (8.60:5949)
	[6390] = { magic = 60, physical = 0 }, -- demon slayers shield (8.60:6391)
	[7342] = { magic = 45, physical = 0 }, -- assassins bag (8.60:7342)
	[7343] = { magic = 15, physical = 0 }, -- kings bag (8.60:7343)
	[7368] = { magic = 0, physical = 53 }, -- The Great Mootoo's Star of Death (8.60:7368)
	[7390] = { magic = 0, physical = 85 }, -- Legendary Battle-Sword Of ZOMGNAOWAI (8.60:7390)
	[7414] = { magic = 0, physical = 85 }, -- Tina's Bitch Slapper (8.60:7414)
	[7435] = { magic = 0, physical = 85 }, -- The Great Mootoo's Axe of Destruction (8.60:7435)
	[7438] = { magic = 0, physical = 250 }, -- golden bow (8.60:7438)
	[141] = { magic = 200, physical = 200 }, -- Blunt (8.60:7499)
	[645] = { magic = 80, physical = 0 }, -- Archmages legs (8.60:7730)
	[811] = { magic = 50, physical = 0 }, -- assassins armor (8.60:7884)
	[812] = { magic = 50, physical = 0 }, -- assassins legs (8.60:7885)
	[814] = { magic = 40, physical = 0 }, -- assassins amulet (8.60:7887)
	[815] = { magic = 45, physical = 0 }, -- ice kings amulet (8.60:7888)
	[816] = { magic = 35, physical = 0 }, -- lightning lords amulet (8.60:7889)
	[817] = { magic = 50, physical = 0 }, -- inferno amulet (8.60:7890)
	[821] = { magic = 60, physical = 0 }, -- inferno legs (8.60:7894)
	[822] = { magic = 45, physical = 0 }, -- lightning lords legs (8.60:7895)
	[823] = { magic = 55, physical = 0 }, -- ice kings legs (8.60:7896)
	[824] = { magic = 55, physical = 0 }, -- ice kings armor (8.60:7897)
	[825] = { magic = 45, physical = 0 }, -- lightning lords armor (8.60:7898)
	[826] = { magic = 60, physical = 0 }, -- inferno armor (8.60:7899)
	[894] = { magic = 100, physical = 0 }, -- Rapehat of the Jesker (8.60:7957)
	[10387] = { magic = 200, physical = 200 }, -- poseidons legs (legacy 8258) (8.60:11304)
	[8863] = { magic = 150, physical = 0 }, -- Deeve's Greaves Of Unleashed Rage (legacy 8252) (8.60:9777)
	[9383] = { magic = 57, physical = 0 }, -- The Great Mootoo's Short Shorts (legacy 8253) (8.60:10300)
	[8037] = { magic = 57, physical = 0 }, -- The Great Mootoo's Lovely Lady Lumps (legacy 8257) (8.60:8865)
	[8039] = { magic = 200, physical = 200 }, -- hades tunic (legacy 8274) (8.60:8867)
	[8077] = { magic = 250, physical = 250 }, -- aphrodites shield (legacy 8265) (8.60:8905)
	[8864] = { magic = 200, physical = 200 }, -- apollos helmet (legacy 8270) (8.60:9778)
	[11688] = { magic = 95, physical = 0 }, -- The Great Mootoo's Bat Of Death (legacy 8255) (8.60:12644)
	[11468] = { magic = 60, physical = 0 }, -- The Great Mootoo's Medal Of Honor (legacy 8256) (8.60:12424)
	[10200] = { magic = 200, physical = 200 }, -- hermes sandals (legacy 8273) (8.60:11117)
	[9585] = { magic = 200, physical = 200 }, -- dionysus ring (legacy 8266) (8.60:10502)
	[8104] = { magic = 0, physical = 150 }, -- Infernal Kings Sword (legacy 8251) (8.60:8932)
	[9604] = { magic = 180, physical = 180 }, -- dameters naturebag (legacy 8262) (8.60:10521)
	[9601] = { magic = 55, physical = 0 }, -- The Great Mootoo's Sack (legacy 8254) (8.60:10518)
}

local EQUIP_SLOTS = {
	CONST_SLOT_HEAD, CONST_SLOT_NECKLACE, CONST_SLOT_BACKPACK,
	CONST_SLOT_ARMOR, CONST_SLOT_RIGHT, CONST_SLOT_LEFT,
	CONST_SLOT_LEGS, CONST_SLOT_FEET, CONST_SLOT_RING, CONST_SLOT_AMMO,
}

local MAGIC_DAMAGE_TYPES = {
	[COMBAT_ENERGYDAMAGE] = true,
	[COMBAT_EARTHDAMAGE] = true,
	[COMBAT_FIREDAMAGE] = true,
	[COMBAT_ICEDAMAGE] = true,
	[COMBAT_HOLYDAMAGE] = true,
	[COMBAT_DEATHDAMAGE] = true,
	[COMBAT_LIFEDRAIN] = true,
	[COMBAT_MANADRAIN] = true,
	[COMBAT_DROWNDAMAGE] = true,
}

local function getPlayerDamageBoosts(player)
	local magicPercent = 0
	local physicalPercent = 0
	local multStack = OtMadness.AmuletStackConfig and OtMadness.AmuletStackConfig.multiplyDamageBoost
	for i = 1, #EQUIP_SLOTS do
		local item = player:getSlotItem(EQUIP_SLOTS[i])
		if item then
			local boost = OtMadness.EquipmentDamageBoosts[item:getId()]
			if boost then
				local factor = (multStack and OtMadness.getAmuletStack) and OtMadness.getAmuletStack(item) or 1
				magicPercent = magicPercent + (boost.magic * factor)
				physicalPercent = physicalPercent + (boost.physical * factor)
			end
		end
	end
	return magicPercent, physicalPercent
end

local function applyBoostUncapped(damage, combatType, origin, magicPercent, physicalPercent)
	if damage == 0 or combatType == COMBAT_HEALING or combatType == COMBAT_NONE then
		return damage
	end
	local pct = 0
	if origin == ORIGIN_MELEE or origin == ORIGIN_RANGED then
		if physicalPercent ~= 0 then
			pct = physicalPercent
		elseif MAGIC_DAMAGE_TYPES[combatType] and magicPercent ~= 0 then
			pct = magicPercent
		end
	elseif origin == ORIGIN_SPELL then
		if combatType == COMBAT_PHYSICALDAMAGE then
			pct = math.max(magicPercent, physicalPercent)
		else
			pct = magicPercent
		end
	elseif combatType == COMBAT_PHYSICALDAMAGE then
		pct = physicalPercent
	elseif MAGIC_DAMAGE_TYPES[combatType] then
		pct = magicPercent
	end
	if pct == 0 then
		return damage
	end
	return damage * (1 + pct / 100)
end

local function clampInt32(val)
	if val > 2147483647 then
		return 2147483647
	elseif val < -2147483647 then
		return -2147483647
	end
	return val > 0 and math.floor(val) or math.ceil(val)
end

local function resolveAttackerPlayer(attacker)
	if not attacker then
		return nil
	end
	if attacker:isPlayer() then
		return attacker
	end
	local master = attacker:getMaster()
	if master and master:isPlayer() then
		return master
	end
	return nil
end

local healthBoost = CreatureEvent("OtMadnessEquipmentHealthBoost")
function healthBoost.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	local player = resolveAttackerPlayer(attacker)
	if player and player ~= creature then
		local magicPercent, physicalPercent = getPlayerDamageBoosts(player)
		if magicPercent ~= 0 or physicalPercent ~= 0 then
			primaryDamage = applyBoostUncapped(primaryDamage, primaryType, origin, magicPercent, physicalPercent)
			secondaryDamage = applyBoostUncapped(secondaryDamage, secondaryType, origin, magicPercent, physicalPercent)
		end
	end

	local mit = OtMadness and OtMadness.Mitigation
	if mit and mit.apply and creature and creature:isPlayer() then
		if primaryDamage ~= 0 and primaryType ~= COMBAT_HEALING then
			primaryDamage = mit.apply(creature, attacker, primaryDamage, primaryType, origin)
		end
		if secondaryDamage ~= 0 and secondaryType ~= COMBAT_HEALING then
			secondaryDamage = mit.apply(creature, attacker, secondaryDamage, secondaryType, origin)
		end
	end

	local sb = OtMadness and OtMadness.StackedBars
	if sb and sb.processHealthDelta then
		if primaryDamage ~= 0 then
			primaryDamage = sb.processHealthDelta(creature, attacker, primaryDamage, primaryType)
		end
		if secondaryDamage ~= 0 then
			secondaryDamage = sb.processHealthDelta(creature, attacker, secondaryDamage, secondaryType)
		end
	else
		primaryDamage = clampInt32(primaryDamage)
		secondaryDamage = clampInt32(secondaryDamage)
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end
healthBoost:register()

local manaBoost = CreatureEvent("OtMadnessEquipmentManaBoost")
function manaBoost.onManaChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	local player = resolveAttackerPlayer(attacker)
	if player and player ~= creature then
		local magicPercent, physicalPercent = getPlayerDamageBoosts(player)
		if magicPercent ~= 0 or physicalPercent ~= 0 then
			primaryDamage = applyBoostUncapped(primaryDamage, primaryType, origin, magicPercent, physicalPercent)
			secondaryDamage = applyBoostUncapped(secondaryDamage, secondaryType, origin, magicPercent, physicalPercent)
		end
	end

	local mit = OtMadness and OtMadness.Mitigation
	if mit and mit.apply and creature and creature:isPlayer() then
		if primaryDamage < 0 then
			primaryDamage = mit.apply(creature, attacker, primaryDamage, primaryType, origin)
		end
		if secondaryDamage < 0 then
			secondaryDamage = mit.apply(creature, attacker, secondaryDamage, secondaryType, origin)
		end
	end

	local sb = OtMadness and OtMadness.StackedBars
	if sb and sb.processManaDelta and creature:isPlayer() then
		if primaryDamage ~= 0 then
			primaryDamage = sb.processManaDelta(creature, primaryDamage, primaryType)
		end
		if secondaryDamage ~= 0 then
			secondaryDamage = sb.processManaDelta(creature, secondaryDamage, secondaryType)
		end
	else
		primaryDamage = clampInt32(primaryDamage)
		secondaryDamage = clampInt32(secondaryDamage)
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end
manaBoost:register()

local loginEvent = CreatureEvent("OtMadnessEquipmentBoostLogin")
function loginEvent.onLogin(player)
	player:registerEvent("OtMadnessEquipmentHealthBoost")
	player:registerEvent("OtMadnessEquipmentManaBoost")
	return true
end
loginEvent:register()

if OtMadness.registerItemLookFormatter then
	OtMadness.registerItemLookFormatter("damage_boost", function(item)
		local boost = OtMadness.EquipmentDamageBoosts[item:getId()]
		if not boost then
			return nil
		end
		local parts = {}
		if boost.magic ~= 0 then
			parts[#parts + 1] = string.format("Magic damage %+d%%", boost.magic)
		end
		if boost.physical ~= 0 then
			parts[#parts + 1] = string.format("Physical damage %+d%%", boost.physical)
		end
		if #parts > 0 then
			return table.concat(parts, ", ") .. "."
		end
		return nil
	end)
end
