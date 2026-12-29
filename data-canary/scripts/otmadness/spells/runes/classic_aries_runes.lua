-- OtMadness Classic Attack & Healing Runes (RevScriptSys)
-- Restores Aries 0.4 (level * 2 + maglevel * 3) formulas & 1s cooldown
-- Replaces nerfed stock TFS 1.5 runes from data/spells/spells.xml

local AREA_CROSS_3 = {
	{ 0, 1, 0 },
	{ 1, 3, 1 },
	{ 0, 1, 0 },
}

local AREA_CIRCLE_5 = {
	{ 0, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1 },
	{ 1, 1, 3, 1, 1 },
	{ 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 0 },
}

local AREA_CIRCLE_7 = {
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 1, 1, 1, 3, 1, 1, 1 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
}

-- ---------------------------------------------------------------------------
-- 1. Sudden Death Rune (2268) — Aries sd.lua: -1.3, -30, -1.7, 0
-- ---------------------------------------------------------------------------
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_DEATHDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MORTAREA)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_SUDDENDEATH)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0)

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(21)
	rune:name("Sudden Death Rune")
	rune:group("attack")
	rune:runeId(3155)
	rune:level(45)
	rune:magicLevel(15)
	rune:charges(3)
	rune:allowFarUse(true)
	rune:needTarget(true)
	rune:isBlocking(true, false)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

-- ---------------------------------------------------------------------------
-- 2. Energy Arrow / Avalanche Rune (2274) — Aries energy wave.lua (-1.3..-1.7 + 2x crit)
-- ---------------------------------------------------------------------------
do
	local normal = Combat()
	normal:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
	normal:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
	normal:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
	normal:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0)
	normal:setArea(createCombatArea(AREA_CIRCLE_7))

	local crit = Combat()
	crit:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
	crit:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
	crit:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
	crit:setFormula(COMBAT_FORMULA_LEVELMAGIC, -2.6, -30, -3.4, 0)
	crit:setArea(createCombatArea(AREA_CIRCLE_7))

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		local player = creature:getPlayer()
		if player and math.random(0, 100) <= (player:getLevel() / 15000) then
			player:say("Critical", TALKTYPE_MONSTER_SAY)
			return crit:execute(creature, variant)
		end
		return normal:execute(creature, variant)
	end

	rune:id(115)
	rune:name("Energy Arrow Rune")
	rune:group("attack")
	rune:runeId(3161)
	rune:level(30)
	rune:magicLevel(4)
	rune:charges(4)
	rune:allowFarUse(true)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

-- ---------------------------------------------------------------------------
-- 3. Area Attack Runes (GFB 2304, Explosion 2313, Stone Shower 2288,
--    Thunderstorm 2315, Fireball 2302) — Aries formulas
-- ---------------------------------------------------------------------------
local AREA_RUNES = {
	{
		spellId = 16, name = "Great Fireball Rune", runeId = 3191, level = 30, ml = 4, charges = 4,
		ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_FIREAREA, dist = CONST_ANI_FIRE,
		mina = -0.2, minb = -30, maxa = -0.4, maxb = 0, area = AREA_CIRCLE_7, blockSolid = true,
	},
	{
		spellId = 18, name = "Explosion Rune", runeId = 3200, level = 31, ml = 6, charges = 6,
		ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_EXPLOSIONAREA, dist = CONST_ANI_FIRE,
		mina = -0.5, minb = -30, maxa = -1.1, maxb = 0, area = AREA_CROSS_3, blockSolid = true,
	},
	{
		spellId = 116, name = "Stone Shower Rune", runeId = 3175, level = 28, ml = 4, charges = 4,
		ctype = COMBAT_EARTHDAMAGE, effect = CONST_ME_STONES, dist = CONST_ANI_EARTH,
		mina = -0.2, minb = -30, maxa = -0.4, maxb = 0, area = AREA_CIRCLE_7,
	},
	{
		spellId = 117, name = "Thunderstorm Rune", runeId = 3202, level = 28, ml = 4, charges = 4,
		ctype = COMBAT_ENERGYDAMAGE, effect = CONST_ME_ENERGYHIT, dist = CONST_ANI_ENERGY,
		mina = -0.2, minb = -30, maxa = -0.4, maxb = 0, area = AREA_CIRCLE_7,
	},
	{
		spellId = 15, name = "Fireball Rune", runeId = 3189, level = 27, ml = 4, charges = 5,
		ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_FIREAREA, dist = CONST_ANI_FIRE,
		mina = -0.15, minb = 0, maxa = -0.35, maxb = 0, area = AREA_CIRCLE_5, blockSolid = true,
	},
}

for _, def in ipairs(AREA_RUNES) do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, def.ctype)
	combat:setParameter(COMBAT_PARAM_EFFECT, def.effect)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.dist)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, def.mina, def.minb, def.maxa, def.maxb)
	combat:setArea(createCombatArea(def.area))

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(def.spellId)
	rune:name(def.name)
	rune:group("attack")
	rune:runeId(def.runeId)
	rune:level(def.level)
	rune:magicLevel(def.ml)
	rune:charges(def.charges)
	rune:allowFarUse(true)
	if def.blockSolid then
		rune:isBlocking(true, false)
	end
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

-- ---------------------------------------------------------------------------
-- 4. Healing Runes (IH 2265 & UH 2273) — Aries ih.lua / uh.lua formulas
-- ---------------------------------------------------------------------------
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_TARGETCASTERORTOPMOST, true)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)

	_G["onGetAriesIHRuneValues"] = function(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		return base * 0.4 - 10, base * 0.8
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesIHRuneValues")

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(4)
	rune:name("Intense Healing Rune")
	rune:group("healing")
	rune:runeId(3152)
	rune:level(15)
	rune:magicLevel(1)
	rune:charges(1)
	rune:allowFarUse(true)
	rune:needTarget(true)
	rune:isAggressive(false)
	rune:isBlocking(true, false)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_TARGETCASTERORTOPMOST, true)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)

	_G["onGetAriesUHRuneValues"] = function(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		local min = math.max(250, base * 2.3 - 25)
		local max = base * 2.6
		return min, max
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesUHRuneValues")

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(5)
	rune:name("Ultimate Healing Rune")
	rune:group("healing")
	rune:runeId(3160)
	rune:level(24)
	rune:magicLevel(4)
	rune:charges(1)
	rune:allowFarUse(true)
	rune:needTarget(true)
	rune:isAggressive(false)
	rune:isBlocking(true, false)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end
