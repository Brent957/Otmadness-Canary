local mType = Game.createMonsterType("Hades")
local monster = {}
monster.description = "the god of the underworld"
monster.experience = 100700858000
monster.outfit = {
	lookType = 12,
	lookHead = 114,
	lookBody = 113,
	lookLegs = 113,
	lookFeet = 114,
}

monster.health = 2000000000
monster.maxHealth = 2000000000
monster.race = "blood"
monster.corpse = 4311
monster.speed = 1220

monster.bosstiary = {
	bossRaceId = 50129,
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
	{ id = 8039, chance = 500 },
	{ id = 2861, chance = 100000, child = { { id = 6526, chance = 1, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 1000, minDamage = -12100000, maxDamage = -13100000 },
	{ name = "combat", type = COMBAT_DEATHDAMAGE, interval = 1000, chance = 100, minDamage = -65555555, maxDamage = -76666666, target = true, effect = CONST_ME_MORTAREA, shootEffect = CONST_ANI_SUDDENDEATH },
	{ name = "elimination", interval = 10000, chance = 100, minDamage = -5000000, maxDamage = -6000000 },
	{ name = "hell core2", interval = 2300, chance = 100, minDamage = -48000000, maxDamage = -39000000 },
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
