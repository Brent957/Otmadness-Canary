-- OtMadness Classic Attack & Healing Instant Spells (RevScriptSys)
-- Restores Aries 0.4 (level * 2 + maglevel * 3) formulas & 1s exhaustion
-- Replaces nerfed stock TFS 1.5 formulas from data/spells/spells.xml

local SORCS = OtMadness.VocGroups.SORCERERS
local DRUIDS = OtMadness.VocGroups.DRUIDS
local PALADINS = OtMadness.VocGroups.PALADINS
local KNIGHTS = OtMadness.VocGroups.KNIGHTS
local MAGES = OtMadness.VocGroups.MAGES
local GANGSTERS = OtMadness.VocGroups.GANGSTERS
local ALL_COMBAT = OtMadness.VocGroups.ALL_COMBAT
local EXTRA_ALL = OtMadness.mergeVocIds(GANGSTERS, 51, 52, 55)

local AREA_3X3 = {
	{ 1, 1, 1 },
	{ 1, 2, 1 },
	{ 1, 1, 1 },
}

local AREA_BEAM_5 = {
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 3, 0 },
}

local AREA_BEAM_7 = {
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 3, 0 },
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
-- 1. Berserk ("exori") — Aries exori.lua: -(level * 22 / 5) .. -(level * 38.5 / 5)
-- ---------------------------------------------------------------------------
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
	combat:setArea(createCombatArea(AREA_3X3))

	_G["onGetAriesExoriValues"] = function(player, level, magicLevel)
		local min = -(level * 22) / 5
		local max = -(level * 38.5) / 5
		return min, max
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesExoriValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(80)
	spell:name("Berserk")
	spell:words("exori")
	spell:group("attack")
	spell:level(35)
	spell:mana(115)
	spell:isPremium(false)
	spell:needWeapon(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(KNIGHTS, EXTRA_ALL))
	spell:register()
end

-- ---------------------------------------------------------------------------
-- 2. Energy Strike ("exori vis") — matches Aries strike spells + level crit
-- ---------------------------------------------------------------------------
do
	local normal = Combat()
	normal:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
	normal:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
	normal:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
	normal:setFormula(COMBAT_FORMULA_LEVELMAGIC, -0.4, -30, -0.5, 0)

	local crit = Combat()
	crit:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
	crit:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_ENERGYAREA)
	crit:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ENERGY)
	crit:setFormula(COMBAT_FORMULA_LEVELMAGIC, -0.8, -30, -1.0, 0)

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		local player = creature:getPlayer()
		if player and math.random(0, 100) <= (player:getLevel() / 15000) then
			player:say("Critical", TALKTYPE_MONSTER_SAY)
			return crit:execute(creature, variant)
		end
		return normal:execute(creature, variant)
	end

	spell:id(88)
	spell:name("Energy Strike")
	spell:words("exori vis")
	spell:group("attack")
	spell:level(12)
	spell:mana(20)
	spell:isPremium(false)
	spell:range(3)
	spell:needCasterTargetOrDirection(true)
	spell:isBlockingWalls(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(MAGES, EXTRA_ALL))
	spell:register()
end

-- ---------------------------------------------------------------------------
-- 3. Energy Beam ("exevo vis lux") & Great Energy Beam ("exevo gran vis lux")
--    Aries great energy beam.lua: COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0
-- ---------------------------------------------------------------------------
local function registerBeamSpell(def)
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_ENERGYDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, def.effect)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0)
	combat:setArea(createCombatArea(def.area))

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(def.id)
	spell:name(def.name)
	spell:words(def.words)
	spell:group("attack")
	spell:level(def.level)
	spell:mana(def.mana)
	spell:needDirection(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(SORCS, EXTRA_ALL))
	spell:register()
end

registerBeamSpell({
	id = 22, name = "Energy Beam", words = "exevo vis lux",
	level = 23, mana = 40, effect = CONST_ME_ENERGYHIT, area = AREA_BEAM_5,
})

registerBeamSpell({
	id = 23, name = "Great Energy Beam", words = "exevo gran vis lux",
	level = 29, mana = 110, effect = CONST_ME_ENERGYAREA, area = AREA_BEAM_7,
})

-- ---------------------------------------------------------------------------
-- 4. Ethereal Spear ("exori con") & Whirlwind Throw ("exori hur")
--    Scales with Distance / Melee skill * attack (OtMadness scale) + 1s CD
-- ---------------------------------------------------------------------------
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_ETHEREALSPEAR)
	combat:setParameter(COMBAT_PARAM_BLOCKARMOR, true)

	_G["onGetAriesExoriConValues"] = function(player, skill, attack, factor)
		local dist = math.max(skill, player:getSkillLevel(SKILL_DISTANCE))
		local level = player:getLevel()
		local atkFactor = (factor and factor > 0) and factor or 1.0
		local min = ((level / 5) + (dist * math.max(attack, 25) * 0.25) + 10) * 1.8 * atkFactor
		local max = ((level / 5) + (dist * math.max(attack, 25) * 0.5) + 10) * 1.8 * atkFactor
		return -min, -max
	end
	combat:setCallback(CALLBACK_PARAM_SKILLVALUE, "onGetAriesExoriConValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(111)
	spell:name("Ethereal Spear")
	spell:words("exori con")
	spell:group("attack")
	spell:level(23)
	spell:mana(25)
	spell:isPremium(false)
	spell:range(7)
	spell:needTarget(true)
	spell:isBlockingWalls(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(PALADINS, EXTRA_ALL))
	spell:register()
end

do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HITAREA)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_WEAPONTYPE)
	combat:setParameter(COMBAT_PARAM_BLOCKARMOR, true)

	_G["onGetAriesExoriHurValues"] = function(player, skill, attack, factor)
		local level = player:getLevel()
		local atkFactor = (factor and factor > 0) and factor or 1.0
		local min = ((level / 5) + (skill * attack * 0.25) + 10) * 1.2 * atkFactor
		local max = ((level / 5) + (skill * attack * 0.45) + 10) * 1.2 * atkFactor
		return -min, -max
	end
	combat:setCallback(CALLBACK_PARAM_SKILLVALUE, "onGetAriesExoriHurValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(107)
	spell:name("Whirlwind Throw")
	spell:words("exori hur")
	spell:group("attack")
	spell:level(28)
	spell:mana(40)
	spell:isPremium(false)
	spell:range(5)
	spell:needTarget(true)
	spell:needWeapon(true)
	spell:isBlockingWalls(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(KNIGHTS, EXTRA_ALL))
	spell:register()
end

-- ---------------------------------------------------------------------------
-- 5. Healing Spells — Aries 0.4 formulas (exura, exura gran, exura vita,
--    exura sio, exura gran mas res)
-- ---------------------------------------------------------------------------

-- Light Healing ("exura"): (level * 2 + ml * 3) * 0.5 - 30 .. * 0.6 (min 25)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	_G["onGetAriesExuraValues"] = function(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		local min = math.max(25, base * 0.5 - 30)
		local max = base * 0.6
		return min, max
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesExuraValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(1)
	spell:name("Light Healing")
	spell:words("exura")
	spell:group("healing")
	spell:level(8)
	spell:mana(20)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, ALL_COMBAT)
	spell:register()
end

-- Intense Healing ("exura gran"): (level * 2 + ml * 3) * 0.4 - 10 .. * 0.8
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	_G["onGetAriesExuraGranValues"] = function(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		return base * 0.4 - 10, base * 0.8
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesExuraGranValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(2)
	spell:name("Intense Healing")
	spell:words("exura gran")
	spell:group("healing")
	spell:level(20)
	spell:mana(70)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(MAGES, PALADINS, EXTRA_ALL))
	spell:register()
end

-- Ultimate Healing ("exura vita"): (level * 2 + ml * 3) * 2.3 - 25 .. * 2.6 (min 250)
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)

	_G["onGetAriesExuraVitaValues"] = function(player, level, magicLevel)
		local base = level * 2 + magicLevel * 3
		local min = math.max(250, base * 2.3 - 25)
		local max = base * 2.6
		return min, max
	end
	combat:setCallback(CALLBACK_PARAM_LEVELMAGICVALUE, "onGetAriesExuraVitaValues")

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(3)
	spell:name("Ultimate Healing")
	spell:words("exura vita")
	spell:group("healing")
	spell:level(30)
	spell:mana(160)
	spell:isSelfTarget(true)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(MAGES, EXTRA_ALL))
	spell:register()
end

-- Heal Friend ("exura sio"): COMBAT_FORMULA_LEVELMAGIC, 9.6, -30, 10.2, 0
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_GREEN)
	combat:setParameter(COMBAT_PARAM_DISPEL, CONDITION_PARALYZE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, 9.6, -30, 10.2, 0)

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		creature:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		return combat:execute(creature, variant)
	end

	spell:id(84)
	spell:name("Heal Friend")
	spell:words("exura sio")
	spell:group("healing")
	spell:level(18)
	spell:mana(140)
	spell:isPremium(false)
	spell:isAggressive(false)
	spell:needTarget(true)
	spell:hasParams(true)
	spell:hasPlayerNameParam(true)
	spell:isBlockingWalls(true)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(DRUIDS, EXTRA_ALL))
	spell:register()
end

-- Mass Healing ("exura gran mas res"): COMBAT_FORMULA_LEVELMAGIC, 0.6, -30, 1.2, 0
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_HEALING)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_BLUE)
	combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
	combat:setParameter(COMBAT_PARAM_TARGETCASTERORTOPMOST, true)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, 0.6, -30, 1.2, 0)
	combat:setArea(createCombatArea(AREA_CIRCLE_7))

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:id(82)
	spell:name("Mass Healing")
	spell:words("exura gran mas res")
	spell:group("healing")
	spell:level(36)
	spell:mana(150)
	spell:isPremium(false)
	spell:isAggressive(false)
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, OtMadness.mergeVocIds(DRUIDS, EXTRA_ALL))
	spell:register()
end
