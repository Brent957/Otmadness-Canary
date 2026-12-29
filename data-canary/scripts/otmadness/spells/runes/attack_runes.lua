-- OtMadness Custom Attack & Utility Runes (RevScriptSys)
-- Ported from Aries 0.4: cod, ehur, aod, fod, Icicle, lmm, hmm, combustion, drunk, tauntrune, elim

local MAGES = OtMadness.VocGroups.MAGES
local KNIGHTS = OtMadness.VocGroups.KNIGHTS
local PALADINS = OtMadness.VocGroups.PALADINS
local GANGSTERS = OtMadness.VocGroups.GANGSTERS

-- Helper for OtMadness level-scaled crit runes (crit = level / 50000)
local function registerCritRune(def)
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, def.combatType)
	combat:setParameter(COMBAT_PARAM_EFFECT, def.effect)
	if def.distEffect then
		combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.distEffect)
	end
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, def.mina, def.minb, def.maxa, def.maxb)

	local rune = Spell("rune")
	local critDiv = def.critDiv or 50000
	local normalHits = def.normalHits or 1
	local critHits = def.critHits or 2
	local critText = def.critText or "Critical"

	function rune.onCastSpell(creature, variant, isHotkey)
		local player = creature:getPlayer()
		local hits = normalHits
		if player then
			local critChance = player:getLevel() / critDiv
			if math.random(0, 100) <= critChance then
				player:say(critText, TALKTYPE_MONSTER_SAY)
				hits = critHits
			end
		end
		local ok = false
		for _ = 1, hits do
			ok = combat:execute(creature, variant)
		end
		return ok
	end

	rune:id(def.spellId)
	rune:name(def.name)
	rune:group("attack")
	rune:runeId(def.runeId)
	rune:level(def.level or 0)
	rune:magicLevel(def.magicLevel or 1)
	rune:mana(def.mana or 0)
	rune:charges(def.charges or 1)
	rune:allowFarUse(def.allowFarUse ~= false)
	rune:needTarget(def.needTarget or false)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	OtMadness.applySpellVocations(rune, def.vocs)
	rune:register()
end

-- 1. Circle of Death (2263) - Mages + Gangsters
registerCritRune({
	spellId = 210,
	name = "Circle of Death",
	runeId = 3150,
	level = 49999,
	magicLevel = 20,
	mana = 50000,
	combatType = COMBAT_PHYSICALDAMAGE,
	effect = CONST_ME_MORTAREA,
	distEffect = CONST_ANI_SUDDENDEATH,
	mina = -3.9, minb = 0, maxa = -3.9, maxb = 0,
	vocs = OtMadness.mergeVocIds(MAGES, GANGSTERS),
})

-- 2. Knights Circle of Death (2295) - Knights + Gangsters
registerCritRune({
	spellId = 211,
	name = "Knights Circle of Death",
	runeId = 3182,
	level = 50000,
	magicLevel = 9,
	mana = 50000,
	allowFarUse = false,
	combatType = COMBAT_PHYSICALDAMAGE,
	effect = CONST_ME_HITAREA,
	distEffect = CONST_ANI_WHIRLWINDCLUB,
	mina = -3.1, minb = 0, maxa = -3.1, maxb = 0,
	vocs = OtMadness.mergeVocIds(KNIGHTS, GANGSTERS),
})

-- 3. Arrow of Death (2303) - Paladins + Gangsters
registerCritRune({
	spellId = 212,
	name = "Arrow of Death",
	runeId = 3190,
	level = 50000,
	magicLevel = 15,
	mana = 50000,
	combatType = COMBAT_PHYSICALDAMAGE,
	effect = CONST_ME_HOLYDAMAGE,
	distEffect = CONST_ANI_FLASHARROW,
	mina = -3.1, minb = 0, maxa = -3.1, maxb = 0,
	vocs = OtMadness.mergeVocIds(PALADINS, OtMadness.VocGroups.GANGSTER_CORE),
})

-- 4. Cake of Death (2279) - 2 hits normal, 25 hits on "~OWNED~" crit
registerCritRune({
	spellId = 213,
	name = "Cake of Death",
	runeId = 3166,
	level = 0,
	magicLevel = 5,
	mana = 50000,
	combatType = COMBAT_PHYSICALDAMAGE,
	effect = CONST_ME_CAKE,
	distEffect = CONST_ANI_SNOWBALL,
	mina = -3.9, minb = 0, maxa = -3.9, maxb = 0,
	normalHits = 2,
	critHits = 25,
	critText = "~OWNED~",
})

-- 5. Fragment Runes: Ice Fragment (2271), Flame Fragment (2287), Energy Fragment (2311)
do
	local FRAGMENTS = {
		{
			spellId = 214, name = "Ice Fragment", runeId = 3158, level = 10000, ml = 5,
			ctype = COMBAT_ICEDAMAGE, eff = CONST_ME_ICEATTACK, dist = CONST_ANI_SMALLICE,
			vocs = OtMadness.mergeVocIds(MAGES, PALADINS, GANGSTERS),
		},
		{
			spellId = 215, name = "Flame Fragment", runeId = 3174, level = 10000, ml = 1,
			ctype = COMBAT_FIREDAMAGE, eff = CONST_ME_HITBYFIRE, dist = CONST_ANI_FIRE,
			vocs = OtMadness.mergeVocIds(KNIGHTS, GANGSTERS),
		},
		{
			spellId = 216, name = "Energy Fragment", runeId = 3198, level = 10000, ml = 4,
			ctype = COMBAT_ENERGYDAMAGE, eff = CONST_ME_ENERGYAREA, dist = CONST_ANI_ENERGY,
			vocs = OtMadness.mergeVocIds(PALADINS, GANGSTERS),
		},
	}

	for _, f in ipairs(FRAGMENTS) do
		local combat = Combat()
		combat:setParameter(COMBAT_PARAM_TYPE, f.ctype)
		combat:setParameter(COMBAT_PARAM_EFFECT, f.eff)
		combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, f.dist)
		combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0)

		local rune = Spell("rune")
		function rune.onCastSpell(creature, variant, isHotkey)
			return combat:execute(creature, variant)
		end

		rune:id(f.spellId)
		rune:name(f.name)
		rune:group("attack")
		rune:runeId(f.runeId)
		rune:level(f.level)
		rune:magicLevel(f.ml)
		rune:charges(1)
		rune:allowFarUse(true)
		rune:cooldown(1000)
		rune:groupCooldown(1000)
		OtMadness.applySpellVocations(rune, f.vocs)
		rune:register()
	end
end

-- 6. Combustion Rune (2270) - Fire damage + heavy burn DoT
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, COMBAT_FIREDAMAGE)
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, CONST_ANI_FIRE)
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.3, -30, -1.7, 0)

	local cond = Condition(CONDITION_FIRE)
	cond:setParameter(CONDITION_PARAM_DELAYED, true)
	cond:addDamage(5, 3000, -25)
	cond:addDamage(1, 5000, -666)
	combat:addCondition(cond)

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(217)
	rune:name("Combustion")
	rune:group("attack")
	rune:runeId(3157)
	rune:level(10)
	rune:magicLevel(20)
	rune:charges(1)
	rune:allowFarUse(true)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

-- 7. Drunk Rune (2267) - 3x3 area drunk status
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_RED)
	combat:setArea(createCombatArea({ { 1, 1, 1 }, { 1, 3, 1 }, { 1, 1, 1 } }))

	local cond = Condition(CONDITION_DRUNK)
	cond:setParameter(CONDITION_PARAM_TICKS, 20000)
	combat:addCondition(cond)

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(218)
	rune:name("Dnk")
	rune:group("attack")
	rune:runeId(3154)
	rune:level(10)
	rune:magicLevel(20)
	rune:charges(1)
	rune:allowFarUse(true)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end

-- 8. Taunt Rune (2264) - Challenges creatures at target tile
do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_MAGIC_RED)
	combat:setArea(createCombatArea({
		{ 0, 0, 0, 0, 0 },
		{ 0, 0, 0, 0, 0 },
		{ 0, 0, 3, 0, 0 },
		{ 0, 0, 0, 0, 0 },
		{ 0, 0, 0, 0, 0 },
	}))

	function onTargetCreatureTauntRune(creature, target)
		return doChallengeCreature(creature, target)
	end
	combat:setCallback(CALLBACK_PARAM_TARGETCREATURE, "onTargetCreatureTauntRune")

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		return combat:execute(creature, variant)
	end

	rune:id(219)
	rune:name("Taunt")
	rune:group("support")
	rune:runeId(3151)
	rune:level(0)
	rune:magicLevel(1)
	rune:charges(69)
	rune:allowFarUse(true)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	OtMadness.applySpellVocations(rune, OtMadness.mergeVocIds(KNIGHTS, GANGSTERS))
	rune:register()
end

-- 9. Elimination Rune (2298) - Level 500k 11-stage animated shockwave
do
	local STAGES = {
		{
			area = {
				{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0 },
				{ 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0 },
				{ 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0 },
				{ 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0 },
				{ 1, 1, 0, 0, 0, 3, 0, 0, 0, 1, 1 },
				{ 0, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0 },
				{ 0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 0 },
				{ 0, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0 },
				{ 0, 0, 0, 1, 1, 1, 1, 1, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
			},
			delays = { 0, 200, 400, 600, 800, 1000, 1200, 1400, 1600, 1800, 2000 },
		},
		{
			area = {
				{ 0, 0, 1, 0, 0 },
				{ 0, 1, 0, 1, 0 },
				{ 1, 0, 3, 0, 1 },
				{ 0, 1, 0, 1, 0 },
				{ 0, 0, 1, 0, 0 },
			},
			delays = { 1200, 1400, 1600, 1800, 2000 },
		},
		{
			area = {
				{ 0, 1, 0 },
				{ 1, 3, 1 },
				{ 0, 1, 0 },
			},
			delays = { 2200, 3500, 3600 },
		},
		{
			area = { { 3 } },
			delays = { 2500, 3000 },
		},
		{
			area = {
				{ 0, 0, 1, 0, 0 },
				{ 0, 0, 0, 0, 0 },
				{ 1, 0, 3, 0, 1 },
				{ 0, 0, 0, 0, 0 },
				{ 0, 0, 1, 0, 0 },
			},
			delays = { 3600, 3700 },
		},
		{
			area = {
				{ 0, 0, 0, 1, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0 },
				{ 1, 0, 0, 3, 0, 0, 1 },
				{ 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 1, 0, 0, 0 },
			},
			delays = { 3700, 3800 },
		},
		{
			area = {
				{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 1, 0, 0, 0, 3, 0, 0, 0, 1 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 1, 0, 0, 0, 0 },
			},
			delays = { 3800, 3900 },
		},
		{
			area = {
				{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 1, 0, 0, 0, 0, 3, 0, 0, 0, 0, 1 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0 },
			},
			delays = { 3900, 4000 },
		},
		{
			area = {
				{ 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 1, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 1 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0 },
			},
			delays = { 4000, 4100 },
		},
		{
			area = {
				{ 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 1, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 1 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0 },
				{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0 },
			},
			delays = { 4100, 4200 },
		},
	}

	local stageCombats = {}
	for i, st in ipairs(STAGES) do
		local c = Combat()
		c:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
		c:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
		c:setFormula(COMBAT_FORMULA_LEVELMAGIC, -1.0, -180, -1.0, -180)
		c:setArea(createCombatArea(st.area))

		-- Dedicated monster combat so delayed addEvent waves are not hijacked by
		-- Hades's ultimate healing defense overwriting minCombatValue/maxCombatValue.
		local mc = Combat()
		mc:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
		mc:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_FIREAREA)
		mc:setFormula(COMBAT_FORMULA_DAMAGE, -5000000, 0, -6000000, 0)
		mc:setArea(createCombatArea(st.area))

		stageCombats[i] = { combat = c, monsterCombat = mc, delays = st.delays }
	end

	local function runStage(creatureId, combatObj, variant)
		local creature = Creature(creatureId)
		if creature then
			combatObj:execute(creature, variant)
		end
	end

	local rune = Spell("rune")
	function rune.onCastSpell(creature, variant, isHotkey)
		local cid = creature:getId()
		local isMonster = not creature:isPlayer()
		for _, st in ipairs(stageCombats) do
			local combatObj = isMonster and st.monsterCombat or st.combat
			for _, delay in ipairs(st.delays) do
				if delay == 0 then
					combatObj:execute(creature, variant)
				else
					addEvent(runStage, delay, cid, combatObj, variant)
				end
			end
		end
		return true
	end

	rune:id(220)
	rune:name("elimination")
	rune:group("attack")
	rune:runeId(3185)
	rune:level(500000)
	rune:magicLevel(1)
	rune:charges(1)
	rune:allowFarUse(true)
	rune:cooldown(1000)
	rune:groupCooldown(1000)
	rune:register()
end
