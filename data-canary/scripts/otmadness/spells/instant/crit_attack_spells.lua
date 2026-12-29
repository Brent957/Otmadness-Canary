-- OtMadness Custom & Level-Crit Instant Attack Spells (RevScriptSys)
-- Preserves Aries 0.4 level-scaled Critical hit mechanic (crit = level / 15000 -> 2x damage)

local SORCS = OtMadness.VocGroups.SORCERERS
local DRUIDS = OtMadness.VocGroups.DRUIDS
local PALADINS = OtMadness.VocGroups.PALADINS
local KNIGHTS = OtMadness.VocGroups.KNIGHTS
local MAGES = OtMadness.VocGroups.MAGES
local GANGSTERS = OtMadness.VocGroups.GANGSTERS
local LEGACY = { 52 }

local AREA_EXORI_MAS = {
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 1, 1, 1, 3, 1, 1, 1 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
}

local AREA_3X3 = {
	{ 1, 1, 1 },
	{ 1, 2, 1 },
	{ 1, 1, 1 },
}

local AREA_WAVE_5 = {
	{ 1, 1, 1 },
	{ 1, 1, 1 },
	{ 1, 1, 1 },
	{ 0, 1, 0 },
	{ 0, 3, 0 },
}

local AREA_ARROW_SHOWER = {
	{ 0, 0, 0, 0, 0 },
	{ 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 0 },
	{ 0, 1, 1, 1, 0 },
	{ 0, 0, 3, 0, 0 },
}

local AREA_POISON_BEAM = {
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 1, 0 },
	{ 0, 3, 0 },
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

local AREA_HOLY_LIGHT = {
	{ 0, 0, 1, 1, 1, 0, 0 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 1, 1, 1, 3, 1, 1, 1 },
	{ 1, 1, 1, 1, 1, 1, 1 },
	{ 0, 1, 1, 1, 1, 1, 0 },
	{ 0, 0, 1, 1, 1, 0, 0 },
}

local function registerAttackSpell(def)
	local normal = Combat()
	normal:setParameter(COMBAT_PARAM_TYPE, def.ctype)
	normal:setParameter(COMBAT_PARAM_EFFECT, def.effect)
	if def.distEffect then
		normal:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.distEffect)
	end
	normal:setFormula(COMBAT_FORMULA_LEVELMAGIC, def.mina, def.minb, def.maxa, def.maxb)
	if def.area then
		normal:setArea(createCombatArea(def.area))
	end

	local critCombat = nil
	if def.crit then
		critCombat = Combat()
		critCombat:setParameter(COMBAT_PARAM_TYPE, def.ctype)
		critCombat:setParameter(COMBAT_PARAM_EFFECT, def.effect)
		if def.distEffect then
			critCombat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.distEffect)
		end
		critCombat:setFormula(COMBAT_FORMULA_LEVELMAGIC, def.mina * 2, def.minb, def.maxa * 2, def.maxb)
		if def.area then
			critCombat:setArea(createCombatArea(def.area))
		end
	end

	local spell = Spell("instant")
	local sayText = def.sayText

	local isExoriFlam = (def.words == "exori flam")
	function spell.onCastSpell(creature, variant)
		if isExoriFlam and OtMadness and OtMadness.tryMeltIceWall then
			OtMadness.tryMeltIceWall(creature:getPlayer())
		end
		if sayText then
			creature:say(sayText, TALKTYPE_MONSTER_SAY)
		end
		if critCombat then
			local player = creature:getPlayer()
			if player and math.random(0, 100) <= (player:getLevel() / 15000) then
				player:say("Critical", TALKTYPE_MONSTER_SAY)
				return critCombat:execute(creature, variant)
			end
		end
		return normal:execute(creature, variant)
	end

	spell:id(def.id)
	spell:name(def.name)
	spell:words(def.words)
	spell:group("attack")
	spell:level(def.level or 0)
	spell:magicLevel(def.ml or 0)
	spell:mana(def.mana or 0)
	spell:isPremium(def.prem or false)
	if def.needDirection then
		spell:needDirection(true)
	end
	if def.casterTargetOrDir then
		spell:needCasterTargetOrDirection(true)
		spell:range(def.range or 3)
	end
	if def.selfTarget then
		spell:isSelfTarget(true)
	end
	spell:cooldown(1000)
	spell:groupCooldown(1000)
	OtMadness.applySpellVocations(spell, def.vocs)
	spell:register()
end

local SPELLS = {
	-- Knight Crit AoE Spells
	{
		id = 106, name = "Exori Mas", words = "exori mas", level = 40, ml = 5, mana = 1000, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_GROUNDSHAKER, area = AREA_EXORI_MAS,
		mina = -0.6, minb = -35, maxa = -1.3, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(KNIGHTS, GANGSTERS),
	},
	{
		id = 105, name = "Super Berserk", words = "exori gran", level = 70, ml = 5, mana = 1500, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_HITAREA, area = AREA_3X3,
		mina = -1.3, minb = -65, maxa = -1.8, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(KNIGHTS, GANGSTERS),
	},

	-- Strike Spells (Crit-enabled)
	{
		id = 87, name = "Force Strike", words = "exori mort", level = 11, ml = 2, mana = 20, prem = true,
		casterTargetOrDir = true, ctype = COMBAT_DEATHDAMAGE, effect = CONST_ME_MORTAREA, distEffect = CONST_ANI_DEATH,
		mina = -0.4, minb = -30, maxa = -0.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS, LEGACY),
	},
	{
		id = 89, name = "Flame Strike", words = "exori flam", level = 12, ml = 3, mana = 20, prem = true,
		casterTargetOrDir = true, ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_FIREATTACK, distEffect = CONST_ANI_FIRE,
		mina = -0.4, minb = -30, maxa = -0.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS, LEGACY),
	},
	{
		id = 113, name = "Terra Strike", words = "exori tera", level = 13, ml = 2, mana = 20, prem = true,
		casterTargetOrDir = true, ctype = COMBAT_EARTHDAMAGE, effect = CONST_ME_CARNIPHILA, distEffect = CONST_ANI_SMALLEARTH,
		mina = -0.4, minb = -32, maxa = -0.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS),
	},
	{
		id = 112, name = "Ice Strike", words = "exori frigo", level = 15, ml = 2, mana = 20, prem = true,
		casterTargetOrDir = true, ctype = COMBAT_ICEDAMAGE, effect = CONST_ME_ICEATTACK, distEffect = CONST_ANI_SMALLICE,
		mina = -0.4, minb = -30, maxa = -0.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS),
	},
	{
		id = 122, name = "Holy Strike", words = "exori san", level = 40, ml = 2, mana = 20, prem = true,
		casterTargetOrDir = true, ctype = COMBAT_HOLYDAMAGE, effect = CONST_ME_HOLYDAMAGE, distEffect = CONST_ANI_SMALLHOLY,
		mina = -0.4, minb = -30, maxa = -0.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(PALADINS, GANGSTERS),
	},

	-- Wave & Beam Spells (Crit-enabled + Custom OtMadness Waves)
	{
		id = 13, name = "Energy Wave", words = "exevo vis hur", level = 38, ml = 20, mana = 250,
		needDirection = true, ctype = COMBAT_ENERGYDAMAGE, effect = CONST_ME_ENERGYAREA, area = AREA_WAVE_5,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(SORCS, GANGSTERS),
	},
	{
		id = 230, name = "Holy Wave", words = "exevo san hur", level = 38, ml = 5, mana = 250,
		needDirection = true, ctype = COMBAT_HOLYDAMAGE, effect = CONST_ME_HOLYAREA, area = AREA_WAVE_5,
		mina = -1.1, minb = -30, maxa = -1.5, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(PALADINS, GANGSTERS),
	},
	{
		id = 231, name = "Arrow Shower", words = "arrow shower", level = 1000, ml = 15, mana = 250,
		needDirection = true, ctype = COMBAT_HOLYDAMAGE, effect = CONST_ME_HOLYDAMAGE, area = AREA_ARROW_SHOWER,
		mina = -1.3, minb = -30, maxa = -1.8, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(PALADINS, GANGSTERS),
	},
	{
		id = 232, name = "Death Wave", words = "exevo mort hur", level = 38, ml = 20, mana = 250,
		needDirection = true, ctype = COMBAT_DEATHDAMAGE, effect = CONST_ME_MORTAREA, area = AREA_WAVE_5,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(SORCS, GANGSTERS, LEGACY),
	},
	{
		id = 121, name = "Ice Wave", words = "exevo frigo hur", level = 18, ml = 15, mana = 220,
		needDirection = true, ctype = COMBAT_ICEDAMAGE, effect = CONST_ME_ICEAREA, area = AREA_WAVE_5,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(DRUIDS, GANGSTERS),
	},
	{
		id = 19, name = "Fire Wave", words = "exevo flam hur", level = 18, ml = 7, mana = 80,
		needDirection = true, ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_FIREAREA, area = AREA_WAVE_5,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(SORCS, GANGSTERS, LEGACY),
	},
	{
		id = 120, name = "Terra Wave", words = "exevo tera hur", level = 38, ml = 20, mana = 250,
		needDirection = true, ctype = COMBAT_EARTHDAMAGE, effect = CONST_ME_SMALLPLANTS, area = AREA_WAVE_5,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(DRUIDS, GANGSTERS),
	},
	{
		id = 233, name = "Poison Beam", words = "poison beam", level = 20, ml = 10000, mana = 100,
		needDirection = true, ctype = COMBAT_EARTHDAMAGE, effect = CONST_ME_YELLOW_RINGS, area = AREA_POISON_BEAM,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0, crit = false,
		vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS),
	},

	-- Ultimate AoE Spells (Crit-enabled)
	{
		id = 124, name = "Holy Light", words = "exevo mas san", level = 50, ml = 8, mana = 180,
		selfTarget = true, ctype = COMBAT_HOLYDAMAGE, effect = CONST_ME_HOLYAREA, area = AREA_HOLY_LIGHT,
		mina = -1.1, minb = -30, maxa = -1.9, maxb = 0, crit = true,
		vocs = OtMadness.mergeVocIds(PALADINS, GANGSTERS),
	},
	{
		id = 56, name = "Wrath of Nature", words = "exevo gran mas tera", level = 50, ml = 25, mana = 770,
		selfTarget = true, ctype = COMBAT_EARTHDAMAGE, effect = CONST_ME_SMALLPLANTS, area = AREA_DIAMOND_11,
		mina = -1.9, minb = -150, maxa = -2.5, maxb = -150, crit = true,
		vocs = OtMadness.mergeVocIds(DRUIDS, GANGSTERS),
	},
	{
		id = 119, name = "Rage of the Skies", words = "exevo gran mas vis", level = 60, ml = 25, mana = 650, prem = true,
		selfTarget = true, ctype = COMBAT_ENERGYDAMAGE, effect = CONST_ME_BIGCLOUDS, area = AREA_DIAMOND_11,
		mina = -1.9, minb = -150, maxa = -2.5, maxb = -150, crit = true,
		vocs = OtMadness.mergeVocIds(SORCS, GANGSTERS),
	},
	{
		id = 24, name = "Hell's Core", words = "exevo gran mas flam", level = 500, ml = 40, mana = 650, prem = true,
		selfTarget = true, ctype = COMBAT_FIREDAMAGE, effect = CONST_ME_FIREAREA, area = AREA_DIAMOND_11,
		mina = -2.3, minb = -180, maxa = -3.2, maxb = -180, crit = true,
		vocs = OtMadness.mergeVocIds(SORCS, GANGSTERS),
	},
	{
		id = 118, name = "Eternal Winter", words = "exevo gran mas frigo", level = 500, ml = 40, mana = 1200, prem = true,
		selfTarget = true, ctype = COMBAT_ICEDAMAGE, effect = CONST_ME_ICETORNADO, area = AREA_DIAMOND_11,
		mina = -2.3, minb = -180, maxa = -3.2, maxb = -180, crit = true,
		vocs = OtMadness.mergeVocIds(DRUIDS, GANGSTERS),
	},

	-- High-ML "2" Series Custom Spells (ml 999)
	{
		id = 234, name = "ICE Strike2", words = "exori frigo2", level = 15, ml = 999, mana = 20, prem = true,
		casterTargetOrDir = true, range = 7, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_ICEATTACK, distEffect = CONST_ANI_SMALLICE,
		mina = -0.8, minb = -30, maxa = -1.0, maxb = 0,
	},
	{
		id = 235, name = "Holy Light2", words = "exevo mas san2", level = 50, ml = 999, mana = 180,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_HOLYAREA, area = AREA_HOLY_LIGHT,
		mina = -2.2, minb = -30, maxa = -3.8, maxb = 0,
	},
	{
		id = 236, name = "eternal winter2", words = "exevo gran mas frigo2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_ICETORNADO, area = AREA_DIAMOND_11,
		mina = -4.6, minb = -180, maxa = -6.4, maxb = -180,
	},
	{
		id = 237, name = "ICE wave2", words = "exevo frigo hur2", level = 15, ml = 999, mana = 20, prem = true,
		needDirection = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_ICEAREA, area = AREA_WAVE_5,
		mina = -2.6, minb = -30, maxa = -3.4, maxb = 0,
	},
	{
		id = 238, name = "hell core2", words = "exevo gran mas flam2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_FIREAREA, area = AREA_DIAMOND_11,
		mina = -4.6, minb = -180, maxa = -6.4, maxb = -180,
	},
	{
		id = 239, name = "berserk2", words = "exori2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_HITAREA, area = AREA_3X3,
		mina = -2.6, minb = -65, maxa = -3.6, maxb = 0,
	},
	{
		id = 240, name = "ultimate explosion2", words = "exevo gran mas vis2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_BIGCLOUDS, area = AREA_DIAMOND_11,
		mina = -3.8, minb = -150, maxa = -5.0, maxb = -150,
	},
	{
		id = 241, name = "won2", words = "wrathofnature2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_SMALLPLANTS, area = AREA_DIAMOND_11,
		mina = -3.8, minb = -150, maxa = -5.0, maxb = -150,
	},
	{
		id = 242, name = "hell2", words = "hell2", level = 15, ml = 999, mana = 20, prem = true,
		selfTarget = true, ctype = COMBAT_PHYSICALDAMAGE, effect = CONST_ME_POISONAREA, area = AREA_DIAMOND_11,
		mina = -1.3, minb = -30, maxa = -1.7, maxb = 0,
		sayText = "This is for you FATHER!!!..",
	},
}

for _, def in ipairs(SPELLS) do
	registerAttackSpell(def)
end
