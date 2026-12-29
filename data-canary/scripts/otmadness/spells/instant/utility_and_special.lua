-- OtMadness Utility, Healing, Mana-Training & Special Instant Spells (RevScriptSys)
-- Ported from Aries 0.4: manaburn (waste*mana), exura san, exana mort (Wound Cleansing), money, multihit, magebomb, uebomb

local PALADINS = OtMadness.VocGroups.PALADINS
local KNIGHTS = OtMadness.VocGroups.KNIGHTS
local GANGSTERS = OtMadness.VocGroups.GANGSTERS
local GANGSTER_CORE = OtMadness.VocGroups.GANGSTER_CORE
local ALL_COMBAT = OtMadness.VocGroups.ALL_COMBAT

-- 1. OtMadness Paladin Healing ("exura san", level-scaled)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	function onGetFormulaValuesExuraSan(player, level, magicLevel)
		local min = level * 1.8
		local max = level * 2.2
		return min, max
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValuesExuraSan")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(125)
	spell:name("Divine Healing")
	spell:words("exura san")
	spell:group("healing")
	spell:level(0)
	spell:magicLevel(4)
	spell:mana(0)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(PALADINS, GANGSTERS))
	spell:register()
end

-- 1b. OtMadness Knight Wound Cleansing ("exana mort", Aries 0.4 custom *100 heal)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	function onGetFormulaValuesExanaMort(player, level, magicLevel)
		local val = (level * 2 + magicLevel * 3) * 100
		return val, val
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValuesExanaMort")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(147)
	spell:name("OtMadness Wound Cleansing")
	spell:words("exana mort")
	spell:group("healing")
	spell:level(30)
	spell:magicLevel(4)
	spell:mana(55)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(KNIGHTS, GANGSTERS, 55))
	spell:register()
end

-- 2. Mana-Burn Training Spells (waste100mana .. waste50000000mana)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	function onGetFormulaValuesManaBurn(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		return base * 0.335, base * 0.58
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetFormulaValuesManaBurn")

	local TIERS = {
		100, 500, 1000, 5000, 10000, 50000,
		100000, 500000, 1000000, 5000000, 10000000, 50000000,
	}

	for idx, manaCost in ipairs(TIERS) do
		local spell = Spell("instant")
		function spell.onCastSpell(creature, variant)
			return combat:execute(creature, variant)
		end

		spell:id(150 + idx)
		spell:name("waste" .. manaCost)
		spell:words("waste" .. manaCost .. "mana")
		spell:group("healing")
		spell:level(30)
		spell:magicLevel(0)
		spell:mana(manaCost)
		spell:isSelfTarget(true)
		spell:isAggressive(false)
		spell:cooldown(1000)
		spell:groupCooldown(1000)
		OtMadness.applySpellVocations(spell, ALL_COMBAT)
		spell:register()
	end
end

-- 3. Moneyyyyyyy (Gangster/Demi-God event coin shower)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HEARTS)
	combat:setParameter(COMBAT_PARAM_CREATEITEM, 6526)
	combat:setArea(createCombatArea({
		{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
		{ 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0 },
		{ 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
		{ 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
		{ 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
		{ 1, 1, 1, 1, 1, 3, 1, 1, 1, 1, 1 },
		{ 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
		{ 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 },
		{ 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0 },
		{ 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0 },
		{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
	}))

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(165)
	spell:name("Money")
	spell:words("moneyyyyyyy")
	spell:group("support")
	spell:level(777777)
	spell:magicLevel(5000)
	spell:mana(100000000)
	spell:soul(100)
	spell:isPremium(false)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, GANGSTER_CORE)
	spell:register()
end

-- 4. Eternal Color (multihit.lua - 5-wave colorful expanding burst)
do
	local AREAS = {
		{
			{ 0, 1, 0 },
			{ 1, 3, 1 },
			{ 0, 1, 0 },
		},
		{
			{ 0, 0, 1, 0, 0 },
			{ 0, 1, 0, 1, 0 },
			{ 1, 0, 3, 0, 1 },
			{ 0, 1, 0, 1, 0 },
			{ 0, 0, 1, 0, 0 },
		},
		{
			{ 0, 0, 0, 1, 0, 0, 0 },
			{ 0, 0, 1, 0, 1, 0, 0 },
			{ 0, 1, 0, 0, 0, 1, 0 },
			{ 1, 0, 0, 3, 0, 0, 1 },
			{ 0, 1, 0, 0, 0, 1, 0 },
			{ 0, 0, 1, 0, 1, 0, 0 },
			{ 0, 0, 0, 1, 0, 0, 0 },
		},
		{
			{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
			{ 0, 0, 0, 1, 0, 1, 0, 0, 0 },
			{ 0, 0, 1, 0, 0, 0, 1, 0, 0 },
			{ 0, 1, 0, 0, 0, 0, 0, 1, 0 },
			{ 1, 0, 0, 0, 3, 0, 0, 0, 1 },
			{ 0, 1, 0, 0, 0, 0, 0, 1, 0 },
			{ 0, 0, 1, 0, 0, 0, 1, 0, 0 },
			{ 0, 0, 0, 1, 0, 1, 0, 0, 0 },
			{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
		},
		{
			{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
			{ 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0 },
			{ 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0 },
			{ 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0 },
			{ 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0 },
			{ 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 1 },
			{ 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0 },
			{ 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0 },
			{ 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0 },
			{ 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0 },
			{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
		},
	}
	local EFFECTS = { 18, 19, 23, 22, 21 }
	local combats = {}
	for i = 1, 5 do
		local c = Combat()
		c:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
		c:setParameter(COMBAT_PARAM_EFFECT, EFFECTS[i])
		c:setFormula(COMBAT_FORMULA_LEVELMAGIC, -0.1, -150, -0.1, -150)
		c:setArea(createCombatArea(AREAS[i]))
		combats[i] = c
	end

	local function castWave(cid, combatObj, variant)
		local creature = Creature(cid)
		if creature then
			combatObj:execute(creature, variant)
		end
	end

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		local cid = creature:getId()
		for i = 1, 5 do
			if i == 1 then
				combats[i]:execute(creature, variant)
			else
				addEvent(castWave, (i - 1) * 200, cid, combats[i], variant)
			end
		end
		return true
	end

	spell:id(166)
	spell:name("Eternal Color")
	spell:words("eternal color")
	spell:group("attack")
	spell:level(30)
	spell:magicLevel(9999)
	spell:manaPercent(99)
	spell:isSelfTarget(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, GANGSTERS)
	spell:register()
end

-- 5. Summon Ring Spells (exevo magebomb / exevo uebomb)
do
	local RING_AREA = {
		{ 1, 1, 1, 1, 1 },
		{ 1, 0, 0, 0, 1 },
		{ 1, 0, 2, 0, 1 },
		{ 1, 0, 0, 0, 1 },
		{ 1, 1, 1, 1, 1 },
	}

	local function registerBombSpell(spellId, name, words, monsterName)
		local combat = Combat()
		combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_NONE)
		combat:setArea(createCombatArea(RING_AREA))

		local cbName = "onTargetTileOtMadness_" .. spellId
		_G[cbName] = function(creature, position)
			local player = creature:getPlayer()
			if player and player:getLevel() > 1 then
				position:sendMagicEffect(CONST_ME_ENERGYAREA)
				if MonsterType(monsterName) then
					local summon = Game.createMonster(monsterName, position)
					if summon then
						player:addSummon(summon)
					end
				end
			end
		end
		combat:setCallback(CALLBACK_PARAM_TARGETTILE, cbName)

		local spell = Spell("instant")
		function spell.onCastSpell(creature, variant)
			return combat:execute(creature, variant)
		end

		spell:id(spellId)
		spell:name(name)
		spell:words(words)
		spell:group("attack")
		spell:level(999999)
		spell:magicLevel(999999)
		spell:mana(9999999)
		spell:isPremium(false)
		spell:isSelfTarget(true)
		spell:cooldown(1000)
		spell:groupCooldown(1000)
		spell:register()
	end

	registerBombSpell(167, "magebomb", "exevo magebomb", "magebomb")
	registerBombSpell(168, "uebomb", "exevo uebomb", "donate5")
end
