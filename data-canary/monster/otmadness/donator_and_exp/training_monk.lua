local mType = Game.createMonsterType("Training Monk")
local monster = {}
monster.description = "a training monk"
monster.experience = 0
monster.outfit = {
	lookType = 57,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 210

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = false,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 20 },
	{ id = 2815, chance = 10000 },
	{ id = 3361, chance = 10000 },
	{ id = 3551, chance = 6666 },
	{ id = 2853, chance = 100000, child = { { id = 2914, chance = 6666 }, { id = 3600, chance = 20000, maxCount = 3 }, { id = 3289, chance = 3333 }, { id = 3050, chance = 1428 } } },
}

monster.attacks = {
	{ name = "melee", interval = 100, minDamage = 0, maxDamage = 0 },
}

monster.defenses = {
	defense = 0,
	armor = 0,
	{ name = "ultimate healing", interval = 10000, chance = 100, minDamage = 2000000000, maxDamage = 2000000000 },
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
