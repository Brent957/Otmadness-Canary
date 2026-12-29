-- OtMadness Custom Monster Spells (RevScriptSys)
-- Registered as disabled instant spells (isEnabled=false) so monsters can invoke
-- them by name (e.g. "love", "mbombpoof", "Smokewave", etc.) without players casting them.

local AREA_HEART_7 = {
	{ 0, 0, 0, 0, 0, 0, 0 },
	{ 0, 1, 1, 0, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 2, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 0, 0, 0 },
}

local AREA_DIAMOND_7 = {
	{ 0, 0, 0, 1, 0, 0, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 2, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 0, 0, 0 },
}

local AREA_CIRCLE_5 = {
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 1, 1, 3, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
}

local AREA_DIAMOND_11 = {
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
}

local AREA_WIDE_WAVE_6 = {
	{ 0, 0, 1, 1, 1, 1, 1, 0, 0 },
	{ 0, 0, 1, 1, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 3, 0, 0, 0, 0 },
}

local AREA_HYDRA_WAVE = {
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 0, 0, 0 },
	{ 0, 0, 0, 3, 0, 0, 0 },
}

local AREA_DRAGON_WAVE = {
	{ 1, 1, 1, 1, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 1, 1, 0 },
	{ 0, 1, 1, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 1, 1, 0, 0 },
	{ 0, 0, 1, 1, 1, 1, 1, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 0, 1, 1, 1, 0, 0, 0 },
	{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
	{ 0, 0, 0, 0, 3, 0, 0, 0, 0 },
}

local AREA_3X3 = {
	{ 1, 1, 1 },
	{ 1, 3, 1 },
	{ 1, 1, 1 },
}

local AREA_FIREBOMB = {
	{ 0, 0, 1, 0, 0 },
	{ 0, 1, 1, 1, 0 },
	{ 1, 1, 3, 1, 1 },
	{ 0, 1, 1, 1, 0 },
	{ 0, 0, 1, 0, 0 },
}

local MONSTER_SPELLS = {
	-- Custom boss/monster AoE & wave spells
	{ name = "love",               ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_HEARTS,       area = AREA_HEART_7,    min = -450, max = -650 },
	{ name = "orshabaal berserk",  ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_HITAREA,      area = AREA_DIAMOND_7,  min = -450, max = -650 },
	{ name = "banshee sonar",      ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_SOUND_GREEN,  area = AREA_DIAMOND_11, min = -75,  max = -400 },
	{ name = "fury_exori",         ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_HITAREA,      area = AREA_DIAMOND_7,  min = -150, max = -300 },
	{ name = "fury_snow",          ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_POFF,         area = AREA_WIDE_WAVE_6, dir = true, poisonDot = true },
	{ name = "Smokewave",          ctype = COMBAT_LIFEDRAIN,      eff = CONST_ME_POFF,         area = AREA_WIDE_WAVE_6, dir = true, paralyze = -350 },
	{ name = "bubble_boom",        ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_DRAWBLOOD,    area = AREA_CIRCLE_5,   paralyze = -350 },
	{ name = "defiler",            ctype = COMBAT_EARTHDAMAGE,    eff = CONST_ME_HITBYPOISON,  area = AREA_DIAMOND_11, paralyze = -400 },
	{ name = "drunk explosion",    ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_MAGIC_RED,    area = AREA_CIRCLE_5,   drunk = 20000 },
	{ name = "dragon firewave",    ctype = COMBAT_FIREDAMAGE,     eff = CONST_ME_FIREAREA,     area = AREA_DRAGON_WAVE, dir = true, min = -90, max = -140 },
	{ name = "hydra bubblewave",   ctype = COMBAT_ENERGYDAMAGE,   eff = CONST_ME_LOSEENERGY,   area = AREA_HYDRA_WAVE, dir = true, min = -40, max = -120 },
	{ name = "hydra poisonwave",   ctype = COMBAT_EARTHDAMAGE,    eff = CONST_ME_POISONAREA,   area = AREA_HYDRA_WAVE, dir = true, min = -90, max = -300 },
	{ name = "dragon fireball",    ctype = COMBAT_FIREDAMAGE,     eff = CONST_ME_FIREAREA,     dist = CONST_ANI_FIRE,  area = AREA_CIRCLE_5, min = -45, max = -105, needTarget = true },
	{ name = "dragon firebomb",    ctype = COMBAT_NONE,           dist = CONST_ANI_FIRE,       area = AREA_FIREBOMB,   createItem = 2118 },
	{ name = "mbombpoof",          ctype = COMBAT_HEALING,        eff = CONST_ME_POFF,         aggressive = false,     min = 500, max = 1000 },

	-- Monster targeted ranged shots (legacy Aries monster rune spells)
	{ name = "death shot",         ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_MORTAREA,     dist = CONST_ANI_SUDDENDEATH, min = -45, max = -105, needTarget = true },
	{ name = "holy shot",          ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_HOLYDAMAGE,   dist = CONST_ANI_HOLY,        min = -100, max = -200, needTarget = true },
	{ name = "water shot",         ctype = COMBAT_PHYSICALDAMAGE, eff = CONST_ME_WATERSPLASH,  dist = CONST_ANI_ENERGY,      min = -100, max = -200, needTarget = true },
	{ name = "poison spit",        ctype = COMBAT_EARTHDAMAGE,    eff = CONST_ME_GREEN_RINGS,  dist = CONST_ANI_POISON,      createItem = 105, poisonDot = true, needTarget = true },
	{ name = "mana drain",         ctype = COMBAT_MANADRAIN,      eff = CONST_ME_MAGIC_RED,    min = -30, max = -120, needTarget = true },
	{ name = "life drain",         ctype = COMBAT_LIFEDRAIN,      eff = CONST_ME_MAGIC_RED,    min = -30, max = -120, needTarget = true },
	{ name = "explosive arrow",    ctype = COMBAT_FIREDAMAGE,     eff = CONST_ME_FIREAREA,     dist = CONST_ANI_BURSTARROW,  area = AREA_3X3, min = 0, max = -150, needTarget = true },
	{ name = "bolt",               ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_BOLT,       blockArmor = true, needTarget = true },
	{ name = "arrow",              ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_ARROW,      blockArmor = true, needTarget = true },
	{ name = "spear",              ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SPEAR,      blockArmor = true, needTarget = true },
	{ name = "throwing knife",     ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_THROWINGKNIFE, blockArmor = true, needTarget = true },
	{ name = "throwing star",      ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_THROWINGSTAR,  blockArmor = true, needTarget = true },
	{ name = "small stone",        ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLSTONE, blockArmor = true, needTarget = true },
	{ name = "large rock",         ctype = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_LARGEROCK,  blockArmor = true, needTarget = true },
}

for idx, def in ipairs(MONSTER_SPELLS) do
	local combat = Combat()
	if def.ctype and def.ctype ~= COMBAT_NONE then
		combat:setParameter(COMBAT_PARAM_TYPE, def.ctype)
	end
	if def.eff then
		combat:setParameter(COMBAT_PARAM_EFFECT, def.eff)
	end
	if def.dist then
		combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.dist)
	end
	if def.blockArmor then
		combat:setParameter(COMBAT_PARAM_BLOCKARMOR, true)
	end
	if def.createItem then
		combat:setParameter(COMBAT_PARAM_CREATEITEM, def.createItem)
	end
	if def.aggressive == false then
		combat:setParameter(COMBAT_PARAM_AGGRESSIVE, false)
	end
	if def.min and def.max then
		-- Use COMBAT_FORMULA_LEVELMAGIC (matching Aries 0.4) so Combat::getCombatDamage
		-- checks Monster::getCombatValues(min, max) first instead of overwriting boss damage.
		combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, 0, def.min, 0, def.max)
	end
	if def.area then
		combat:setArea(createCombatArea(def.area))
	end
	if def.paralyze then
		local cond = Condition(CONDITION_PARALYZE)
		cond:setParameter(CONDITION_PARAM_TICKS, 20000)
		cond:setParameter(CONDITION_PARAM_SPEED, def.paralyze)
		combat:addCondition(cond)
	end
	if def.drunk then
		local cond = Condition(CONDITION_DRUNK)
		cond:setParameter(CONDITION_PARAM_TICKS, def.drunk)
		combat:addCondition(cond)
	end
	if def.poisonDot then
		local cond = Condition(CONDITION_POISON)
		cond:setParameter(CONDITION_PARAM_DELAYED, true)
		cond:addDamage(10, 3000, -20)
		combat:addCondition(cond)
	end

	local spell = Spell("instant")
	function spell.onCastSpell(creature, variant)
		return combat:execute(creature, variant)
	end

	spell:name(def.name)
	spell:words("###otm_" .. def.name:lower():gsub("%s+", "_"))
	spell:group(def.aggressive == false and "healing" or "attack")
	spell:needLearn(true)
	if def.dir then
		spell:needDirection(true)
	end
	if def.needTarget then
		spell:needTarget(true)
	end
	if def.aggressive == false then
		spell:isAggressive(false)
		spell:isSelfTarget(true)
	end
	spell:register()
end
