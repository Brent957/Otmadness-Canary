-- OtMadness Custom Wands, Staves & Gangster Rods (RevScriptSys)
-- Ported from Aries 0.4 data/weapons/weapons.xml + scripts/*wand*.lua

local MAGES = OtMadness.VocGroups.MAGES
local GANGSTERS = OtMadness.VocGroups.GANGSTERS
local GANGSTER_CORE = OtMadness.VocGroups.GANGSTER_CORE
local MAGES_AND_GANGSTERS = OtMadness.mergeVocIds(MAGES, GANGSTERS)
local MAGES_AND_GANGSTER_CORE = OtMadness.mergeVocIds(MAGES, GANGSTER_CORE)

local WANDS = {
	-- Tiered Mage + Gangster Wands
	{ id = 3074, level = 1,      min = 300,      max = 500,      type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- caveman wand
	{ id = 7424, level = 100,    min = 1200,     max = 1500,     type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- mad staff
	{ id = 7429, level = 200,    min = 2000,     max = 5000,     type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- kings staff
	{ id = 3065, level = 500,    min = 5000,     max = 10000,    type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- dragon slayers staff
	{ id = 7410, level = 1000,   min = 10000,    max = 20000,    type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- bling bling staff
	{ id = 7387, level = 5000,   min = 20000,    max = 40000,    type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREAREA,     vocs = MAGES_AND_GANGSTERS }, -- gladiators staff
	{ id = 7430, level = 10000,  min = 900000,   max = 1000000,  type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_FIRE,        eff = CONST_ME_EXPLOSIONHIT, vocs = MAGES_AND_GANGSTERS }, -- demon slayers staff
	{ id = 7451, level = 25000,  min = 4200000,  max = 4600000,  type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_ENERGY,      eff = CONST_ME_PURPLEENERGY, vocs = MAGES },               -- lightning lords staff
	{ id = 3343, level = 100000, min = 6100000,  max = 6300000,  type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLEARTH,  eff = CONST_ME_CARNIPHILA,   vocs = MAGES },               -- assassins staff
	{ id = 3067, level = 200000, min = 10100000, max = 10900000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLICE,    eff = CONST_ME_ICEATTACK,    vocs = MAGES },               -- ice kings staff
	{ id = 7379, level = 300000, min = 13500000, max = 14000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREATTACK,   vocs = MAGES },               -- inferno staff
	{ id = 3341, level = 777777, min = 27000000, max = 28000000, type = COMBAT_ICEDAMAGE,      dist = CONST_ANI_ICE,         eff = CONST_ME_ICETORNADO,   vocs = MAGES },               -- archmages staff
	{ id = 8092, level = 777777, min = 47000000, max = 48000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_HEARTS,      vocs = MAGES_AND_GANGSTER_CORE }, -- heras wand (legacy 8264)

	-- Gangster Exclusive High-Tier Wands
	{ id = 5809, level = 25000,  min = 4200000,  max = 4600000,  type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_ENERGY,      eff = CONST_ME_PURPLEENERGY, vocs = GANGSTERS }, -- lightning lords soul stone
	{ id = 3492, level = 100000, min = 6100000,  max = 6300000,  type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLEARTH,  eff = CONST_ME_CARNIPHILA,   vocs = GANGSTERS }, -- assassins death worm
	{ id = 6536, level = 200000, min = 10100000, max = 10900000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLICE,    eff = CONST_ME_ICEATTACK,    vocs = GANGSTERS }, -- Ice Kings Frozen Tear
	{ id = 6499, level = 300000, min = 13500000, max = 14000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_FIREATTACK,   vocs = GANGSTERS }, -- essence of inferno
	{ id = 4837, level = 777777, min = 27000000, max = 28000000, type = COMBAT_ICEDAMAGE,      dist = CONST_ANI_ICE,         eff = CONST_ME_ICETORNADO,   vocs = GANGSTERS }, -- archmages ice shard
	{ id = 5668, level = 50000,  min = 11000000, max = 12000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SUDDENDEATH, eff = CONST_ME_SLEEP,        vocs = GANGSTERS }, -- Shit Fucker Upper

	-- Custom / Donator Wands
	{ id = 3047, level = 50000,  min = 11000000, max = 12000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_EXPLOSION,   eff = CONST_ME_EXPLOSIONAREA, vocs = MAGES },         -- Tina's Magic Queefer
	{ id = 3046, level = 50000,  min = 11000000, max = 12000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_EXPLOSION,   eff = CONST_ME_EXPLOSIONAREA, vocs = MAGES },         -- Tina's Magic Queefer
	{ id = 3068, level = 50000,  min = 11000000, max = 12000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_SMALLHOLY,   eff = CONST_ME_BIGCLOUDS,     vocs = MAGES },         -- The Great Mootoo's Wand Of Chaos
	{ id = 3072, level = 50000,  min = 11000000, max = 12000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_POISON,      eff = CONST_ME_BIGPLANTS,     vocs = MAGES },         -- Legendary Oblivion-Wand of ZOMGNAOWAI
	{ id = 3066, level = 777777, min = 27000000, max = 28000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_POISON,      eff = CONST_ME_POISONAREA,    vocs = GANGSTER_CORE }, -- Xen-Rod
	{ id = 3075, level = 25000,  min = 27000000, max = 28000000, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_FIRE,        eff = CONST_ME_HITBYFIRE,     vocs = MAGES },         -- Xen-Staff

	-- Special Multi-Hit GOD/Gangster Wand (Glorita's Heart - dedluv.lua)
	{ id = 2393, level = 1000000, min = 99999999, max = 99999999, type = COMBAT_PHYSICALDAMAGE, dist = CONST_ANI_DEATH, eff = CONST_ME_HEARTS, hits = 18, scaleMl = -50, vocs = GANGSTER_CORE },
}

for _, def in ipairs(WANDS) do
	local combat = Combat()
	combat:setParameter(COMBAT_PARAM_TYPE, def.type)
	combat:setParameter(COMBAT_PARAM_DISTANCEEFFECT, def.dist)
	-- Canary does not define ORIGIN_WAND (nil resolves to ORIGIN_NONE, which skips onHealthChange/damage boosts)
	combat:setOrigin(ORIGIN_SPELL)
	if def.eff then
		combat:setParameter(COMBAT_PARAM_EFFECT, def.eff)
	end
	combat:setFormula(COMBAT_FORMULA_LEVELMAGIC, def.scaleMl or 0, -def.min, def.scaleMl or 0, -def.max)

	local hits = def.hits or 1
	local weapon = Weapon(WEAPON_WAND)
	weapon:id(def.id)
	weapon:level(def.level)
	weapon:mana(0)
	weapon:range(def.range or 4)
	weapon:wieldUnproperly(true)
	OtMadness.applyWeaponVocations(weapon, def.vocs)

	function weapon.onUseWeapon(player, variant)
		local ok = false
		for _ = 1, hits do
			ok = combat:execute(player, variant)
		end
		return ok
	end

	weapon:register()
end
