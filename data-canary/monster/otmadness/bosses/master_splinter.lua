local mType = Game.createMonsterType("master splinter")
local monster = {}
monster.description = "amaster splinter"
monster.experience = 11008580000
monster.outfit = {
	lookType = 56,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 175000000
monster.maxHealth = 175000000
monster.race = "blood"
monster.corpse = 3994
monster.speed = 1500

monster.bosstiary = {
	bossRaceId = 50114,
	bossRace = RARITY_ARCHFOE,
}
monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
	pushable = true,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 3,
}

monster.loot = {
	{ id = 3414, chance = 5000 },
	{ id = 774, chance = 5000 },
	{ id = 3303, chance = 5000 },
	{ id = 830, chance = 5000 },
	{ id = 811, chance = 5000 },
	{ id = 812, chance = 5000 },
	{ id = 813, chance = 5000 },
	{ id = 3312, chance = 5000 },
	{ id = 814, chance = 5000 },
	{ id = 3343, chance = 5000 },
	{ id = 3092, chance = 5000 },
	{ id = 6527, chance = 5000 },
	{ id = 3492, chance = 1000 },
	{ id = 3304, chance = 1000 },
	{ id = 7342, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 75 }, { id = 3169, chance = 5000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -2900000, maxDamage = -3800000 },
	{ name = "throwing star", interval = 1000, chance = 100, minDamage = -1700000, maxDamage = -1900000 },
}

monster.defenses = {
	defense = 30,
	armor = 30,
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 49500000, maxDamage = 50000000 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
