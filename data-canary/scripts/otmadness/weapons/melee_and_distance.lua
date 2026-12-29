-- OtMadness Custom Melee Weapons & Hand-Held Ranged Weapons (RevScriptSys)
-- Ported from Aries 0.4 data/weapons/weapons.xml + scripts/(melee*|distance|god*|insom|ded).lua

local PALADINS = OtMadness.VocGroups.PALADINS
local PALADINS_AND_GANGSTER = OtMadness.mergeVocIds(PALADINS, OtMadness.VocGroups.GANGSTER_CORE)
local SISSY = OtMadness.VocGroups.SISSY
local NINJA = { 20 }
local ALL_BASE_AND_SISSY = OtMadness.mergeVocIds(OtMadness.VocGroups.ALL_BASE, SISSY)

local VOC_DAMAGE_MULT = {
	[3] = 1.8, [7] = 1.8, [11] = 1.8, [15] = 1.8, [19] = 1.8,
	[50] = 1.5, [60] = 1.5, [61] = 1.5,
}

-- Aries 0.4 config.lua: criticaldamage = {"100", "500"} (100% chance for +500% extra damage = 6x)
local CRITICAL_DAMAGE_MULT = 6.0

local function makeWeaponValueCallback(isRanged)
	return function(player, skill, attack, factor)
		if isRanged then
			skill = math.max(skill, player:getSkillLevel(SKILL_DISTANCE))
		end
		local level = player:getLevel()
		local mult = VOC_DAMAGE_MULT[player:getVocation():getId()] or 1.2
		-- Canary getAttackFactor() returns 1.0 (full attack), 0.75 (balanced), 0.5 (full defense)
		local atkFactor = (factor and factor > 0) and factor or 1.0
		local min = ((level / 5) + (skill * attack * 0.2) + 10) * mult * CRITICAL_DAMAGE_MULT * atkFactor
		local max = ((level / 5) + (skill * attack * 0.3) + 10) * mult * CRITICAL_DAMAGE_MULT * atkFactor
		return -min, -max
	end
end

-- Shared combat builders matching Aries weapon scripts (0.2..0.3 * skill * attack * criticaldamage)
local function buildSkillCombat(combatType, origin, distEff, magicEff, cursed)
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_BLOCKARMOR, true)
	combat:setParameter(COMBAT_PARAM_TYPE, combatType)
	combat:setOrigin(origin)
	if distEff then
		combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, distEff)
	end
	if magicEff then
		combat:setParameter(COMBAT_PARAM_EFFECT, magicEff)
	end
	local cbName = origin == ORIGIN_RANGED and "onGetOtMadnessRangedValues" or "onGetOtMadnessMeleeValues"
	-- Canary getEvent() consumes (nils) the global after binding, so assign before each combat
	_G[cbName] = makeWeaponValueCallback(origin == ORIGIN_RANGED)
	combat:setCallback(CALLBACK_PARAM_SKILLVALUE, cbName)

	if cursed then
		local condition = Condition(CONDITION_CURSED)
		condition:setParameter(CONDITION_PARAM_DELAYED, true)
		condition:addDamage(5, 2000, -50000)
		condition:addDamage(2, 2000, -100000)
		condition:addDamage(1, 2000, -250000)
		combat:addCondition(condition)
	end
	return combat
end

local COMBATS = {
	melee    = { combat = buildSkillCombat(COMBAT_PHYSICALDAMAGE, ORIGIN_MELEE,  nil, nil, false), hits = 1 },
	melee2   = { combat = buildSkillCombat(COMBAT_LIFEDRAIN,      ORIGIN_MELEE,  nil, nil, false), hits = 1 },
	melee3   = { combat = buildSkillCombat(COMBAT_LIFEDRAIN,      ORIGIN_MELEE,  nil, CONST_ME_FIREATTACK, false), hits = 1 },
	godmelee = { combat = buildSkillCombat(COMBAT_PHYSICALDAMAGE, ORIGIN_MELEE,  nil, CONST_ME_MORTAREA, false), hits = 4 },
	distance = { combat = buildSkillCombat(COMBAT_PHYSICALDAMAGE, ORIGIN_RANGED, CONST_ANI_ETHEREALSPEAR, nil, false), hits = 3 },
	godarrow = { combat = buildSkillCombat(COMBAT_PHYSICALDAMAGE, ORIGIN_RANGED, CONST_ANI_HUNTINGSPEAR, CONST_ME_GROUNDSHAKER, false), hits = 4 },
	insom    = { combat = buildSkillCombat(COMBAT_PHYSICALDAMAGE, ORIGIN_RANGED, CONST_ANI_ENCHANTEDSPEAR, CONST_ME_FIREWORK_BLUE, true), hits = 1 },
}

-- Special multi-hit boss/admin weapons (melee4 = Judgement Day, ded = ded in rl)
do
	local c4 = Combat()
	c4:setParameter(COMBAT_PARAM_BLOCKARMOR, true)
	c4:setParameter(COMBAT_PARAM_TYPE, COMBAT_LIFEDRAIN)
	c4:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_HOLYDAMAGE)
	c4:setOrigin(ORIGIN_MELEE)
	c4:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -99999999, -50, -999999999)
	COMBATS.melee4 = { combat = c4, hits = 18 }

	local cDed = Combat()
	cDed:setParameter(COMBAT_PARAM_TYPE, COMBAT_PHYSICALDAMAGE)
	cDed:setParameter(COMBAT_PARAM_EFFECT, CONST_ME_SLEEP)
	cDed:setOrigin(ORIGIN_MELEE)
	cDed:setFormula(COMBAT_FORMULA_LEVELMAGIC, -50, -99999999, -50, -99999999)
	COMBATS.ded = { combat = cDed, hits = 18 }
end

local WEAPONS = {
	-- Caveman (lvl 10)
	{ id = 3271, wtype = WEAPON_SWORD, level = 10,     range = 1, style = "melee" },                                      -- caveman sword
	{ id = 7433, wtype = WEAPON_AXE,   level = 10,     range = 1, style = "melee" },                                      -- caveman axe
	{ id = 7432, wtype = WEAPON_CLUB,  level = 10,     range = 1, style = "melee" },                                      -- caveman mace
	{ id = 3446, wtype = WEAPON_SWORD, level = 10,     range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- caveman bolt

	-- Mad (lvl 100)
	{ id = 7406, wtype = WEAPON_SWORD, level = 100,    range = 1, style = "melee" },                                      -- mad sword
	{ id = 3302, wtype = WEAPON_AXE,   level = 100,    range = 1, style = "melee" },                                      -- mad axe
	{ id = 7415, wtype = WEAPON_CLUB,  level = 100,    range = 1, style = "melee" },                                      -- mad mace
	{ id = 3450, wtype = WEAPON_SWORD, level = 100,    range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- mad bolt

	-- Kings (lvl 200)
	{ id = 3280, wtype = WEAPON_SWORD, level = 200,    range = 1, style = "melee" },                                      -- kings sword
	{ id = 7456, wtype = WEAPON_AXE,   level = 200,    range = 1, style = "melee" },                                      -- kings axe
	{ id = 7431, wtype = WEAPON_CLUB,  level = 200,    range = 1, style = "melee" },                                      -- kings mace
	{ id = 7363, wtype = WEAPON_SWORD, level = 200,    range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- kings bolt

	-- Dragon Slayers (lvl 500)
	{ id = 7405, wtype = WEAPON_SWORD, level = 500,    range = 1, style = "melee" },                                      -- dragon slayers sword
	{ id = 7388, wtype = WEAPON_AXE,   level = 500,    range = 1, style = "melee" },                                      -- dragon slayers axe
	{ id = 7422, wtype = WEAPON_CLUB,  level = 500,    range = 1, style = "melee" },                                      -- dragon slayers mace
	{ id = 6528, wtype = WEAPON_SWORD, level = 500,    range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- dragon slayers bolt

	-- Bling Bling (lvl 1000)
	{ id = 7391, wtype = WEAPON_SWORD, level = 1000,   range = 1, style = "melee" },                                      -- bling bling sword
	{ id = 3331, wtype = WEAPON_AXE,   level = 1000,   range = 1, style = "melee" },                                      -- bling bling axe
	{ id = 3325, wtype = WEAPON_CLUB,  level = 1000,   range = 1, style = "melee" },                                      -- bling bling mace
	{ id = 3447, wtype = WEAPON_SWORD, level = 1000,   range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- bling bling arrow

	-- Gladiators (lvl 5000)
	{ id = 7449, wtype = WEAPON_SWORD, level = 5000,   range = 1, style = "melee" },                                      -- gladiators sword
	{ id = 7411, wtype = WEAPON_AXE,   level = 5000,   range = 1, style = "melee" },                                      -- gladiators axe
	{ id = 7392, wtype = WEAPON_CLUB,  level = 5000,   range = 1, style = "melee" },                                      -- gladiators mace
	{ id = 7364, wtype = WEAPON_SWORD, level = 5000,   range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- gladiators arrow

	-- Demon Slayers (lvl 10000)
	{ id = 7416, wtype = WEAPON_SWORD, level = 10000,  range = 1, style = "melee" },                                      -- demon slayers sword
	{ id = 7419, wtype = WEAPON_AXE,   level = 10000,  range = 1, style = "melee" },                                      -- demon slayers axe
	{ id = 3309, wtype = WEAPON_CLUB,  level = 10000,  range = 1, style = "melee" },                                      -- demon slayers mace
	{ id = 763, wtype = WEAPON_SWORD, level = 10000,  range = 6, style = "distance", vocs = PALADINS_AND_GANGSTER },     -- demon slayers arrow

	-- Lightning Lords (lvl 25000)
	{ id = 7420, wtype = WEAPON_SWORD, level = 25000,  range = 1, style = "melee" },                                      -- lightning lords sword
	{ id = 7454, wtype = WEAPON_AXE,   level = 25000,  range = 1, style = "melee" },                                      -- lightning lords axe
	{ id = 3333, wtype = WEAPON_CLUB,  level = 25000,  range = 1, style = "melee" },                                      -- lightning lords mace
	{ id = 761, wtype = WEAPON_SWORD, level = 25000,  range = 6, style = "distance", vocs = PALADINS },                  -- lightning lords arrow
	{ id = 3310, wtype = WEAPON_CLUB,  level = 25000,  range = 1, style = "melee",    vocs = SISSY },                     -- lightning lords hammer

	-- Assassins (lvl 100000)
	{ id = 6527, wtype = WEAPON_SWORD, level = 100000, range = 1, style = "melee" },                                      -- assassins sword
	{ id = 3303, wtype = WEAPON_AXE,   level = 100000, range = 1, style = "melee" },                                      -- assassins axe
	{ id = 3312, wtype = WEAPON_CLUB,  level = 100000, range = 1, style = "melee" },                                      -- assassins mace
	{ id = 774, wtype = WEAPON_SWORD, level = 100000, range = 6, style = "distance", vocs = PALADINS },                  -- assassins arrow
	{ id = 3304, wtype = WEAPON_CLUB,  level = 100000, range = 1, style = "melee",    vocs = SISSY },                     -- assassins prybar

	-- Ice Kings (lvl 200000)
	{ id = 7407, wtype = WEAPON_SWORD, level = 200000, range = 1, style = "melee" },                                      -- ice kings sword
	{ id = 7455, wtype = WEAPON_AXE,   level = 200000, range = 1, style = "melee" },                                      -- ice kings axe
	{ id = 7450, wtype = WEAPON_CLUB,  level = 200000, range = 1, style = "melee" },                                      -- ice kings mace
	{ id = 762, wtype = WEAPON_SWORD, level = 200000, range = 6, style = "distance", vocs = PALADINS },                  -- ice kings arrow
	{ id = 3061, wtype = WEAPON_CLUB,  level = 200000, range = 1, style = "melee",    vocs = SISSY },                     -- ice kings skull basher

	-- Inferno (lvl 300000)
	{ id = 7402, wtype = WEAPON_SWORD, level = 300000, range = 1, style = "melee" },                                      -- inferno sword
	{ id = 7413, wtype = WEAPON_AXE,   level = 300000, range = 1, style = "melee" },                                      -- inferno axe
	{ id = 7381, wtype = WEAPON_CLUB,  level = 300000, range = 1, style = "melee" },                                      -- inferno mace
	{ id = 7365, wtype = WEAPON_SWORD, level = 300000, range = 6, style = "distance", vocs = PALADINS },                  -- inferno arrow
	{ id = 7437, wtype = WEAPON_CLUB,  level = 300000, range = 1, style = "melee",    vocs = SISSY },                     -- inferno hammer

	-- Archmages (lvl 777777)
	{ id = 7382, wtype = WEAPON_SWORD, level = 777777, range = 1, style = "melee" },                                      -- archmages sword
	{ id = 6553, wtype = WEAPON_AXE,   level = 777777, range = 1, style = "melee" },                                      -- archmages axe
	{ id = 7421, wtype = WEAPON_CLUB,  level = 777777, range = 1, style = "melee" },                                      -- archmages mace
	{ id = 3239, wtype = WEAPON_SWORD, level = 777777, range = 6, style = "distance", vocs = PALADINS },                  -- archmages arrow
	{ id = 7441, wtype = WEAPON_CLUB,  level = 777777, range = 1, style = "melee",    vocs = SISSY },                     -- archmages icecube

	-- God / Olympian (lvl 777777, remapped 8259/8261/8263/8267)
	{ id = 8103, wtype = WEAPON_SWORD, level = 777777, range = 1, style = "godmelee" },                                  -- ares sword (legacy 8267)
	{ id = 8097, wtype = WEAPON_AXE,   level = 777777, range = 1, style = "godmelee" },                                  -- athenas axe (legacy 8261)
	{ id = 8100, wtype = WEAPON_CLUB,  level = 777777, range = 1, style = "godmelee" },                                  -- hephaestus mace (legacy 8259)
	{ id = 8026, wtype = WEAPON_SWORD, level = 777777, range = 6, style = "godarrow", vocs = PALADINS },                 -- artemis arrow (legacy 8263)

	-- Xen / Arch Donator (lvl 777777)
	{ id = 3288, wtype = WEAPON_SWORD, level = 777777, range = 1, style = "melee2" },                                     -- Xen-Sword
	{ id = 3323, wtype = WEAPON_AXE,   level = 777777, range = 1, style = "melee2" },                                     -- Xen-Axe
	{ id = 3340, wtype = WEAPON_CLUB,  level = 777777, range = 1, style = "melee2" },                                     -- Xen-Mace
	{ id = 7409, wtype = WEAPON_CLUB,  level = 777777, range = 1, style = "melee2" },                                     -- Xen-Smasher
	{ id = 7378, wtype = WEAPON_SWORD, level = 777777, range = 6, style = "distance", vocs = PALADINS },                  -- Xen-Spear

	-- Special / Custom Donator Weapons
	{ id = 8104, wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee2", vocs = ALL_BASE_AND_SISSY },       -- Infernal Kings Sword (legacy 8251)
	{ id = 7414,  wtype = WEAPON_CLUB,  level = 50000,   range = 1,  style = "melee2", vocs = ALL_BASE_AND_SISSY },       -- Tina's Bitch Slapper
	{ id = 7435,  wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee2", vocs = ALL_BASE_AND_SISSY },       -- The Great Mootoo's Axe of Destruction
	{ id = 7390,  wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee2", vocs = ALL_BASE_AND_SISSY },       -- Legendary Battle-Sword Of ZOMGNAOWAI
	{ id = 2885,  wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee2", vocs = SISSY },                    -- The Drunken LongSword
	{ id = 2894,  wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee2", vocs = SISSY },                    -- Beer shank
	{ id = 3339,  wtype = WEAPON_SWORD, level = 50000,   range = 1,  style = "melee3", vocs = ALL_BASE_AND_SISSY },       -- Blade of 1000 Sins
	{ id = 7367,  wtype = WEAPON_SWORD, level = 300000,  range = 6,  style = "insom",  vocs = PALADINS_AND_GANGSTER },    -- SleepLess Spear
	{ id = 7427,  wtype = WEAPON_CLUB,  level = 1000,    range = 10, style = "melee4", vocs = NINJA },                    -- Judgement Day
	{ id = 896,  wtype = WEAPON_CLUB,  level = 1000000, range = 10, style = "ded" },                                     -- ded in rl
}

for _, def in ipairs(WEAPONS) do
	local cfg = COMBATS[def.style]
	local weapon = Weapon(def.wtype)
	weapon:id(def.id)
	weapon:level(def.level)
	weapon:mana(0)
	weapon:range(def.range)
	weapon:wieldUnproperly(true)
	OtMadness.applyWeaponVocations(weapon, def.vocs)

	local combat = cfg.combat
	local hits = cfg.hits
	function weapon.onUseWeapon(player, variant)
		local ok = false
		for _ = 1, hits do
			ok = combat:execute(player, variant)
		end
		return ok
	end

	weapon:register()
end
