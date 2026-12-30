local mType = Game.createMonsterType("Collosus")
local monster = {}
monster.description = "a Boss"
monster.experience = 1160
monster.outfit = {
	lookType = 67,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 2270
monster.maxHealth = 2270
monster.race = "undead"
monster.corpse = 4133
monster.speed = 180

monster.bosstiary = {
	bossRaceId = 50105,
	bossRace = RARITY_BANE,
}
monster.manaCost = 590

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 20 },
	{ id = 3377, chance = 10000 },
	{ id = 2853, chance = 100000, child = { { id = 1782, chance = 10000 }, { id = 1781, chance = 20000, maxCount = 5 }, { id = 3283, chance = 2500 }, { id = 2920, chance = 20000 }, { id = 5880, chance = 8000 }, { id = 3483, chance = 5000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -160, maxDamage = -350 },
}

monster.defenses = {
	defense = 24,
	armor = 23,
}

monster.immunities = {
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
