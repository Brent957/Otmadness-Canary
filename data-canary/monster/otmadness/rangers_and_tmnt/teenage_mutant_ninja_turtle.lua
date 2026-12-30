local mType = Game.createMonsterType("teenage mutant ninja turtle")
local monster = {}
monster.description = "a teenage mutant ninja turtle"
monster.experience = 5008580000
monster.outfit = {
	lookType = 197,
	lookHead = 0,
	lookBody = 0,
	lookLegs = 0,
	lookFeet = 0,
}

monster.health = 21000000
monster.maxHealth = 21000000
monster.race = "blood"
monster.corpse = 6072
monster.speed = 880

monster.raceId = 50050
monster.Bestiary = {
	class = "Reptile",
	race = BESTY_RACE_REPTILE,
	toKill = 1000,
	FirstUnlock = 50,
	SecondUnlock = 500,
	CharmsPoints = 50,
	Stars = 3,
	Occurrence = 0,
	Locations = "OtMadness Sewer & TMNT Grounds.",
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

monster.loot = {
	{ id = 3043, chance = 100000, maxCount = 100 },
	{ id = 2853, chance = 100000, child = { { id = 3043, chance = 100000, maxCount = 100 } } },
}

monster.attacks = {
	{ name = "melee", interval = 500, minDamage = -700000, maxDamage = -1600000 },
	{ name = "throwing star", interval = 1000, chance = 100, minDamage = -500000, maxDamage = -700000 },
}

monster.defenses = {
	defense = 30,
	armor = 40,
}

monster.immunities = {
	{ type = "invisible", condition = true },
}

mType:register(monster)
