local mType = Game.createMonsterType("archmage")
local monster = {}
monster.description = "Archmage"
monster.experience = 100700858000
monster.outfit = {
	lookType = 130,
	lookHead = 19,
	lookBody = 71,
	lookLegs = 128,
	lookFeet = 128,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 1220

monster.bosstiary = {
	bossRaceId = 50101,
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
	{ id = 3082, chance = 500 },
	{ id = 3574, chance = 250 },
	{ id = 3341, chance = 250 },
	{ id = 3567, chance = 500 },
	{ id = 3434, chance = 500 },
	{ id = 2971, chance = 450 },
	{ id = 645, chance = 500 },
	{ id = 3239, chance = 500 },
	{ id = 7421, chance = 500 },
	{ id = 6529, chance = 450 },
	{ id = 6553, chance = 500 },
	{ id = 7382, chance = 500 },
	{ id = 4837, chance = 150 },
	{ id = 7441, chance = 150 },
	{ id = 5892, chance = 300 },
	{ id = 2861, chance = 100000, child = { { id = 6526, chance = 1, maxCount = 100 }, { id = 6526, chance = 1, maxCount = 100 }, { id = 6526, chance = 1, maxCount = 100 }, { id = 6526, chance = 1, maxCount = 100 }, { id = 6526, chance = 1, maxCount = 100 }, { id = 3082, chance = 50000 }, { id = 3167, chance = 500 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -12100000, maxDamage = -13100000 },
	{ name = "speed", interval = 3500, chance = 100, target = true, speed = -600, duration = 20000, effect = CONST_ME_MAGIC_RED },
	{ name = "combat", type = COMBAT_ICEDAMAGE, interval = 1000, chance = 100, minDamage = -25555555, maxDamage = -26666666, target = true, effect = CONST_ME_ICEATTACK, shootEffect = CONST_ANI_SMALLICE },
	{ name = "Ice Wave2", interval = 2000, chance = 100, minDamage = -28000000, maxDamage = -29000000 },
	{ name = "Eternal Winter2", interval = 5000, chance = 100, minDamage = -28000000, maxDamage = -29000000 },
	{ name = "ICE Strike2", interval = 50, chance = 100, minDamage = -13100000, maxDamage = -17100000 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "invisible", interval = 4000, chance = 20 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
	{ name = "ultimate healing", interval = 3000, chance = 100, minDamage = 109000000, maxDamage = 109000000 },
}

monster.immunities = {
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
