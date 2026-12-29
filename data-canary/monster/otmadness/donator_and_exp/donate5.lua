local mType = Game.createMonsterType("donate5")
local monster = {}
monster.description = "a magebomb"
monster.experience = 1
monster.outfit = {
	lookType = 130,
	lookHead = 114,
	lookBody = 114,
	lookLegs = 114,
	lookFeet = 114,
	lookAddons = 0,
}

monster.health = 390
monster.maxHealth = 390
monster.race = "fire"
monster.corpse = 0
monster.speed = 1

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 50,
	targetDistance = 5,
	rewardBoss = false,
	isBlockable = false,
}

monster.loot = {
	{ id = 3035, chance = 100000, maxCount = 50 },
	{ id = 2853, chance = 100000, child = { { id = 3035, chance = 100000, maxCount = 25 } } },
}

monster.attacks = {
	{ name = "Hell Core2", interval = 1000, chance = 100, minDamage = -2000000, maxDamage = -3000000 },
	{ name = "Hell Core2", interval = 1000, chance = 100, minDamage = -2000000, maxDamage = -3000000 },
}

monster.defenses = {
	defense = 45,
	armor = 40,
	{ name = "Hell Core2", interval = 1000, chance = 100, minDamage = -2000000, maxDamage = -3000000 },
	{ name = "Hell Core2", interval = 1000, chance = 100, minDamage = -2000000, maxDamage = -3000000 },
	{ name = "mbombpoof", interval = 5000, chance = 100, minDamage = -1000, maxDamage = -1000 },
}

monster.immunities = {
	{ type = "physical", combat = true, condition = true },
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "lifedrain", combat = true },
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
