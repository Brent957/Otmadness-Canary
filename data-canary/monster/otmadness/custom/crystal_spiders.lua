local mType = Game.createMonsterType("Crystal Spiders")
local monster = {}
monster.description = "a crystal spider"
monster.experience = 900
monster.outfit = {
	lookType = 263,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 1250
monster.maxHealth = 1250
monster.race = "undead"
monster.corpse = 7344
monster.speed = 220

monster.raceId = 50005
monster.Bestiary = {
	class = "Vermin",
	race = BESTY_RACE_VERMIN,
	toKill = 250,
	FirstUnlock = 10,
	SecondUnlock = 100,
	CharmsPoints = 15,
	Stars = 1,
	Occurrence = 0,
	Locations = "OtMadness Ice Caves.",
}

monster.changeTarget = { interval = 5000, chance = 8 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 1,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "Screeech!", yell = false },
}

monster.loot = {
	{ id = 829, chance = 3333 },
	{ id = 3031, chance = 100000, maxCount = 95 },
	{ id = 3357, chance = 3333 },
	{ id = 3370, chance = 1428 },
	{ id = 3351, chance = 3555 },
	{ id = 3333, chance = 1111 },
	{ id = 3055, chance = 1222 },
	{ id = 7437, chance = 1777 },
	{ id = 2853, chance = 100000, child = { { id = 7449, chance = 1555 }, { id = 3371, chance = 1000 }, { id = 7364, chance = 1777, maxCount = 7 }, { id = 7290, chance = 1333 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -20, maxDamage = -240 },
	{ name = "combat", type = COMBAT_ICEDAMAGE, interval = 1000, chance = 95, minDamage = -50, maxDamage = -100, range = 7, target = true, effect = CONST_ME_ICEAREA, shootEffect = CONST_ANI_ICE },
	{ name = "speed", interval = 3500, chance = 65, target = true, speed = -600, duration = 20000, effect = CONST_ME_MAGIC_RED },
	{ name = "combat", type = COMBAT_ENERGYDAMAGE, interval = 3000, chance = 75, minDamage = 0, maxDamage = -60, target = true, effect = CONST_ME_ENERGYHIT, shootEffect = CONST_ANI_ENERGY },
	{ name = "haste", interval = 4000, chance = 65 },
}

monster.defenses = {
	defense = 32,
	armor = 27,
}

monster.immunities = {
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
