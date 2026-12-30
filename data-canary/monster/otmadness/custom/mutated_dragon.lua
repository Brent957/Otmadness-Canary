local mType = Game.createMonsterType("mutated dragon")
local monster = {}
monster.description = "a mutated dragon"
monster.experience = 280000
monster.outfit = {
	lookType = 244,
}

monster.health = 350000
monster.maxHealth = 350000
monster.race = "blood"
monster.corpse = 6335
monster.speed = 280

monster.raceId = 50034
monster.Bestiary = {
	class = "Dragon",
	race = BESTY_RACE_DRAGON,
	toKill = 500,
	FirstUnlock = 25,
	SecondUnlock = 250,
	CharmsPoints = 25,
	Stars = 2,
	Occurrence = 0,
	Locations = "OtMadness Hunting Grounds.",
}

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	canPushCreatures = true,
	targetDistance = 1,
	staticAttackChance = 80,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "WAHHHH!", yell = false },
	{ text = "RAAARRR!", yell = false },
	{ text = "GRRRRRR!", yell = false },
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 20 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, skill = 390, attack = 350 },
	{ name = "combat", type = COMBAT_PHYSICALDAMAGE, interval = 2000, chance = 65, minDamage = -9080, maxDamage = -12000, range = 7, target = true, shootEffect = CONST_ANI_LARGEROCK },
}

monster.defenses = {
	defense = 15,
	armor = 15,
	{ name = "speed", interval = 2000, chance = 12, speed = 380, duration = 4000, effect = CONST_ME_MAGIC_RED },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
