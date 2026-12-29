local mType = Game.createMonsterType("death")
local monster = {}
monster.description = "Death"
monster.experience = 50000
monster.outfit = {
	lookType = 12,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 200000000
monster.maxHealth = 20000000
monster.race = "blood"
monster.corpse = 4097
monster.speed = 2000

monster.changeTarget = { interval = 60000, chance = 0 }

monster.flags = {
	summonable = false,
	attackable = false,
	hostile = true,
	illusionable = false,
	convinceable = false,
	pushable = false,
	canPushItems = true,
	staticAttackChance = 45,
	targetDistance = 1,
	rewardBoss = false,
	isBlockable = false,
}

monster.voices = {
	interval = 2000,
	chance = 5,
	{ text = "DEATH TO EVERYONE!!!", yell = false },
	{ text = "MUAHAHAHAHA!", yell = false },
}

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Fire Elemental", chance = 10, interval = 1000 },
	},
}

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -1500000, maxDamage = -3000000 },
	{ name = "Ultimate Explosion2", interval = 500, chance = 100, minDamage = -10000000, maxDamage = -11000000 },
}

monster.defenses = {
	defense = 60,
	armor = 56,
	{ name = "light healing", interval = 1000, chance = 100, minDamage = 200000000, maxDamage = 200000000 },
}

monster.immunities = {
	{ type = "energy", combat = true, condition = true },
	{ type = "fire", combat = true, condition = true },
	{ type = "earth", combat = true, condition = true },
	{ type = "paralyze", condition = true },
	{ type = "drunk", condition = true },
	{ type = "invisible", condition = true },
}

mType:register(monster)
