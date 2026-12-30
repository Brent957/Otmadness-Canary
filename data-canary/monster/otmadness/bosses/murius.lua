local mType = Game.createMonsterType("Murius")
local monster = {}
monster.description = "a murius"
monster.experience = 300
monster.outfit = {
	lookType = 29,
	lookHead = 20,
	lookBody = 30,
	lookLegs = 40,
	lookFeet = 50,
}

monster.health = 650
monster.maxHealth = 650
monster.race = "blood"
monster.corpse = 4057
monster.speed = 230

monster.bosstiary = {
	bossRaceId = 50115,
	bossRace = RARITY_BANE,
}

monster.changeTarget = { interval = 2000, chance = 5 }

monster.flags = {
	summonable = false,
	attackable = true,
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

monster.summon = {
	maxSummons = 1,
	summons = {
		{ name = "Minotaur Guard", chance = 10, interval = 2000 },
	},
}

monster.loot = {
	{ id = 3031, chance = 100000, maxCount = 20 },
	{ id = 3577, chance = 70000, maxCount = 3 },
	{ id = 3275, chance = 5000 },
	{ id = 3559, chance = 10000 },
	{ id = 2853, chance = 100000, child = { { id = 3274, chance = 6666 }, { id = 3483, chance = 5000 }, { id = 3558, chance = 5000 }, { id = 3352, chance = 10000 }, { id = 3359, chance = 2500 }, { id = 3413, chance = 10000 } } },
}

monster.attacks = {
	{ name = "melee", interval = 2000, minDamage = -1, maxDamage = -150 },
}

monster.defenses = {
	defense = 36,
	armor = 35,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
