local mType = Game.createMonsterType("exprat")
local monster = {}
monster.description = "a rat"
monster.experience = 1800000000000
monster.outfit = {
	lookType = 92,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 1000000000
monster.maxHealth = 1000000000
monster.race = "blood"
monster.corpse = 2472
monster.speed = 134

monster.raceId = 50042
monster.Bestiary = {
	class = "Mammal",
	race = BESTY_RACE_MAMMAL,
	toKill = 2500,
	FirstUnlock = 100,
	SecondUnlock = 1000,
	CharmsPoints = 100,
	Stars = 5,
	Occurrence = 1,
	Locations = "OtMadness EXP Grounds.",
}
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
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 6526, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 }, { id = 6526, chance = 100000, maxCount = 100 } } },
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
