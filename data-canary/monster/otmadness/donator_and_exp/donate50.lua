local mType = Game.createMonsterType("donate50")
local monster = {}
monster.description = "a rat"
monster.experience = 19700000000000
monster.outfit = {
	lookType = 21,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 10
monster.maxHealth = 10
monster.race = "blood"
monster.corpse = 3994
monster.speed = 134
monster.manaCost = 200
monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	illusionable = true,
	convinceable = true,
	pushable = true,
	canPushItems = false,
	staticAttackChance = 50,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
	runHealth = 2,
}

monster.loot = {
	{ id = 3031, chance = 80000, maxCount = 8 },
	{ id = 169, chance = 50000 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -10 },
}

monster.defenses = {
	defense = 3,
	armor = 1,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
