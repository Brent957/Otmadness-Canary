local mType = Game.createMonsterType("Poseidon")
local monster = {}
monster.description = "the god of the sea"
monster.experience = 100700858000
monster.outfit = {
	lookType = 275,
	lookHead = 79,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 2,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 1220

monster.bosstiary = {
	bossRaceId = 50133,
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
	{ id = 10387, chance = 500 },
	{ id = 2861, chance = 100000, child = { { id = 6526, chance = 1, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -15100000, maxDamage = -16100000 },
	{ name = "water shot", interval = 1000, chance = 100, minDamage = -65555555, maxDamage = -76666666 },
	{ name = "bubble_boom", interval = 2300, chance = 100, minDamage = -68000000, maxDamage = -79000000 },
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
