local mType = Game.createMonsterType("Hermes")
local monster = {}
monster.description = "the messenger of the gods"
monster.experience = 100700858000
monster.outfit = {
	lookType = 159,
	lookHead = 78,
	lookBody = 87,
	lookLegs = 87,
	lookFeet = 78,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 1220

monster.bosstiary = {
	bossRaceId = 50132,
	bossRace = RARITY_NEMESIS,
}

monster.changeTarget = { interval = 1000, chance = 50 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 100,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 10200, chance = 500 },
	{ id = 2861, chance = 100000, child = { { id = 6526, chance = 1, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 300, minDamage = -25666666, maxDamage = -30666666 },
	{ name = "melee", interval = 500, minDamage = -25666666, maxDamage = -30666666 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "invisible", interval = 4000, chance = 20 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 1000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
